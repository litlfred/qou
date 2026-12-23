/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.SphereAreaFormula
import Mathlib.Analysis.InnerProductSpace.Calculus


/-!
# The Gauss map of a curve: average crossing count as an integral

For a differentiable curve `γ : ℝ → ℝ³` with derivative `γ'` and a measurable set `U` of pairs
`(s, t)` with `γ s ≠ γ t`, the Gauss map `u (s, t) = (γ t - γ s) / ‖γ t - γ s‖` satisfies

`∫⁻ v ∂σ, #(U ∩ u⁻¹ {v}) = ∫⁻ (s, t) in U, |det (γ' s, γ' t, γ t - γ s)| / ‖γ t - γ s‖³`

(`lintegral_toSphere_encard_gauss_eq`), with `σ` the surface measure on the unit sphere `S²`
(total mass `4π`). A pair `(s, t)` with `u (s, t) = v` is a chord of the curve in direction `v`,
that is, a crossing of the projection of the curve along `v`; so the left side integrates over all
directions the number of crossings that the pairs in `U` produce.

The proof applies the area formula for maps into the sphere
(`lintegral_toSphere_encard_eq_lintegral_abs_det`) to `u = ‖w‖⁻¹ • w` with `w = γ t - γ s`. The
derivative of `u` is `‖w‖⁻¹ • w' + (d‖w‖⁻¹) ⊗ w`; in the triple product with `u`, which is a multiple
of `w`, the second term drops out, leaving `‖w‖⁻³ det (w, -γ' s, γ' t)`.

Archimedean step: T3 lintegral_toSphere_encard_gauss_eq

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set
open scoped ENNReal

/-- **The Gauss map of a curve: the sphere integral of the crossing count.** -/
theorem lintegral_toSphere_encard_gauss_eq {γ γ' : ℝ → EuclideanSpace ℝ (Fin 3)}
    (hγ : ∀ t, HasDerivAt γ (γ' t) t) {U : Set (ℝ × ℝ)} (hU : MeasurableSet U)
    (hne : ∀ p ∈ U, γ p.2 ≠ γ p.1) :
    ∫⁻ v, ((U ∩ (fun p : ℝ × ℝ => ‖γ p.2 - γ p.1‖⁻¹ • (γ p.2 - γ p.1)) ⁻¹'
        {(v : EuclideanSpace ℝ (Fin 3))}).encard : ℝ≥0∞)
        ∂(volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere =
      ∫⁻ p in U, ENNReal.ofReal
        (|(Matrix.of ![⇑(γ' p.1), ⇑(γ' p.2), ⇑(γ p.2 - γ p.1)]).det| / ‖γ p.2 - γ p.1‖ ^ 3) := by
  let w : ℝ × ℝ → EuclideanSpace ℝ (Fin 3) := fun p => γ p.2 - γ p.1
  let w' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] EuclideanSpace ℝ (Fin 3)) := fun p =>
    (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (γ' p.2)).comp (ContinuousLinearMap.snd ℝ ℝ ℝ) -
      (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (γ' p.1)).comp (ContinuousLinearMap.fst ℝ ℝ ℝ)
  have hw : ∀ p, HasFDerivAt w (w' p) p := fun p =>
    ((hγ p.2).hasFDerivAt.comp p hasFDerivAt_snd).sub ((hγ p.1).hasFDerivAt.comp p hasFDerivAt_fst)
  let c : ℝ × ℝ → ℝ := fun p => ‖w p‖⁻¹
  have hc : ∀ p ∈ U, DifferentiableAt ℝ c p := fun p hp => by
    have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
    exact ((hw p).differentiableAt.norm ℝ h0).inv (norm_ne_zero_iff.mpr h0)
  let u' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] EuclideanSpace ℝ (Fin 3)) := fun p =>
    c p • w' p + (fderiv ℝ c p).smulRight (w p)
  have hu : ∀ p ∈ U, HasFDerivWithinAt (fun p => c p • w p) (u' p) U p := fun p hp =>
    ((hc p hp).hasFDerivAt.smul (hw p)).hasFDerivWithinAt
  have hn : ∀ p ∈ U, ‖c p • w p‖ = 1 := fun p hp => by
    have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
    simp only [c]
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr h0)]
  have key := lintegral_toSphere_encard_eq_lintegral_abs_det hU hu hn
  refine key.trans (setLIntegral_congr_fun hU fun p hp => ?_)
  have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
  have hdet : (Matrix.of ![⇑(c p • w p), ⇑(u' p (1, 0)), ⇑(u' p (0, 1))]).det =
      -(c p ^ 3 * (Matrix.of ![⇑(γ' p.1), ⇑(γ' p.2), ⇑(w p)]).det) := by
    rw [Matrix.det_fin_three, Matrix.det_fin_three]
    simp [u', w']
    ring
  congr 1
  rw [hdet, abs_neg, abs_mul, abs_pow, abs_of_pos (inv_pos.mpr (norm_pos_iff.mpr h0)), inv_pow,
    div_eq_inv_mul]

end MathlibExt
