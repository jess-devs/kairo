> Status: approved
> Last updated: 2026-12-23
> Mode: new-project

# Scope

## In scope

- Microphone control and processing.
- Separate control of game, chat and media audio, with channels the user can turn off.
- A parametric equalizer for each channel, with the capabilities defined in the [requirements](02-requirements.md#equalizer).
- Support for more than one platform, with the work divided by platform so each can progress and be verified separately.

## Out of scope

- Features unrelated to audio, such as device lighting, game clips, rewards or storefronts. They are the excess Kairo exists to avoid.
- Dynamic equalization, linear-phase equalization and automatic headphone correction. Deferred past the first version on 2026-12-23. Linear phase adds latency that does not suit live voice.
- Echo cancellation, virtual surround and a separate audio mix for streaming. Deferred until after version 1.0.0 on 2026-12-23.
- Automatic presets per game, on-screen overlays and cloud sharing of presets. Excluded on 2026-12-23.
- Third-party code, models, presets, artwork and branding without a license compatible with the project.

## Assumptions

- The audio features can share behavior across platforms while their system integration differs.

## Open questions

| Question | Who answers | Needed before |
| --- | --- | --- |
| Which platforms follow Windows, and in what order? | Maintainer | Architecture |
| What CPU and memory limits define "efficient", and on what reference computer? | Maintainer | Architecture |
| Which existing text format can presets use? The Equalizer APO filter syntax is a candidate and must be checked first. | Maintainer | Defining the preset feature |
