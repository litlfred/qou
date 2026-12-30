---
# qou-atpth8ap7
$schema: bean/1.0.0
title: 848 review records name the block's old path; new reviews cannot be written
status: completed
type: task
priority: high
created_at: 2026-12-23T06:49:30Z
updated_at: 2026-12-30T03:54:00Z
parent: qou-trd0
---

848 files under `test/attestations/block-qa/` name a block path (`subject.path`, `subject.id`) that differs from their own location: the chapter reorganisation moved the files and not the names. `folio/pipeline/qa-agent-entry.ts` then refuses to write ("attestation store corrupt"), so no review can be recorded for those blocks. Measured 2026-12-23 on lane2-surreal with main merged.

Fix: rewrite `subject.id` and `subject.path` to the file's location, for files whose location holds the block. A check in the move script would stop it coming back. One file (birthday-axioms-underdetermine) is already repaired on lane2-surreal.

## Done when
The count is 0 and the block-move tool rewrites both fields.

## 2026-12-30 — Verified Completed on `origin/main` @ `0eccf6c1084` (Wave-7 Status-Lag Audit, `qou-y48h`)
Re-ran `python3 scripts/attestation-subject-paths.py --check` on `origin/main` @ `0eccf6c1084`:
- `attestation-subject-paths: 0 store(s) name a path other than their own` (`exit 0` across all `4,788` `test/attestations/block-qa/**/*.attestations.json` stores).
- PR `#18127` (`a9a67ee93b1`) repaired all moved stores and added `scripts/attestation-subject-paths.py` (`--check` / `--fix` rewriting both `subject.id` and `subject.path`), and commit `f40451cda8e` added `--paths` / `--selftest` and wired the subject-path guard into `scripts/check-sidecars.sh`. Both halves of `Done when` are satisfied in full (`0` open conjecture references).
