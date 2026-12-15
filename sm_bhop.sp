//============================================================
//					AutoBhop (HL2: AFH – Accelerated Forward Hopping).
//
//	Language: 	SourcePawn
//	API:			https://sm.alliedmods.net/new-api/
//	Purpose: 	Allows jump easier.
//	Author: 		noa1mbot	
//
//	This plugin used by SourceMod and must be compiled in "../plugins" folder in order to work.
//============================================================

/*			Changelog
*	13/12/2021 Version 1.0 – Release.
*	22/12/2021 Version 1.0.1 – Added convars to activate/deactivate bunnyhop; added +walk bunnyhop method. Start speed in 230 vel. has been set.
*	05/01/2022 Version 1.0.2 – Added convar "st_bhop_allow_walk" and "st_bhop_afh"; added angle check for using ABH method if necessary.
*	09/03/2022 Version 1.0.3 – Implemented a feature to stretch from the crouching w/o speed losing while duck bunnyhopping; added convar.
*	28/05/2022 Version 1.0.4 – Fixed corrupted vehicle hand brake.
*/

#pragma semicolon 1

#include <sourcemod>
#include <sdktools>

#define PLUGIN_VER "1.0.4"

bool g_bSingleBack;
bool g_bCrouch;
Handle g_Cvar_CheckMap;
Handle g_Cvar_Bhop;
Handle g_Cvar_Bhop_Walk;
Handle g_Cvar_Bhop_AFH;
Handle g_Cvar_Bhop_AutoUncrouch;

public Plugin:myinfo =
{
	name = "HL2 AutoBhop",
	author = "noa1mbot",
	description = "Allows jump easier.",
	version = PLUGIN_VER,
	url = "https://steamcommunity.com/groups/noa1mbot"
}

//============================================================
//============================================================

public OnPluginStart()
{
	PrintToServer("HL2 AutoBhop v%s activated.", PLUGIN_VER);
	
	//console stuff register
	ServerCommand("alias +as_jump \"+jump; +alt1\"");
	ServerCommand("alias -as_jump \"-jump; -alt1\"");
	ServerCommand("bind \"SPACE\" \"+as_jump\"");
	
	g_Cvar_CheckMap = CreateConVar("check_newmap", "0", "This data for plugin only!");
	g_Cvar_Bhop = CreateConVar("st_bhop", "1", "Allows player jump automatically while holding jump button.");
	g_Cvar_Bhop_Walk = CreateConVar("st_bhop_allow_walk", "1", "Makes standing bunnyhop more efficient. This method is based on +walk input.");
	g_Cvar_Bhop_AFH = CreateConVar("st_bhop_afh", "1", "Enable AFH method (Accelerated Forward Hopping).");
	g_Cvar_Bhop_AutoUncrouch = CreateConVar("st_bhop_allow_autouncrouch", "1", "Allow auto-uncrouch while duck bunnyhopping.");
}

public OnMapStart()
{
	if (GetConVarBool(g_Cvar_CheckMap))
	{
		SetConVarInt(g_Cvar_CheckMap, 0);
		RequestFrame(Reload);
	}
}

public Reload()
{
	//reload plugin on mapstart to maintain global forwards
	ServerCommand("sm plugins unload_all; sm plugins refresh");
}

public OnMapEnd()
{
	SetConVarInt(g_Cvar_CheckMap, 1);
}

public OnGameFrame()
{
	if (GetConVarBool(g_Cvar_Bhop))
	{
		int client = FindEntityByClassname(-1, "player");
		if (IsValidEdict(client))
		{
			int buttons = GetClientButtons(client);
			if (buttons & IN_ALT1 && GetEntPropEnt(client, Prop_Send, "m_hVehicle") == -1)
			{
				if (!(GetEntityFlags(client) & FL_ONGROUND) && GetEntityMoveType(client) != MOVETYPE_LADDER && GetEntProp(client, Prop_Send, "m_nWaterLevel") < 2)
				{
					if (GetConVarBool(g_Cvar_Bhop_AutoUncrouch))
					{
						SetEntProp(client, Prop_Data, "m_afButtonForced", 0);
						if (!g_bCrouch && IsNearGround(client) && buttons & IN_DUCK) SetEntProp(client, Prop_Data, "m_afButtonForced", IN_DUCK);
					}
					ClientCommand(client, "-jump");
					ClientCommand(client, "-walk");
					g_bSingleBack = false;
					g_bCrouch = false;
					return;
				}
				g_bCrouch = true;
				ClientCommand(client, "+jump");
				RequestFrame(FrameUnpress, client);
				if (GetConVarBool(g_Cvar_Bhop_AFH)) Backward(client);
				return;
			}
			SetEntProp(client, Prop_Data, "m_afButtonForced", 0);
		}
	}
}

stock void Backward(int client)
{
	if (!g_bSingleBack)
	{
		decl Float:vecVel[3], Float:vecAng[3];
		GetEntPropVector(client, Prop_Data, "m_vecVelocity", vecVel);
		GetEntPropVector(client, Prop_Send, "m_angRotation", vecAng);
		float angle = ArcTangent2(vecVel[1], vecVel[0]) - DegToRad(vecAng[1]);
		if (angle < 0) angle*= -1;
		if (angle > FLOAT_PI) angle = FLOAT_PI*2 - angle;
		if (angle < FLOAT_PI/2)
		{
			vecVel[2] = 0.0;
			if (GetVectorLength(vecVel) > 230)//@TODO: 230?
			{
				g_bSingleBack = true;
				ClientCommand(client, "+back");
				if (GetConVarBool(g_Cvar_Bhop_Walk)) ClientCommand(client, "+walk");
			}
		}
	}
}

public FrameUnpress(any:client)
{
	if (!IsValidEdict(client)) return;
	ClientCommand(client, "-back");
	ClientCommand(client, "-jump");
	ClientCommand(client, "-walk");
}

public bool:IsNearGround(int client)
{
	decl Float:vecMins[3], Float:vecMaxs[3], Float:vStart[3], Float:vEnd[3];
	GetEntPropVector(client, Prop_Send, "m_vecMins", vecMins);
	GetEntPropVector(client, Prop_Send, "m_vecMaxs", vecMaxs);
	GetEntPropVector(client, Prop_Send, "m_vecOrigin", vStart); vStart[2] += vecMaxs[2]; vEnd = vStart; vEnd[2] -= 72.0;
	TR_TraceHullFilter(vStart, vEnd, vecMins, vecMaxs, MASK_PLAYERSOLID, TraceFilter);
	return TR_DidHit();
}

public bool:TraceFilter(int entity, mask)
{
	if (entity > 0 && entity <= MaxClients) return false;
	return true;
}