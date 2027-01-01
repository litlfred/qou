---
# qou-r16m
$schema: bean/1.0.0
title: 'Infinitesimal vacuum (conj:vacuum-epsilon): same gap as qou-8kbo'
status: scrapped
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - infra-blocked
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:00Z
updated_at: 2026-12-27T07:33:04Z
parent: qou-gdcu
---

**State on main 636d864766 (2026-12-27).** There is no `sorry` and no instance. The file `QOU/AppendixSurreals/VacuumEpsilon.lean` and the placeholder class `VacuumEpsilon` are gone (retired to fsh-guts in PR #17196). `conj:vacuum-epsilon` now points at the class `QOU.AppendixSurreals.VacuumEpsilon'` in `QOU/Observations/Conjectures.lean`, which has no instance.

**What is open.** The class cannot be proved or refuted as it stands: it speaks about `QOU_VacuumEnergy`, which is an `opaque` constant with no definition. It also says that *some* carrier element has vacuum energy epsilon, while the paper says *every* surreal QOU has it. The missing object is a surreal QOU with a geometric energy Geom(L) for links. That is exactly bean qou-8kbo, which already lists `conj:vacuum-epsilon`.

**Proposal.** Close this bean as a duplicate of qou-8kbo. Note for qou-8kbo: `conj:vacuum-epsilon` has no `tracking` field; it should name qou-8kbo.

## Earlier description and history (from August 2026 on; superseded by the text above)

**File:** `QOU/AppendixSurreals/VacuumEpsilon.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/AppendixSurreals/VacuumEpsilon.lean

### `instance:VacuumEpsilon`  —  line 52  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `noncomputable instance : VacuumEpsilon `
- **Cited:** `[manuscript]`
  - [manuscript] quantum-observable-universe/appendix-surreals/vacuum-epsilon.ts
- **Tractability:** §3b conjecture-instance: open QOU conjecture (vacuum-epsilon surreal infinitesimal).
- **Next step:** This sorry IS the open QOU conjecture (§3b instance). No proof attempt — it is the honest open marker. Close only by a genuine derivation, never a fabricated instance.

## Round 71 Update (PR #8483)
- De-vacuified and extended in PR `litlfred/qou#8483` (`claude/round71-devacuify-6qbv-b9cj`, HEAD `ccf4b5dbe70005deb5de8ba21a4dcf809c5178db`, C1 `7580772c921dba1792c7df67cfdeb7db65a5b8f8`), compiled with Lean 4.24.0 (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 major, 0 advisory` across all 6 directory-mode static audit scripts) and verified with 80-dps `mpmath` witness `computations/probes/round71-devacuify-6qbv-b9cj.witness.json`.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Open section-3b vacuum-epsilon conjecture. #8483 open, unmerged.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — Lean honesty re-check (owner card "Both of those"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
On main `QOU/Observations/VacuumEpsilon.lean` has no global instance (line 49 keeps it only as a comment) and 0 non-comment sorry. Nothing to change for honesty; the open conjecture stays open, so the bean stays todo.



## 2026-12-27 07:34Z closed as a duplicate of qou-8kbo
Reconciled on main 636d864766: the class was retired in PR 17196. conj:vacuum-epsilon points at VacuumEpsilon' in QOU/Observations/Conjectures.lean, which has no instance and is stated about an opaque constant. The missing object is tracked in qou-8kbo, which already lists this conjecture.
