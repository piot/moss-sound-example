use moss::*
mod sounds::*

const MOVEMENT_SPEED = 2.0
const KICK_SOUND_ID = 0
const SNARE_SOUND_ID = 1

mut was_down = false
mut was_snare = false

kick_def := SoundDefinition {
    adsr: {
        attack: 0,
        decay: 0,
        sustain: 1.0,
        release: 1000,
    },
    root_note: 18 ,// C4
}

sound_mono(KICK_SOUND_ID, KICK_MONO, kick_def)

snare_def := SoundDefinition {
    adsr: {
        attack: 0,
        decay: 0,
        sustain: 1.0,
        release: 1000,
    },
    root_note: 18 ,// C4
}

sound_mono(SNARE_SOUND_ID, GET_READY_MONO, snare_def)

while true {
    // Input
    gamepad := gamepad(0)

    if gamepad.a {
        if !was_down {
            note := 18
            note_on(0, note, KICK_SOUND_ID, 0.8)
            print('playing kick!')
        }
    }

    if gamepad.b {
        if !was_snare {
            note := 18
            note_on(1, note, SNARE_SOUND_ID, 1.0)
            pan(1, -0.2)
            print('playing get ready!')
        }
    }

    was_down = gamepad.a
    was_snare = gamepad.b
    // ======= Render =========
    wait_vsync()
    clear(0)
}
