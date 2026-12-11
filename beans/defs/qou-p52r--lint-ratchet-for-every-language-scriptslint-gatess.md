---
# qou-p52r
$schema: bean/1.0.0
title: 'Lint ratchet for every language: scripts/lint-gates.sh + lint-baseline.json + dispatch-only lint-report.yml'
status: completed
type: task
priority: normal
tags:
    - lint
    - qa
created_at: 2026-11-28T18:24:56Z
updated_at: 2026-11-29T16:44:59Z
parent: qou-trd0
---

Owner 2026-11-28: linting is part of the development process for every language. qou ran no lint at all (baseline doc: lint-baseline-2026-11-28). This bean adds scripts/lint-gates.sh (report-only ratchet over ruff must-pass set, clippy, rustfmt, shellcheck -S error, actionlint >= 1.7.12, eslint, Batteries runLinter via generated aggregators, lean-best-practices critical, sorry/axiom), commits scripts/lint-baseline.json with the 2026-11-28 counts, adds dispatch-only .github/workflows/lint-report.yml, and documents it in AGENTS.md (post-merge sweep) and skills/local/lean-build-hygiene.md. Not a pre-merge gate (owner ruling 2026-11-27). Branch claude/qou-lint-gates-20261128.

Follow-up needing owner OK (code untouched here): 8 clippy deny-by-default errors — 7 not_unsafe_ptr_arg_deref in crates/hecke-engine-c/src/lib.rs (FFI signatures would become unsafe fn) and 1 approx_constant in crates/hecke-engine/src/seminormal_mpfr.rs:28 (LOG2_10 literal).


2026-11-28: PR #10113 rebase-merged to main as 77bc00757 (merge guard PASS, gen-block-jsonld --check clean). Open follow-up: the 8 clippy deny-by-default errors (owner OK needed); 3 Lean libraries (QCalculus, HeckeTemperleyLieb, BraidKnotOctonion) unmeasured until a fresh olean cache; hecke_engine.h header drift vs cbindgen output.
