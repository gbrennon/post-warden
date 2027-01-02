# Changelog

## [Unreleased]

### Features

- Add post rule domain

- Define application ports and dtos

- Add post analysis service

- Add Devvit infrastructure adapters (#5)

- Wire rule persistence and post analysis routes (#6)

- Add moderator rule configuration (#7)

- Add Damn Fine Filter brand assets (#14)

- Complete pure-layer behavior coverage

- Add custom rules editor (#17)

- Migrate legacy rules settings

- Add dynamic moderator rule editor


### Bug Fixes

- Use internal Devvit endpoints (#10)

- Render rules in installation settings

- Preserve editor select defaults


### Refactor

- Complete domain class contracts

- Move HTTP wiring into presentation layer (#9)


### Documentation

- Remove stale configuration flow

- Split layer guides and add license

- Add navigable documentation index

- Mark legacy rules setting

- Describe dynamic rule editor

- Update presentation layer map

- Link dynamic rule editor

- Explain Devvit versioning

- Index release versioning guide

- Clarify Devvit upload workflow

- Add automated changelog

- Document release CI and secrets

- Document Codeberg release CI

- Verify Codeberg runner requirements


### Testing

- Satisfy editor lint rules


### Continuous Integration

- Automate Devvit versioned releases

- Use local Devvit CLI

- Gate release deployment on merged branches

- Remove manual Devvit deploy workflow

- Move workflows to Forgejo

- Configure Codeberg runner label

- Use Codeberg small runners

- Lint Codeberg runner label

- Split lint from build jobs

- Harden shellcheck installation

- Remove unsupported Forgejo permissions


### Miscellaneous Tasks

- Ignore feature worktrees

- Choose unique app slug (#11)

- Let Devvit create the playtest subreddit (#12)

- Pin the dedicated playtest subreddit (#13)

- Document module layer responsibilities

- Sync package version to 0.0.5

- Sync package lock version

- Pin Devvit CLI dependency

- Lock Devvit CLI dependency
