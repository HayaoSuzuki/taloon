---
type: Contract
title: Project baseline
description: Implemented Rust checker, verified local evidence, and operational boundaries.
status: verified
verified_by: Codex implementation agent
verified_at: "2026-11-01"
sources:
- id: renovate
  resource: ../../../renovate.json
  working_tree: modified
  sha256: e582d944c7a21bf95fb9094e1e6e0e0f51677f897acd238731e3de4b3f248082
- id: decision-kernel
  resource: ../../../crates/taloon-decisions/Cargo.toml
  revision: a7c3f93bdcea1cb9f7721c9db3d600ca666c5ac9
- id: cargo
  resource: ../../../Cargo.toml
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: toolchain
  resource: ../../../rust-toolchain.toml
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: license
  resource: ../../../LICENSE
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: scope
  resource: ../../../AGENTS.md
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: crate
  resource: ../../../src/lib.rs
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: design-inputs
  resource: ../work/initial-design/specification-inputs.md
  revision: a4914e4e9967c7e5282e29f1b994a5b5962e1a2e
- id: design-approval
  resource: ../work/initial-design/implementation-approval.md
  working_tree: modified
  sha256: 1db5df1cd88ff30c390fb2d2960c6406cec472a71b1f0e22bf8670badbc55ada
- id: runtime
  resource: ../../../src/cli.rs
  working_tree: modified
  sha256: fe07012d6c70e4c62189d30cdbb02d9bc7378be2bfae7d55ab3432cd1a7ee79b
- id: inspection
  resource: ../../../src/inspection/mod.rs
  working_tree: modified
  sha256: 974c6f80134a37a4a7c93c3ae4ba1c85d7aeaf2030cfd3ab3d45d9e1c7be04ec
- id: cache
  resource: ../../../src/acquisition/cache.rs
  working_tree: modified
  sha256: c749e57ae04b1ab23b4a21a87f896bae124eb33afa76f370525b0ba772bf6004
- id: reviews
  resource: ../work/initial-design/implementation-reviews.md
  working_tree: modified
  sha256: faafe4bcb0d755121e39fd148f766493d03d2acbc9091d8692feaadfee04420b
- id: distribution
  resource: python-distribution.md
  working_tree: modified
  sha256: 71e918f0333a14dbbdf592d91b1c1e41c289f4de11a26225774bfed15ce92b17
---
# Current baseline

taloon uses Rust edition 2024 with Rust 1.100.0 pinned for development. Workspace
Clippy settings deny `all` and `pedantic` lints. The workspace contains `taloon`
and the internal `taloon-decisions` kernel, both with crates.io publishing
disabled. The kernel keeps an independent fixed version and isolates optional
verification dependencies; its serde feature supports the existing report
schema. The checker depends on Rust crates for validated Python identities,
SPDX expressions, TOML and supporting data types.[^cargo][^toolchain][^decision-kernel]

The repository owner selected Elastic-2.0, matching hoimin. Cargo records that
license, and LICENSE contains the license text.[^cargo][^license]

# Implementation boundary

The pure library implements validated identities, Python SPDX policy, complete
uv.lock version-1/revision-5 targets and annotated origins, in-memory artifact
metadata evidence, and coverage-owning inspection/report aggregation.
The binary implements local/HTTPS acquisition, evidence caching, offline checks,
and `taloon check`. [User guidance](../../user/index.md) owns operational details
and tested prerequisites.[^crate][^runtime][^inspection][^cache]

[Stage reviews](../work/initial-design/implementation-reviews.md) record five
self-review passes for each of the eight completed stages, actual tests, Lean
proof/corpus correspondence, properties, fuzzing, and fixes. The fresh independent
[whole-change review](../work/initial-design/final-review.md) found two issues,
both corrected and regression-tested. The
[process performance record](../work/initial-design/performance.md) records the
locally met warm-cache goal and its fixture/environment limits.[^reviews]

Initial local verification used macOS arm64. The implemented checker subsequently
passed its Ubuntu CI, documentation and dependency-policy workflows at
`1509b7c` in PR #3. These results establish their recorded scope,
not legal completeness of upstream declarations or arbitrary Rust/I/O
correspondence to Lean.[^reviews]

