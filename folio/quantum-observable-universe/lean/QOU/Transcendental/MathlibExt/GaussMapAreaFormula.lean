/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.SphereAreaFormula
import Mathlib.Analysis.InnerProductSpace.Calculus


/-!
# The Gauss map of a pair of curves: average crossing count as an integral

For curves `α, β : ℝ → ℝ³` and a measurable set `U` of pairs `(s, t)` with `α s ≠ β t`, such that
`α` is differentiable at `s` and `β` at `t` for every `(s, t) ∈ U`, the Gauss map `u (s, t) = (β t - α s) / ‖β t - α s‖` satisfies

`∫⁻ v ∂σ, #(U ∩ u⁻¹ {v}) = ∫⁻ (s, t) in U, |det (α' s, β' t, β t - α s)| / ‖β t - α s‖³`

(`lintegral_toSphere_encard_gauss_eq`), with `σ` the surface measure on the unit sphere `S²`
(total mass `4π`). A pair `(s, t)` with `u (s, t) = v` is a chord from `α` to `β` in direction `v`,
that is, a crossing of the projections of the two curves along `v`; so the left side integrates
over all directions the number of crossings that the pairs in `U` produce. With `α = β = γ` this is
the Gauss integral of one closed curve; with two edges of a polygon it is the solid angle of the
directions in which their projections cross. The theorem also bounds the surface measure of the
set of directions that the Gauss map reaches on `U` by the same integral.

The proof applies the area formula for maps into the sphere
(`lintegral_toSphere_encard_eq_lintegral_abs_det`) to `u = ‖w‖⁻¹ • w` with `w = β t - α s`. The
derivative of `u` is `‖w‖⁻¹ • w' + (d‖w‖⁻¹) ⊗ w`; in the triple product with `u`, which is a multiple
of `w`, the second term drops out, leaving `‖w‖⁻³ det (w, -α' s, β' t)`.

Archimedean step: T3 lintegral_toSphere_encard_gauss_eq

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set
open scoped ENNReal

/-- **The Gauss map of a pair of curves: the sphere integral of the crossing count.** -/
theorem lintegral_toSphere_encard_gauss_eq {α α' β β' : ℝ → EuclideanSpace ℝ (Fin 3)}
    {U : Set (ℝ × ℝ)} (hU : MeasurableSet U) (hα : ∀ p ∈ U, HasDerivAt α (α' p.1) p.1)
    (hβ : ∀ p ∈ U, HasDerivAt β (β' p.2) p.2) (hne : ∀ p ∈ U, β p.2 ≠ α p.1) :
    ∫⁻ v, ((U ∩ (fun p : ℝ × ℝ => ‖β p.2 - α p.1‖⁻¹ • (β p.2 - α p.1)) ⁻¹'
        {(v : EuclideanSpace ℝ (Fin 3))}).encard : ℝ≥0∞)
        ∂(volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere =
      ∫⁻ p in U, ENNReal.ofReal
        (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![α' p.1, β' p.2, β p.2 - α p.1]| / ‖β p.2 - α p.1‖ ^ 3) ∧
    (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
        {v | (v : EuclideanSpace ℝ (Fin 3)) ∈
          (fun p : ℝ × ℝ => ‖β p.2 - α p.1‖⁻¹ • (β p.2 - α p.1)) '' U} ≤
      ∫⁻ p in U, ENNReal.ofReal
        (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![α' p.1, β' p.2, β p.2 - α p.1]| / ‖β p.2 - α p.1‖ ^ 3) := by
  let w : ℝ × ℝ → EuclideanSpace ℝ (Fin 3) := fun p => β p.2 - α p.1
  let w' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] EuclideanSpace ℝ (Fin 3)) := fun p =>
    (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (β' p.2)).comp (ContinuousLinearMap.snd ℝ ℝ ℝ) -
      (ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (α' p.1)).comp (ContinuousLinearMap.fst ℝ ℝ ℝ)
  have hw : ∀ p ∈ U, HasFDerivAt w (w' p) p := fun p hp =>
    ((hβ p hp).hasFDerivAt.comp p hasFDerivAt_snd).sub ((hα p hp).hasFDerivAt.comp p hasFDerivAt_fst)
  let c : ℝ × ℝ → ℝ := fun p => ‖w p‖⁻¹
  have hc : ∀ p ∈ U, DifferentiableAt ℝ c p := fun p hp => by
    have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
    exact ((hw p hp).differentiableAt.norm ℝ h0).inv (norm_ne_zero_iff.mpr h0)
  let u' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] EuclideanSpace ℝ (Fin 3)) := fun p =>
    c p • w' p + (fderiv ℝ c p).smulRight (w p)
  have hu : ∀ p ∈ U, HasFDerivWithinAt (fun p => c p • w p) (u' p) U p := fun p hp =>
    ((hc p hp).hasFDerivAt.smul (hw p hp)).hasFDerivWithinAt
  have hn : ∀ p ∈ U, ‖c p • w p‖ = 1 := fun p hp => by
    have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
    simp only [c]
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr h0)]
  have key := lintegral_toSphere_encard_eq_lintegral_abs_det hU hu hn
  have hpt : ∀ p ∈ U, ENNReal.ofReal |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![c p • w p, u' p (1, 0), u' p (0, 1)]| =
      ENNReal.ofReal (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![α' p.1, β' p.2, β p.2 - α p.1]| / ‖β p.2 - α p.1‖ ^ 3) := by
    intro p hp
    have h0 : w p ≠ 0 := sub_ne_zero.mpr (hne p hp)
    have hA : u' p (1, 0) = c p • ((-1 : ℝ) • α' p.1) + (fderiv ℝ c p (1, 0)) • w p := by
      simp [u', w']
    have hB : u' p (0, 1) = c p • β' p.2 + (fderiv ℝ c p (0, 1)) • w p := by
      simp [u', w']
    have hdet : (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![c p • w p, u' p (1, 0), u' p (0, 1)] =
        -(c p ^ 3 * (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![α' p.1, β' p.2, w p]) := by
      rw [hA, hB, QOU.MathlibExt.alternatingThree_smul_add_smul]
      have h1 := QOU.MathlibExt.alternatingThree_smul (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det 1 (-1) 1 (w p) (α' p.1) (β' p.2)
      simp only [one_smul] at h1
      rw [h1, QOU.MathlibExt.alternatingThree_rotate]
      ring
    congr 1
    rw [hdet, abs_neg, abs_mul, abs_pow, abs_of_pos (inv_pos.mpr (norm_pos_iff.mpr h0)), inv_pow,
      div_eq_inv_mul]
  have hJ : ∫⁻ p in U, ENNReal.ofReal |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![c p • w p, u' p (1, 0), u' p (0, 1)]| =
      ∫⁻ p in U, ENNReal.ofReal (|(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![α' p.1, β' p.2, β p.2 - α p.1]| / ‖β p.2 - α p.1‖ ^ 3) :=
    setLIntegral_congr_fun hU hpt
  exact ⟨key.1.trans hJ, key.2.trans hJ.le⟩

end MathlibExt
