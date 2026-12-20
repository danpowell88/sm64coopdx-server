-- name: PyroLAN join log
-- description: Server-side join/leave log lines for the game-watch notifier. No gameplay changes.
if not network_is_server() then return end
local names = {}
hook_event(HOOK_ON_PLAYER_CONNECTED, function(m)
    if m.playerIndex == 0 then return end  -- the server itself
    local np = gNetworkPlayers[m.playerIndex]
    names[m.playerIndex] = np.name
    print("GW_JOIN " .. np.name)
end)
hook_event(HOOK_ON_PLAYER_DISCONNECTED, function(m)
    if m.playerIndex == 0 then return end
    local n = names[m.playerIndex] or gNetworkPlayers[m.playerIndex].name
    names[m.playerIndex] = nil
    print("GW_LEAVE " .. n)
end)
