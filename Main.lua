-- name: \\#ff0000\\Flood Plus: Evil Day
-- description: Lava do Evil Day + Ashley Theme em todas as fases!

local evilMusic = audio_stream_load("ashley.ogg")
local evilLevel = -2000

function on_level_init()
    -- Para a musica normal do Super Mario 64
    stop_background_music(get_current_background_music())

    -- Toca o Ashley Theme em loop (true = repetir sem parar)
    if evilMusic ~= nil then
        audio_stream_set_looping(evilMusic, true)
        audio_stream_play(evilMusic, true, 1.0)
    end

    evilLevel = -2000
    djui_chat_message_create("\\#ff0000\\THE EVIL DAY: ASHLEY THEME ATIVADO!")
end

function mario_update(m)
    if m.playerIndex ~= 0 then return end

    evilLevel = evilLevel + 1.5

    if m.pos.y < evilLevel then
        m.health = m.health - 0x40
        set_mario_action(m, ACT_BURNING_JUMP, 0)
    end
end

hook_event(HOOK_ON_LEVEL_INIT, on_level_init)
hook_event(HOOK_MARIO_UPDATE, mario_update)

