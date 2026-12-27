---
# qou-odi6
$schema: bean/1.0.0
title: 'SM gap: instance of EWHiggsTorusLinkTriplet, and the weak carrier reading T(2,4) versus T(3,5) (ledger C6)'
status: in-progress
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:32Z
updated_at: 2026-12-26T12:25:00Z
parent: qou-4iop
targets:
    - 'rem:q-chiral-root-of-vacuum-loop'
    - 'prop:ew-trace-ladder-order'
---

## Gap
The weak and Higgs carriers are asserted to be T(2,4), T(2,6), T(2,8) (N12). The forces table gives T(3,5) for the weak force; the two have different Hecke traces and no identity relates them.

## Lean class / file
knots-particles-confinement/electroweak-higgs-torus-link-triplet.lean : EWHiggsTorusLinkTriplet (dependent on EWSelectionPrinciple, EWSectorAssignment; no instance)

## What would discharge it
Derive the selection principle that picks the triplet, and state which object is the boson and which the force carrier; or name the reading in the N-table. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
thread "Settle weak carrier and EM exponent" (https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu5LHMPAoprcqGpKVvXdMnZW), claimed 2026-12-13, branch claude/project-thread-corfiw

## Source
PR 14055 §3b, §7 C6; PR 14062 §3c. Epic qou-4iop, milestone qou-htfv.

## Note 2026-12-13T12:40:53Z (thread "Derive Higgs prefactor", issue #14072)
Already claimed by thread "Settle weak carrier and EM exponent"; not double-claimed. Input for it: the EW tree N_v^tree = q*([2]/2)*[4][6][8] is symmetric in the three exponents, so the W/Z/H assignment of T(2,4), T(2,6), T(2,8) does not enter v_weak; {4,6,8} is forced given N12; only the leading q^1 is a selected integer (computations/standard_model/higgs_prefactor_ew_tree/). No instance of EWHiggsTorusLinkTriplet can be extracted from v_weak.

## 2026-12-13T12:43:44Z result (PR 14098, issue 14097)
Reduced to one premise: the weak label on T(3,5) is a role, not a carrier. Lean WeakCarrierComponents.lean (sorry-free): sigma_0^4 closes to 2 components, (sigma_0 sigma_1)^5 to 1, so T(3,5) is not an EW particle under N12's two-component rule; W = T(2,4). No ACCURACY line reads T(3,5); its only number-bearing use is [10]_q in alpha_EM. Label clash: 45 blocks "weak", electroweak-higgs-torus-link-triplet says "EM/strong sector" (owner wording decision). Still open: selection principle C1, instance of EWHiggsTorusLinkTriplet. Audit docs/audits/2026-12-13-weak-carrier-and-em-exponent.md.

## Owner ruling 2026-12-13 13:54Z
"Keep 'weak' as a role label": T(3,5) is the saturating weak-vertex carrier as a role, not an EW gauge boson (N12, one-component closure). The triplet block's wording is now "saturating force carriers" (PR #14098, 85ee5f5e32). Still open: C1 selection, C_sector, and no instance of EWHiggsTorusLinkTriplet (named choices, N12).

## 2026-12-13 genus budget
PR #14098 merged. PR #14156 (issue #14155): C1 and C2 reduce to one premise, the genus budget (genera {1..m} totalling -χ(Σ₄)=6), Lean EWEulerBudget.lean, sorry-free. Still open: the budget itself, C_sector, the W/Z slot label (the EM trace form can't select it; scope a).

2026-12-13 17:40Z (held locally, PR after #14156 merges): braided restatements (BraidedCarrierSelection, BraidedRestatements, T2ChiralLoopRoot), Vol I remark rem:q-chiral-root-of-vacuum-loop (owner card "Yes, remark + Lean"), and WZMassFromLoop: the W/Z mass map 2P_m is a polynomial in the loop value d (h^2 = d^2 - 4), the same at both chiral roots, slot forced for d^2 != 4. The premise is restated through d; no root choice needed. Sector assignment stays named (mirror-even twist parts are all polynomials in d).

2026-12-13 ~18:05Z (thread "Settle weak carrier and EM exponent", PR #14160 head 9501519caf): Higgs rows in braided monoidal terms, Lean sorry-free: HiggsCupCapChannel, HiggsExchangeSign, GoldstoneChargeGrading, HiggsSelfConjugate, HiggsChiralConnection, HiggsFrobeniusNakayama. Owner read the "weird duality" as "own antiparticle" (owner-rulings row). Field vs boson: Frobenius unit/counit (nu-fixed) vs ripple along the unit; Goldstones = counit-traceless. Open: P1 (h) vs P2 ([2]) vacuum scalar disagree; "Higgs highest" only from the shared-slot postulate; 4_1 not forced. Audit docs/audits/2026-12-13-higgs-braided-properties.md.

2026-12-13 ~18:30Z (PR 14160, b4554cf013): EWCarrierLadder.lean proves the bare ladder order 2P_2<2P_3<2P_4 at both roots (d^2 != 4); paper prop:ew-trace-ladder-order. Observable checks (audit 2026-12-13-higgs-braided-properties.md): m_Z/m_W = (P3/P2)([2]/2)^2 is +170 ppm vs PDG 2024 (1.0 sigma), 0.5-0.7 sigma vs ATLAS/CMS 2024, 8.3 sigma vs CDF 2022; dressing power k=0,1,3 is 32-64 sigma off, but k is still underived (choosing it by fit is selection). Weinberg block cot = q^-4 fails (0.66 vs 1.82). Caution: pole masses carry ~1% radiative corrections.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of the genus budget (genera 1..m totalling 6) and of the sector assignment C_sector.

## 2026-12-26T11:40Z claim (thread "Derive electroweak hypercharge and Higgs", branch claude/odi6-triplet-instance-2026-12-26)
Attack: derive the genus budget and C_sector from the 12-20 N12 restatement (unique maximiser of the even-twist trace) and Euler additivity on Bring, then build an instance of EWHiggsTorusLinkTriplet, or name the exact residual premise.

## 2026-12-26T12:25Z result (S4 thread)
Reduced to named premises, not derived. Genera {1,2,3} follow from the 2026-12-20 N12 restatement (triple_of_maximiser); total 6 and g <= 3 stay N12 premises (one_one_four_beats shows g <= 3 is needed). Sector map W->T(2,4), Z->T(2,6), H->T(2,8) follows from g' != 0, the F4 quartic inequality g^2+g'^2 < 8 lambda, and N12 mass-map reading (slots_forced). Every class field is now a theorem from explicit premises (tripletOfPremises); classes themselves are weak (inhabitable by bare data). Lean EWHiggsTorusLinkTripletReduction.lean, branch claude/odi6-triplet-instance-2026-12-26 @671748479d (no PR; owner card). Audit docs/audits/2026-12-26-odi6-triplet-instance.md.
