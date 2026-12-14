#include <open.mp>

#define SERVER_NAME "AETHER ROLEPLAY"
#define SERVER_VERSION "0.1.0-dev"

public OnGameModeInit()
{
    SetGameModeText("AETHER RP " SERVER_VERSION);
    ShowNameTags(true);
    ShowPlayerMarkers(PLAYER_MARKERS_MODE_OFF);
    UsePlayerPedAnims();
    print("------------------------------------------");
    print(" AETHER ROLEPLAY - Phase 0 foundation");
    print(" Mode: Indonesian Modern Roleplay");
    print(" Status: DEVELOPMENT / NOT PUBLIC");
    print("------------------------------------------");
    // Temporary vanilla San Andreas spawn; replaced during the custom-map phase.
    AddPlayerClass(0, 1481.0, -1771.0, 18.8, 0.0, 0, 0, 0, 0, 0, 0);
    return 1;
}

public OnGameModeExit()
{
    print("[AETHER] Gamemode shutdown.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, 0x66CCFFFF, "AETHER ROLEPLAY | Indonesian Modern Roleplay");
    SendClientMessage(playerid, 0xFFFFFFFF, "Foundation build 0.1.0-dev. Account system is not implemented yet.");
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    #pragma unused reason
    printf("[AETHER] Player %d disconnected.", playerid);
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    #pragma unused classid
    SetPlayerPos(playerid, 1481.0, -1771.0, 18.8);
    SetPlayerCameraPos(playerid, 1484.0, -1774.0, 20.0);
    SetPlayerCameraLookAt(playerid, 1481.0, -1771.0, 18.8);
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, 1481.0, -1771.0, 18.8);
    SetPlayerFacingAngle(playerid, 0.0);
    SetCameraBehindPlayer(playerid);
    return 1;
}