The [inspection specification](license-inspection.md) and
[pure-core design](sans-io-design.md) record the approved inspection contract.
The [Python distribution decision](python-distribution.md) supersedes deferred
publication: maturin binary wheels, Python 3.14/3.15, main-source quality gates,
original build signatures, and TestPyPI→PyPI publication are configured. External
publisher registration and actual uploads are separate observed states; see the
distribution evidence and release procedure.[^scope][^design-inputs][^design-approval][^distribution]

# Recheck conditions

Update this baseline when the compiler, license, package layout, dependency inspection design,
or publishing policy changes. Add independently retrievable decisions for
metadata acquisition and policy contracts as they become concrete. Do not infer
runtime guarantees beyond the recorded checks and supported input ranges.[^cargo][^crate]

[^cargo]: [Cargo metadata and lint policy](../../../Cargo.toml).
[^toolchain]: [Pinned Rust toolchain](../../../rust-toolchain.toml).
[^license]: [Elastic License 2.0](../../../LICENSE).
[^scope]: [Project scope](../../../AGENTS.md).
[^crate]: [Initial library](../../../src/lib.rs).
[^design-inputs]: [Owner decisions for the initial implementation](../work/initial-design/specification-inputs.md).
[^design-approval]: [Written-design approval and review requirement](../work/initial-design/implementation-approval.md).

[^runtime]: [Runtime setup and CLI](../../../src/cli.rs).

[^inspection]: [Coverage-owning inspection](../../../src/inspection/mod.rs).
[^cache]: [Evidence persistence](../../../src/acquisition/cache.rs).
[^reviews]: [Actual stage verification and decisions](../work/initial-design/implementation-reviews.md).
[^distribution]: [Distribution decision](python-distribution.md).

## Locked license descriptions

The pure Description API and `taloon describe <package>` provide policy-free
license observations over a selected locked closure or the whole external
inventory for a workspace name. The [inspection contract](license-inspection.md#license-description-command)
and [user command guide](../../user/usage.md#describe-package-licenses) own its
selection, evidence, output and exit rules. The [implementation review](../work/describe-licenses/implementation-review.md)
records local/hosted verification boundaries; a configured command or model
alone is not evidence of a published wheel version.

[^decision-kernel]: [Internal decision kernel package](../../../crates/taloon-decisions/Cargo.toml).

## Dependency maintenance

Use the newest compatible stable third-party releases, preferring upstream LTS
where available. The [November 2026 refresh](../work/third-party-refresh/review.md)
records upgrades, validation and the coordinated Creusot environment migration.

### Automated update proposals

The Renovate configuration was adapted from hoimin at
`242ed683577179e641b80c82f2b2a0cd40c9bb61`. It uses the recommended presets
and requires a minimum release age of three days for all updates, including
production dependencies and GitHub Actions.
One global minimum keeps the waiting period consistent across groups. Keep
age checks strict and group production and development updates separately.[^renovate]
Cargo and PEP 621 use `update-lockfile` with lockfile maintenance enabled.
Exclude test fixtures and documentation from dependency extraction.
Updates remain subject to normal PR review and required CI.
This configuration leaves automerge disabled.

Keep the Python CI lanes at 3.14 and 3.15, within the declared support range;
changing supported minor versions requires a coordinated support change. The
hoimin release-runner Ubuntu 22.04 restriction does not apply here: taloon's
Linux wheel baseline is controlled by the pinned maturin container.

This configuration adds proposals for supported built-in managers. It does not
add custom extraction for shell tool versions, Lean archive checksums, the
external Creusot recipe or image provenance pins. Rust toolchain proposals still
require alignment with Cargo's minimum version. Creusot standard contracts,
verifier/solvers, exact license exceptions and attested image must be upgraded
together using the [formal procedure](../../../formal/creusot/README.md). Review
both Cargo lockfiles and the exact license exceptions when accepting updates.

The repository configuration does not install or grant access to the Renovate
GitHub App; the app must separately have access to this repository. Dependabot
security alerts/updates retain their existing ownership in the
[GitHub protection decision](github-protection.md).

[^renovate]: [Renovate dependency update policy](../../../renovate.json).
