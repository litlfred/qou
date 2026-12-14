import QOU.Transcendental.MassTheory.FormCTwoLoopNormalisation.ThetaSelectedChannel

/-!
# Form C, hypothesis H-fact: is the per-loop normalisation applied once per loop?

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-hfact.md`. Follows
`FormCTwoLoopStructure` (part (i): two loops give `a₀² · U⁻¹`). H-fact has two parts:
(1) the step `a₀ ↦ μ₁` (Φ: `channelCount · μ₁ = a₀`) applies once to each independent loop;
(2) `Δ_{B₃}` sits in the graph value, not in a connected part of the measure.

This file adds **no instance or term of `GermPeriodShare`**, no axiom, no change to Form C or
any core definition, and wires nothing into compute. The Φ equation enters only as an
explicit hypothesis `hΦ : channelCount * μ₁ = a₀`. No measured value enters.

## Part (1): the channel share

* `symanzik_basis_invariant`: the graph value `det A = U` does not depend on the basis of
  `H₁` of the graph (a unimodular change `A ↦ Mᵀ A M` keeps `det A`). So the number of
  per-loop factors, `b₁ = rank H₁`, is intrinsic.
* `thetaFlows_card`: the channel labels of the θ graph that are conserved at both vertices
  (Kirchhoff rule, values in a finite abelian group `G`) number `|G|^2 = |G|^{b₁}`.
  Unconstrained edge labels number `|G|^3 = |G|^{#edges}` (`thetaEdgeLabels_card`).
* `const_of_perLoop_invariant`, `perLoop_share`: if the channel weight on `C^L`
  (one channel per loop) is unchanged when the channel of **one** loop is changed
  (per-loop channel symmetry), every channel carries `total / |C|^L`.
* `twoLoop_share_eq_mu1_sq`: with `|C| = channelCount`, `hΦ`, and the channel-summed two-loop
  total `a₀²` (the two Gaussian loops of `twoLoop_plane_factor`), the selected channel is
  `μ₁²`, i.e. the measure factorises (`twoLoop_factorizes_of_perLoop`).
* `diagonal_share`, `diagonal_not_enough`: the corpus ρ (`PerLoopMeasureShadowAssembly`)
  acts on one loop. Applied **diagonally** on two loops (`ρ ⊗ ρ`), it forces only
  `w(++) = w(−−)`, `w(+−) = w(−+)`; then `w(++) = T/2 − w(+−)`, and the share `T/4` holds iff
  the mixed channels weigh the same as the pure ones. A diagonal-symmetric weight with
  share `T/2` exists. So diagonal ρ does not give `μ₁²`: the step needed is per-loop symmetry.

## Part (2): the thermal factor separates

* `reeb_plane_separate`: if the thermal weight `F n` depends only on the Reeb charge `n` and
  the plane Gaussian does not depend on `n`, the charge sum of the normalised two-loop
  integrand is `(1/(4π))² · (Σ' F) / U`: measure `a₀²` times a graph value.
* `separation_iff_charge_independent`: for a plane coefficient `c n` that may depend on the
  charge, `Σ F n · c n = c₀ · Σ F n` for all finitely supported thermal weights iff
  `c n = c₀` for every `n`. The defect `Σ F n (c n − c₀)` is a connected part
  (`chargeDependent_split`).

The earlier steps of this file are a chain of modules under `FormCTwoLoopNormalisation/`, one
archimedean step each (issue #12834).

Archimedean step: T2 reeb_plane_separate
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCTwoLoopNormalisation

open Real MeasureTheory
open QOU.Archimedean.FormCTwoLoopStructure
open QOU.MassTheory.EmPerLoopMeasureConditional (channelCount channelCount_eq_two)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure Factorizes)

/-- **Separation.** If the thermal weight `F n` depends only on the Reeb charge `n`, the
charge sum of (normalised two-loop plane Gaussian) × `F n` is `a₀² · (Σ' F) / U`:
the measure `a₀² = (1/(4π))²` times a graph value that carries all of the thermal content. -/
theorem reeb_plane_separate (F : ℕ → ℝ) {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ∑' n, F n * ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2))) ^ 2 =
      (1 / (4 * π)) ^ 2 * ((∑' n, F n) * (1 / (a * c - b ^ 2))) := by
  rw [twoLoop_plane_factor ha hD, tsum_mul_right]
  ring

end FormCTwoLoopNormalisation
end QOU.Archimedean
