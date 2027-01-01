import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalVelocity

/-!
# Curves of smallest energy satisfy the geodesic equation

Let `g` be a metric of class `C²` on `ℝ³`, and `w` a curve that is of class `C¹` up to finitely many
points. If the energy of `w` is smallest among the curves `w + φ`, where `φ` is of class `C¹` and
vanishes at the ends, then `w` is of class `C²`, without corners, and satisfies the geodesic
equation (`euler_lagrange`).

Archimedean step: T3 euler_lagrange
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)
variable {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ}

/-- **A curve of smallest energy is of class `C²` and satisfies the geodesic equation.** -/
theorem euler_lagrange {a b : ℝ} {S : Set ℝ} {w w' : ℝ → R3} (h : Minimal g a b S w w')
    (hab : a < b) (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) :
    ∃ v acc : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = v t) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt w (v t) (Icc a b) t ∧
        HasDerivWithinAt v (acc t) (Icc a b) t ∧ GeoEq g (w t) (v t) (acc t) := by
  obtain ⟨J, hJ, hJ'⟩ := exists_inverse (hg.of_le (by norm_num)) hp
  obtain ⟨ζ, hae, hd⟩ := h.velocity hab hg hs hJ hJ'
  set v : ℝ → R3 := fun t => J (w t) (ζ t) with hv
  have hvd : ∀ t ∈ Icc a b, DifferentiableWithinAt ℝ v (Icc a b) t := fun t ht =>
    (((hJ (w t)).differentiableAt one_ne_zero).comp_differentiableWithinAt t
      (hd t ht).1.differentiableWithinAt).clm_apply (hd t ht).2.differentiableWithinAt
  refine ⟨v, fun t => derivWithin v (Icc a b) t, hae, fun t ht =>
    ⟨(hd t ht).1, (hvd t ht).hasDerivWithinAt, fun z => ?_⟩⟩
  have hu := uniqueDiffOn_Icc hab t ht
  have k1 : ∀ i, g (w t) (derivWithin v (Icc a b) t) (Pi.single i 1) =
      (1 / 2) * fderiv ℝ g (w t) (Pi.single i 1) (v t) (v t) -
        fderiv ℝ g (w t) (v t) (v t) (Pi.single i 1) := fun i => by
    have d1 : HasDerivWithinAt (fun t => g (w t)) (fderiv ℝ g (w t) (v t)) (Icc a b) t :=
      ((hg.differentiable (by norm_num) (w t)).hasFDerivAt).comp_hasDerivWithinAt t (hd t ht).1
    have d2 := (d1.clm_apply (hvd t ht).hasDerivWithinAt).clm_apply
      (hasDerivWithinAt_const t (Icc a b) (Pi.single i (1 : ℝ) : R3))
    have d3 := hasDerivWithinAt_pi.1 (hd t ht).2 i
    have e : ∀ s, g (w s) (v s) (Pi.single i 1) = ζ s i := fun s =>
      congrFun (hJ' (w s) (ζ s)).2 i
    simp only [e] at d2
    have d4 := hu.eq_deriv _ d2 d3
    simp only [map_zero, add_zero, ContinuousLinearMap.add_apply] at d4
    linarith
  have k2 : g (w t) (derivWithin v (Icc a b) t) = (1 / 2 : ℝ) •
      ((ContinuousLinearMap.apply ℝ ℝ (v t)) ∘L (ContinuousLinearMap.apply ℝ _ (v t)) ∘L
        fderiv ℝ g (w t)) - fderiv ℝ g (w t) (v t) (v t) := covector_ext fun i => by
    rw [k1]; simp
  rw [k2]; simp

end MathlibExt.KhesinClosed
