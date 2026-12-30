---
# qou-g48s
$schema: bean/1.0.0
title: 'Lean cleanup: move generic mathematics into MathlibExt (mathlib-contrib)'
status: todo
type: epic
priority: normal
tags:
    - constructive
    - lean-cleanup
created_at: 2026-11-29T14:25:21Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
targets:
    - 'rem:mathlib-upstreaming-laurent-pl-links'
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

## 2026-11-29 reconciliation with the approved layout
The two-tier layout (owner 2026-11-23, bean qou-lnkg, landed PR #9364 via qou-lref) keeps six Tier-B Reservoir libs. Tier-B files must NOT move into MathlibExt. Batch-1 plan withdrawn (7 of 8 files were Tier-B). Remaining scope inside the layout: (1) MathlibExt->QOU import leaks in FiveTwoRogersReflection and BorelSingularity; (2) three MathlibExt locations with two namespace styles; (3) scratch files scratch_matrix, CheckAbs, scratch_lean; (4) generic QOU/ files to the lib named in docs/audits/2026-11-24-lean-reservoir-module-map.json. Owner card posted; recommended (1)+(3) first.

## 2026-11-29 progress (owner chose option C: A, B, then QOU/ files by map)
- A done: PR #10386 (issue #10383). Moved BorelSingularity, FiveTwoRogersReflection, FiveTwoAbelFiveTerm to QOU/Transcendental/MathlibExt; scratch files to the fsh-guts branch. Lean-direct 81/81 ok.
- B: QOU/MathlibExt/{PL,OctonionDerivations} are compat shims, not misplaced (moving them would leak). Remaining naming question on an owner card: 285/342 files, 3955 decls in QOU.* namespaces.
- C: the 2026-11-24 module map is fully applied (0 modules still at an old path the map moves). 64 pure-math files sit in lib QOU by that map; moving them needs a new classification (owner call).


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-02T00:43Z (`merge-steward`):** Landed **`PR #10826`** (Owner Ruling Option 1 on `folio/pl-knot-topology/`: exported to standalone branch `origin/claude/mathlib-contrib-pl-knot-topology-export-20261201` @ `c2703127237a`, removed from `folio/folio.ts` & `folio/`, and added `reidemeister1932` + `alexander1923` primary-source citations in `rem:mathlib-upstreaming-laurent-pl-links`, `26c1010e6564` -> **`8b893d6f553705139c2dedadba6e3a508079e2cb`**, `rebase`, `run-validate.ts`, `negative-voice-audience-audit.ts` & `merge:guard 10826` `PASS`).


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw), triage (excluding qou-lwoj):** no new movable item found beyond what is recorded. A and the module-map pass are done; the 64 pure-math files in lib QOU still need the owner's classification call (card already posted 2026-11-29). New generic work from this session lands directly in MathlibExt with Mathlib-style namespaces (MathlibExt/HurwitzExpLog.lean, extending HurwitzSeries). Waiting on owner.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
