---
thread: Pursue Witt class condition for hypercharge
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMxKYPmABa4CYgfKry1dg2L
state: done
updated: 2026-12-05T09:10Z
---
# Pursue Witt class condition for hypercharge

## Goal and state
Read the hypercharge anomaly as a Witt-group condition (DGNO arXiv 0906.0620, DMNO arXiv 1009.2117; braided-literature survey item 3). Proved, sorry-free: the Z/6 glue of SU(3)_1 ⊠ SU(2)_1 ⊠ (Z/30, ℓn²/60) is isotropic iff ℓ ≡ 1 mod 12 and Y_Q = ±1/6; H^⊥/H = SU(5)_1 of Witt order 2; mod-16 Weyl count is 0 with the neutral singlet, 15 without. Both conditions are provably blind to the sign of Y. Sign of Y (qou-h0zz) stays open; nothing adopted.

## Open PRs and branches
- litlfred/qou#11648 Hypercharge as Witt-class and mod-16 conditions — MERGED
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull
  Files: QOU/StandardModel/HyperchargeWittClass.lean, HyperchargeZ16Count.lean; blocks prop:hypercharge-glue-witt-class, prop:weyl-fermion-count-mod-sixteen.

## Next derivation step
Hunt a Witt class of order > 2 (non-real Gauss sum) among QOU's pointed categories: the only metric-group invariant that could see orientation and so fix the sign of Y.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM4HwPkLchfJ7kj16EXUkC89 "Which Witt-type path next?" — closed on option 0 (Z/16 count) under the standing "take recommended" rule via the coordinator; NOT Carl's own tap.
- Nothing else waiting.

## Beans
- qou-h0zz (sign of Y) — open; PR 11648 adds two structural exclusions. Bean text not yet updated.
- qou-n24q (hypercharge bit epic) — in progress; link PR 11648.

## Notes for the next session
Memory note [[hypercharge-witt-class]]. Assumed inputs: level 1 for SU(3), SU(2); n = 30Y; B−L assignment; content 1⊕10⊕5̄; Ω₅^{Spin-Z4} ≅ Z/16 cited (arXiv 1808.00009), not formalised. Pushing to qou needs add_repo(push) for the session. No empirical values in proofs, no fitting.
