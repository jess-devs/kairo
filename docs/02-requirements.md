> Status: approved
> Last updated: 2026-12-23
> Mode: new-project

# Requirements

These requirements describe the first version.

## Functional

### Channels

#### RF-01: Separate channels

The system must provide microphone, game, chat and media channels whose settings are independent, and let the user turn off each channel they do not use.

Source: maintainer decision, 2026-12-23

#### RF-02: Channel level and mute

The system must let the user set the level of each channel and mute it.

Source: maintainer decision, 2026-12-23

#### RF-03: Application routing

The system must let the user choose whether an application plays through the game, chat or media channel, and choose the default channel for applications without an assignment.

Source: maintainer decision, 2026-12-23

#### RF-04: Device selection

The system must let the user choose the physical microphone and the output device of each channel, plus a fallback for each. It must switch to the fallback when the chosen device is disconnected and return to the chosen device when it is reconnected. Connecting any other device must not change the devices in use, and an automatic switch must not replace the user's stored choice.

Source: maintainer decision, 2026-12-23

#### RF-22: Game and chat balance

The system must provide a single control that shifts the balance between the game and chat channels without changing their individual level settings, including when the two channels play through different output devices.

Source: maintainer decision, 2026-12-23

#### RF-24: Level meters

The system must show the live signal level of the microphone and of each active channel.

Source: maintainer decision, 2026-12-23

#### RF-26: Device names

Each audio device Kairo adds to the operating system must carry a short name that states its channel and the product once, for example `Game (Kairo)`.

Source: maintainer decision, 2026-12-23

#### RF-27: Visible devices

The system must list the processed microphone only among input devices, and must remove the devices of a channel from the operating system's device lists while that channel is turned off.

Source: maintainer decision, 2026-12-23

### Microphone

#### RF-05: Processed microphone

The system must make the processed microphone available for other applications to select as their input.

Source: maintainer decision, 2026-12-23

#### RF-06: Microphone gain

The system must let the user adjust the microphone gain in decibels.

Source: maintainer decision, 2026-12-23

#### RF-07: Noise suppression

The system must reduce background noise while the user speaks, with an adjustable amount and a way to turn it off.

Source: maintainer decision, 2026-12-23

#### RF-08: Noise gate

The system must offer a noise gate with an adjustable threshold and a way to turn it off.

Source: maintainer decision, 2026-12-23

#### RF-09: Compressor

The system must offer a compressor with adjustable threshold and ratio and a way to turn it off.

Source: maintainer decision, 2026-12-23

#### RF-10: Microphone monitoring

The system must let the user hear the processed microphone, off by default.

Source: maintainer decision, 2026-12-23

#### RF-23: Microphone mute shortcut

The system must let the user mute and unmute the microphone with a configurable keyboard shortcut that works while another application has focus.

Source: maintainer decision, 2026-12-23

### Equalizer

#### RF-11: Equalizer per channel

The system must provide one parametric equalizer for each channel, with up to 16 bands.

Source: maintainer decision, 2026-12-23

#### RF-12: Band controls

The system must let the user set the frequency, gain and Q of each band where the filter type uses them, by dragging or by typing a value, and turn each band on or off separately. The ranges are 20 Hz to 20 kHz for frequency, -18 to +18 dB for gain and 0.1 to 18 for Q.

Source: maintainer decision, 2026-12-23

#### RF-13: Filter types

The system must offer bell, low shelf, high shelf, high-pass, low-pass and notch filters.

Source: maintainer decision, 2026-12-23

#### RF-14: Filter slopes

The system must offer slopes of 12 and 24 dB per octave for the high-pass and low-pass filters.

Source: maintainer decision, 2026-12-23

#### RF-15: Spectrum analyzer

The system must show the live spectrum of a channel before and after equalization.

Source: maintainer decision, 2026-12-23

#### RF-16: Matched comparison

The system must let the user switch between the original and equalized sound with their loudness matched in LUFS.

Source: maintainer decision, 2026-12-23

#### RF-17: Clipping indicators

The system must provide an equalizer output gain and separate clipping indicators for its input and output.

Source: maintainer decision, 2026-12-23

#### RF-18: Smooth changes

The system must apply equalizer changes during playback without audible clicks.

Source: maintainer decision, 2026-12-23

### Presets

#### RF-19: Save and apply presets

The system must let the user save, duplicate, rename, apply and delete equalizer presets, and reset the equalizer to its default settings. Changes to the equalizer must not alter a saved preset until the user saves them.

Source: maintainer decision, 2026-12-23

#### RF-20: Exchange presets

The system must import and export presets in a documented text format, and reject an invalid file without changing the current settings.

Source: maintainer decision, 2026-12-23

### Reliability

#### RF-21: Audio service recovery

The system must detect when the audio service of the operating system stops, and restore every active channel with its settings once the service is available again, without the user restarting Kairo. When a single channel fails while the service is running, the system must retry it and show the error if it cannot be restored.

Source: maintainer decision, 2026-12-23

#### RF-25: Audio after Kairo stops

When Kairo closes or fails, applications that were playing through its channels must be heard again through a physical output device without the user changing the operating system settings.

Source: maintainer decision, 2026-12-23

## Non-functional

### RNF-01: Equalizer latency

The equalizer must add no lookahead or buffering delay, measured as 0 samples of added delay between its input and output streams. Phase shift inherent to the filters is not counted.

Source: maintainer decision, 2026-12-23

### RNF-02: Internationalization

All user-facing text must be translatable, measured as 0 interface messages written outside the translation resources.

Source: repository rule on internationalized text

### RNF-03: Channel latency

Each channel must add at most 20 ms of delay, measured as the extra time a signal takes to pass through Kairo compared with the same signal on the same devices without Kairo.

Source: maintainer decision, 2026-12-23

### RNF-04: Accessible operation

Every feature, including the equalizer, must be usable with the keyboard alone and with a screen reader, measured as 0 controls that cannot be reached and operated from the keyboard and 0 controls without a translatable accessible name.

Source: maintainer decision, 2026-12-23

## Pending thresholds

Efficiency is a stated constraint without a target. It becomes a non-functional requirement once the maintainer sets CPU and memory limits and a reference computer. The [open questions](01-scope.md#open-questions) track it.

The tolerances for filter response and loudness matching are set in the acceptance criteria of the equalizer feature.
