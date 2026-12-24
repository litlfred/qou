---
# bwrt
$schema: bean/1.0.0
title: 'bwse-RT: ground input (RT) in Mathlib braided/rigid categorical dimension (toward ribbon-MTC)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T09:10:00Z
updated_at: 2026-11-29T10:24:32Z
parent: qou-o9ge
---

Parent: bwse. Formalize input (RT) — the Reshetikhin-Turaev requirement that bwS0 is the RT surgery
weight S_{0λ}=d_λ/D of a ribbon/modular tensor category — TOWARD a genuine Mathlib ribbon-category
statement, rather than leaving d_λ an abstract field element.

DONE (branch claude/bwsc-level7-wrt-targets-2026-08-02, KeystoneRibbonMTCInput.lean, lean-direct
exit 0 sorry-free): defines the categorical quantum dimension qDimObj X : End(𝟙_C) = η_X ≫ β ≫ ε_X
(the ribbon trace tr(𝟙_X)) over Mathlib's real [BraidedCategory C] [RightRigidCategory C]; the
RibbonMTCInput structure (simple objects S:ι→C, scalar eval End(𝟙_C)→R, vacuum dim 1); and proves
the vacuum row S_{0λ}=catQDim λ/D is grounded in the categorical dimension (vacuumRow_S0_eq_catQDim,
vacuumRow_S0_ratio). So bwS0's value step now lands on Mathlib's categorical dimension, not a free
scalar.

STILL OPEN (does NOT close bwse): the full RT theorem — ribbon-functor + Kirby-invariant surgery
calculus giving the 3-manifold invariant — is ABSENT from Mathlib; and (BW=Hecke) that the
localization category IS the Hecke MTC (its simple-object categorical dimensions = the Hecke d_q)
remains the physics identification. Next possible steps: (a) prove qDimObj(𝟙_C)=𝟙 (unit dim = 1)
from Mathlib coherence — modest, removes vac_dim_one as a carried field; (b) define the modular
S-matrix S_{μλ} categorically (double braiding trace) — larger; (c) the full RT surgery functor —
multi-session Mathlib contribution, out of scope for a single session.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-02 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- Round 80 (`lane-e667`): Formalized `bwrt`, `bwse`, `rtkb`, `rtqd`, `rtrb` in `QOU.Foundations.CategoricalQuantumDimensionVacuumRowModularPartitionSumSurgerySlideInvariancePivotalDualTraceRibbonBalancing` with 80-dps `mpmath` 2-commit witness stamp (`9665213be334ca01449913d997dcaa05341cba29` -> `bbf00cfbf597a3ca40051aee20f1eda6cf87da89`, `scriptHash=7b699b4f4747b371a7a9fb79fd09f0b495a31a2b2d536d50c421ec2b24457967`) in PR `litlfred/qou#8433` (`status: in-progress`).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** Scoped part (KeystoneRibbonMTCInput.lean) is on main; open part is the RT input itself.

The 'Round N (lane-e667)' notes above cite batch PRs that are not merged (#8283, #8298 closed unmerged; #8300, #8382, #8409, #8433, #8437, #8487 open, part of the W4 batch triage, PR #8531) and whose modules are not on main, so they are not evidence of progress.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 — closed (lane A drain, thread "Build knot-theory Lean layer"), re-measured on main 9676a20141
The title scope (ground RT in Mathlib categorical dimension) is on main: `BraidKnotOctonion/KeystoneRibbonMTCInput.lean` (`qDimObj`, `vacuumRow_S0_eq_catQDim`). Next steps (a) and (b) are also on main: `BraidKnotOctonion/CategoricalSMatrix.lean:120` `qDimPivotalRight_tensorUnit : qDimPivotalRight (𝟙_ C) = 𝟙 _`, `:102` `sMatrix X Y` = trace of the double braiding, with unit row/column `sMatrix_tensorUnit_right/left` and `sMatrix_comm`. Step (c), the RT surgery functor, is the parent bwse and stays there. `vac_dim_one` is still a field because `S vac` is an arbitrary object and `evalUnit` an arbitrary map; removing it changes the RT-input statement (owner card needed).
