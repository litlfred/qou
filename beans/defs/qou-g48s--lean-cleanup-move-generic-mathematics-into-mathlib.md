---
# qou-g48s
title: 'Lean cleanup: move generic mathematics into MathlibExt (mathlib-contrib)'
status: todo
type: epic
priority: normal
tags:
    - constructive
    - lean-cleanup
created_at: 2026-11-29T14:25:21Z
updated_at: 2026-11-29T14:25:21Z
parent: qou-b86f
---

Owner, 2026-11-29 (verbatim): "lets try to clean up all the lean.  (uner matlib-contrib i guess)". Reading taken: move Lean that is generic mathematics (no QOU physics content) out of QOU/ and the sibling libraries into the MathlibExt library, which is the mathlib-contrib layer, with a narrative QA block per new file.

Baseline, measured 2026-11-29 on branch claude/project-thread-rry9u6, folio/quantum-observable-universe/lean. 'Generic candidate' = imports only Mathlib AND no physics vocabulary (proton, muon, mass, binding, MeV, q₀, CODATA, ...) in the file. Crude proxy, so the counts are upper bounds on what can move, and the sorry counts include the word in comments.
- QOU: 2928 files, 1251 Mathlib-only imports, 443 generic candidates (118 mention sorry)
- BraidKnotOctonion: 773 / 229 / 116 (35)
- HeckeTemperleyLieb: 542 / 157 / 79 (35)
- QCalculus: 71 / 37 / 20 (5)
- TwistedFrobeniusHopf: 24 / 20 / 12 (5); CompactQuantumMetrics: 37 / 9 / 8 (0)
- MathlibExt: 290 files; 2 import QOU/QCalculus (boundary violations): MathlibExt/FiveTwoRogersReflection.lean, MathlibExt/BorelSingularity.lean.
BASELINE: re-measure before quoting.

Plan (waiting on owner's option pick): inventory per file first (generic vs QOU-specific, sorry status, importer count), then move sorry-free generic files in batches with deprecated aliases so downstream imports keep compiling, lean-direct verified per batch. Related: qou-w4la (push decls to generic R), qou-68a4 (boundary moves).
