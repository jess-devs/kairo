> Status: approved
> Last updated: 2026-12-23
> Mode: new-project

# Context

## Problem

Controlling a microphone and the audio of games and chat on a PC often means installing a large, closed source suite. These suites bundle features unrelated to audio, which use resources and get in the way of a simple task.

## Users

- People who play, talk or stream on a PC and want direct control of their microphone, game, chat and media audio without unrelated features.
- People who want finer control over sound than basic audio settings offer.
- Contributors who want to work on one platform without needing to know the others.

## Constraints

- The application uses Rust for its audio engine and must be very efficient. Speed and sound quality take priority over the number of features. Performance limits are set after measuring a prototype.
- The project is open source in a public repository, under the license in [LICENSE](../LICENSE), GNU GPL version 3.
- All repository content is in English. User-facing text is internationalized.
- The project aims to be cross-platform, with the work divided by platform.
- Windows is the first platform.

There is no stated deadline. The maintainer chose [GPUI](https://github.com/zed-industries/gpui) with [gpui-component](https://github.com/longbridge/gpui-component) for the interface. GPUI is pre-1.0 and its releases can include breaking changes. The choice is checked with a prototype that measures performance and tests accessibility and translations. The architecture and remaining libraries are resolved after the requirements are approved.

## Team

One maintainer. The repository is public and outside contributions are welcome.

## Methodology

Chosen: Kanban with one item in progress per person.

Reason: Kairo has one maintainer, no deadline and contributors who may arrive at any time. Platform work can advance at different speeds, so fixed iterations would have nothing to synchronize.

Consequences: progress is tracked per story, without sprints or velocity. Each story names the platform it applies to. Implementation starts only from an approved story.

## Engineering standards

These standards apply to all contributions.

| Area | Reference | Use in Kairo |
| --- | --- | --- |
| Formatting | [Rust Style Guide](https://doc.rust-lang.org/style-guide/) | Default `rustfmt` style with `edition` and `style_edition` set to `2024` in `rustfmt.toml`. Contributors format before committing and CI checks it |
| Equalizer filters | [W3C Audio EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/) | Reference to check filter responses against |
| Lints | [Clippy](https://doc.rust-lang.org/clippy/) | Default lints, with warnings treated as errors in CI. Exceptions are local and explain why |
| API design and naming | [Rust API Guidelines](https://rust-lang.github.io/api-guidelines/checklist.html) | Checklist for public interfaces between crates or modules |
| Application design | [Pragmatic Rust Guidelines](https://microsoft.github.io/rust-guidelines/) | Secondary reference for applications, FFI and performance |
| Unsafe code | [Rust Reference, `unsafe`](https://doc.rust-lang.org/reference/unsafe-keyword.html) | Each `unsafe` block has a `// SAFETY:` comment stating why its conditions hold. Keep it behind a safe interface |
| Commits | [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) | Commit subjects such as `docs: add project context` |
| Versions | [Semantic Versioning 2.0.0](https://semver.org/) | Release numbers |
| Loudness | [ITU-R BS.1770-5](https://www.itu.int/rec/R-REC-BS.1770/en) | Measurement method for loudness and true peak |

Code on the real-time audio path must not block, allocate memory, take locks or perform I/O. Microsoft sets the equivalent [non-blocking requirement for audio processing objects](https://learn.microsoft.com/en-us/windows-hardware/drivers/audio/implementing-audio-processing-objects). This rule applies to whatever design Kairo adopts.

Broadcast loudness targets such as the -23 LUFS in EBU R 128 are not adopted. They normalize finished programmes and do not define a target for live voice chat.

### Comments and documentation

Comments are written for someone who needs to use or change the code. They follow the [rustdoc conventions](https://doc.rust-lang.org/rustdoc/how-to-write-documentation.html) and the [Rust Style Guide](https://doc.rust-lang.org/style-guide/).

- Document functions and types with `///` directly above them. Use `//!` only at the top of a crate or module.
- Start with one short sentence in the third person, such as "Returns the current gain."
- Name parameters in backticks and explain in prose their units, valid range or effect, and what is returned. Leave out the types, which the signature already shows. Rust has no equivalent to `@param` and `@return`.
- Add `# Errors`, `# Panics` and `# Safety` when they apply. Add `# Examples` when usage is not obvious.
- Omit a comment that only repeats the name or signature. A private function with a clear name needs none.
- Keep comments out of function bodies. If a step needs explaining, extract it into a named function and document that function.
- Two exceptions are allowed inside a body, each on its own line above the code. One is the `// SAFETY:` comment required for each `unsafe` block. The other is a constraint the code cannot show, such as a driver defect.
- State facts. Leave out praise, persuasion, change history and commented-out code.

```rust
/// Applies `gain_db` to every sample in `samples`, in place.
///
/// `gain_db` is in decibels. Negative values attenuate and 0.0 leaves the
/// signal unchanged. Returns the highest absolute sample value after the
/// change, where values above 1.0 mean the signal clips.
///
/// # Errors
///
/// Returns [`GainError::NotFinite`] if `gain_db` is NaN or infinite.
pub fn apply_gain(samples: &mut [f32], gain_db: f32) -> Result<f32, GainError>
```

CI enables `missing_docs`, `clippy::missing_errors_doc`, `clippy::missing_panics_doc` and `clippy::undocumented_unsafe_blocks`, which are off by default. `clippy::missing_safety_doc` is already on. Reviewers check wording and comments inside function bodies.

### Versioning

Releases follow Semantic Versioning.

- `0.0.0` means nothing usable has been released.
- `0.1.0` is the first version people can try.
- Before `1.0.0`, new features increase the minor version, such as `0.2.0`. Releases with only fixes increase the patch version, such as `0.2.1`.
- `1.0.0` is released when every requirement of the first version is verified and the application is stable.
- Test releases add a suffix, such as `1.0.0-beta.1`.

## Glossary

Use these terms in code, documentation and issues.

General software terms follow ISO/IEC/IEEE 24765:2017, *Systems and software engineering — Vocabulary*. The standard is paid and its text was not consulted, so no definition below is quoted from it. Audio terms are defined here, with a source where one was read.

### Software terms

| Term | Meaning in Kairo |
| --- | --- |
| Requirement | A capability or quality the system must have, identified as `RF-nn` or `RNF-nn` |
| Acceptance criterion | An observable condition that decides whether a story is done |
| Verification | Checking the built software against its acceptance criteria |
| Platform | An operating system Kairo supports, with its own audio integration work |

### Audio terms

| Term | Meaning in Kairo |
| --- | --- |
| Sample | One amplitude value of one stream channel at one instant |
| Frame | One sample for every stream channel at the same instant |
| Sample rate | Frames per second, in hertz |
| Buffer duration | Frames in a buffer divided by the sample rate. 480 frames at 48,000 Hz last 10 ms |
| Capture latency | Delay from a sound reaching the microphone until the application receives it ([source](https://learn.microsoft.com/en-us/windows-hardware/drivers/audio/low-latency-audio)) |
| Render latency | Delay from the application submitting audio until it is heard ([source](https://learn.microsoft.com/en-us/windows-hardware/drivers/audio/low-latency-audio)) |
| Roundtrip latency | Delay from capture through processing to playback, roughly capture plus render latency ([source](https://learn.microsoft.com/en-us/windows-hardware/drivers/audio/low-latency-audio)). It is not the same as buffer duration |
| Dropout | An audible gap or click caused by audio data not being ready in time |
| Gain | Level change applied to a signal, in decibels |
| dBFS | Level in decibels relative to digital full scale. 0 dBFS is the maximum |
| Clipping | Distortion from a signal exceeding the range that can be represented |
| Noise gate | Processor that attenuates a signal while it stays below a threshold |
| Noise suppression | Processing that reduces background noise, including while someone speaks |
| Compressor | Processor that reduces the level of a signal above a threshold |
| Equalizer | Processor that changes the level of selected frequency ranges |
| Parametric equalizer | Equalizer whose bands have adjustable frequency, gain and bandwidth |
| Channel | Independently controlled audio source in Kairo, such as microphone, game, chat or media. For the channels inside a stream, write "stream channel" |
| LUFS | Loudness relative to full scale, measured with BS.1770. Equivalent to LKFS ([source](https://tech.ebu.ch/docs/r/r128v5_0.pdf)) |

### Windows terms

These terms describe audio on Windows. Listing them does not select an architecture. Terms for other platforms are added when work on them starts.

| Term | Meaning in Kairo |
| --- | --- |
| Audio endpoint device | Device at one end of an audio data path, such as a microphone or headphones ([source](https://learn.microsoft.com/en-us/windows/win32/coreaudio/audio-endpoint-devices)) |
| Virtual audio device | Endpoint exposed by software without its own physical microphone or speaker |
| WASAPI | Windows Audio Session API, which moves audio between applications and endpoint devices ([source](https://learn.microsoft.com/en-us/windows/win32/coreaudio/wasapi)) |
| Shared mode | WASAPI mode where the audio engine mixes streams from several applications ([source](https://learn.microsoft.com/en-us/windows/win32/coreaudio/wasapi)) |
| Exclusive mode | WASAPI mode where one application locks other audio out of the endpoint ([source](https://learn.microsoft.com/en-us/windows/win32/coreaudio/wasapi)) |
| Audio processing object (APO) | COM object that applies a signal processing effect to a Windows audio stream ([source](https://learn.microsoft.com/en-us/windows-hardware/drivers/audio/audio-processing-object-architecture)) |
