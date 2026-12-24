> Status: approved
> Last updated: 2026-12-23
> Mode: new-project

# Kairo

## Documentation

Read the relevant documents before changing the repository.

| File | Purpose |
| --- | --- |
| [Context](docs/00-context.md) | Problem, users, constraints, workflow, engineering standards and glossary |
| [Scope](docs/01-scope.md) | Product scope, exclusions and open questions |
| [Requirements](docs/02-requirements.md) | What the first version must do, identified as `RF-nn` and `RNF-nn` |

## Rules

- Before writing code, read the approved story and criteria in `docs/features/<slug>/stories.md`. If none covers the change, ask to document one first.
- Record decisions a maintainer might revisit in `docs/features/<slug>/decisions.md`.
- Verify each criterion by observation. Record unobserved results as `blocked` and specify the missing evidence.

## House rules

### Contributions

- A human takes authorship and responsibility for every contribution, including AI-assisted work. Preserve the contributor's Git identity. Every change needs a person who answers for it, so do not list an AI as author or co-author, and do not add AI attribution such as `Co-Authored-By` trailers or "Generated with" lines to commits, branches, pull requests or issues.
- Every commit requires the contributor's [Developer Certificate of Origin](https://developercertificate.org/) sign-off via `git commit -s`. Check the `Signed-off-by` trailer on each commit. Only sign off with the contributor's authorization.
- Use English for code, identifiers, comments, documentation, branch names, commits and pull requests. Use English as the source language for UI messages and internationalize all user-facing text. Translations use their target languages.
- Keep secrets, sensitive data, generated artifacts and machine-specific configuration out of version control. This includes private recordings and private working notes. Commit `Cargo.lock` once Cargo generates it and include dependency updates in the same change.
- Every contribution requires human review before it reaches `main`. The maintainer can review their own pull requests. Automated checks and AI reviews can assist the reviewer.
- Put comments above the item they describe. State what it does, what it receives and what it returns. Do not scatter comments inside function bodies or use them to praise or sell the code. Follow the [comment standard](docs/00-context.md#comments-and-documentation).
- Describe Kairo by its own purpose and features. Do not present it as based on, inspired by or a replacement for a third-party product. Name third-party products only when needed for compatibility, dependencies or attribution.
- Only contribute code and assets you have the right to license under the project license. Do not commit decompiled code or assets extracted from other software.

### Branches and merges

- Protect `main` for stable releases. All changes to it must go through pull requests. Never push directly to it.
- Use `develop` for integration and testing. People with write access can push to it directly, and other contributors open a pull request against it. Promote stable changes through a pull request from `develop` to `main`.
- Create work branches from `develop` when a change needs one. Name them `<type>/<subject>`, for example `feature/microphone-gain`, `fix/input-clipping` or `docs/audio-glossary`. The two long-lived branches are exempt.
- Write pull request titles as a short sentence that says what the change achieves, for example `Add microphone gain control`. Start with a capital letter and an imperative verb, stay under 60 characters, and leave out commit prefixes such as `docs:`, branch names and a final period. Commits keep the Conventional Commits format. Title a promotion to `main` that publishes a version `Release <version>`.

### Repository configuration

The maintainer configures GitHub in the browser. Do not change its settings from the command line.

Two rulesets are active, with no bypass exceptions.

- `main` blocks deletion and force pushes. It requires a pull request with 0 required approvals and allows merge, squash and rebase. Human review remains mandatory under the contribution rules.
- `develop` blocks deletion and force pushes.

GitHub also requires sign-off on commits made in the browser, and has secret scanning and push protection turned on.

The [checks workflow](.github/workflows/checks.yml) runs on pushes to `develop` and on pull requests. Its Rust steps are skipped until the repository contains `Cargo.toml`. After its first run on GitHub, the `main` ruleset must also require the branch to be up to date before merging and these four checks to pass:

- Formatting and lints, with rustfmt and Clippy.
- Tests.
- Sign-off and authorship, covering the DCO and human authorship.
- Secret scan, with Gitleaks.
