---
thread: Prove q-NS Part A blowup
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMCjL6c57zakke2twKwcuLXY
state: working
updated: 2026-12-05T09:07Z
---
# Prove q-NS Part A blowup

## Goal and state
This thread works on Part A of `conj:regularity-breakdown`: Ω(q) → ∞ as q → 1⁺. Everything is algebraic Lean, and Part A stays OPEN.

Merged to main on Dec 4:
- the one-link estimate (#11301);
- the dissipation window (#11338);
- the scales, proved without logs (#11356);
- the eigenvalue cut (#11367);
- triple-product positivity, `haar_triple_nonneg` (#11418, from a sibling thread);
- the unconditional Γ sign law (`q_ns_gamma_sign_law`, which came in with #11418).

So Γ is net dissipative on every triad. An energy-conserving cascade therefore has to come from the advection, not from Γ.

Carl chose Temam's skew-symmetrised advection B̃, defined beside the corpus B. `def:q-navier-stokes` is unchanged.

## Open PRs and branches
- qou#11719, audit comparing the candidate advections — in the merge queue
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qns-advection-options-2026-12-05 && git pull
- qou#11727, B̃ in Lean (`q_ns_skew_advection.lean`) plus the owner-rulings row — in the merge queue; the merge manager has verified the tap
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qns-skew-advection-2026-12-05 && git pull

## Next derivation step
Compute the B̃ modal couplings C̃_{npr} on the Peter–Weyl modes of O_q(SU(2)), not only on the Cartan block. Then feed them to `ModalTriad.ofTransportSkew` (`skewC_pairwise` supplies its `hskew`). After that, test whether B̃ moves a non-infinitesimal share of energy into the window δ^{-1/2} ≲ m ≲ δ^{-1}, using `flux_not_infinitesimal_window`.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMXjBQcQJrJoT1VgmehzErSi, "pick an advection" — TAPPED by Carl at 08:41:22Z, option "D: skew form B̃". Recorded in owner-rulings.md via #11727.
- Nothing else is waiting on Carl.

## Beans
- qou-q3dc (Part A needs q-CG or a modal model) — open; notes added through PR #11727
- qou-pa7n (Part A needs a modal model of the nonlinearity) — open

## Notes for the next session
- Memory: /channel_private/qns-triad-eigen-signs.md.
- Audits:
  - docs/audits/2026-12-04-qns-triple-product-positivity.md
  - docs/audits/2026-12-05-qns-advection-options.md
- Lean overlay: build each dependency first with `scripts/lean-overlay-env.sh build QOU/FluidDynamics/<f>.lean` (the overlay does not build the import cone), then `check -DautoImplicit=false -s 65536 <abs path>`.
- Finset.sum_comm needs `import Mathlib.Algebra.BigOperators.Group.Finset.Sigma`.
- Rules: no empirical values or fitting. Never self-merge: hand every PR to the merge-manager thread cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ.
