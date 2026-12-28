# Sound Starter

A simple node to help with playing sounds with SoundManager.

## Properties

### Sound
```gdscript
@export var sound: AudioStream
```

The sound to play. Use an AudioStreamRandomizer to randomize the sound.

### Play As

```gdscript
@export_enum var play_as: String = "music"
```

Which sound handler should play this sound? One of "music", "sound", "ui", or "ambient".

### Play When

```gdscript
@export_enum var play_when: String = "called"
```

When to play the sound.

## Methods

## Play

```gdscript
func play() -> void
```

Play the sound.