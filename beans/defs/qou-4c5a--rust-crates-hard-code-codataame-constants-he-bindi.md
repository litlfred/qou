---
# qou-4c5a
$schema: bean/1.0.0
title: Rust crates hard-code CODATA/AME constants; ⁴He binding literal is wrong
status: completed
type: bug
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:27Z
updated_at: 2026-12-22T11:52:31Z
parent: qou-10v9
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/11247 (#11247). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

_2026-12-22T11:52:17Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Done on main, completed.** Every point of #11247 is landed:
- `crates/qou-constants/src/generated.rs:4581`: `B_4HE_MEV ... value: "28.295662378", sigma: Some("0.0000008")`, generated from `library/ame-2020`; `lib.rs:151` asserts it.
- `crates/qou-gg-eval/src/scalars.rs:59`: `pub const AME2020_B_4HE_MEV: &str = qou_constants::ame2020::B_4HE_MEV.value;` (the wrong `"28.295673"` literal is gone; B(²H), B(³H), B(³He) are read the same way).
- Commits `6e04cd340ce` (witnesses re-run on corrected AME2020), `2e569440ecd` (q0 solved from KG CODATA, 12 typed literals drained), `0642a4f4e10` (PDG read through qou-constants).
- The remaining CODATA-2018 mentions in `hecke-engine` are labelled, pinned by test (`provenance.rs:77`), and kept on purpose for older certificates.
Issue #11247 is still open on GitHub; it can be closed.
Checked against qou `main` at `6395eb2455`.
