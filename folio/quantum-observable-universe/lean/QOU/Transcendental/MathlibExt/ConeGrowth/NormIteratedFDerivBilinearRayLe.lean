import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivWithinCompRayLe

/-!
# The growth of the cone operator, step 6 of 8: `norm_iteratedFDeriv_bilinear_ray_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDeriv_bilinear_ray_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- The bound for the integrand of the cone operator, for any bilinear map of norm at most `1`. -/
theorem norm_iteratedFDeriv_bilinear_ray_le {V Z : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] {b : V × E → Z} (hb : IsBoundedBilinearMap ℝ b)
    (hb1 : ∀ x y, ‖b (x, y)‖ ≤ ‖x‖ * ‖y‖) (n : ℕ)
    {U : Set E} (hU : IsOpen U) {p : E} {f : E → V} (hf : ContDiffOn ℝ ∞ f U) {x : E} {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) (hxt : ray p (x, t) ∈ U) {R M : ℝ} (hR : 1 ≤ R) (hx : ‖x - p‖ ≤ R)
    {j : ℕ} (hM : ∀ i ≤ j, ‖iteratedFDeriv ℝ i f (ray p (x, t))‖ ≤ M) :
    ‖iteratedFDeriv ℝ j (fun y => t ^ n • b (f (ray p (y, t)), y - p)) x‖ ≤
      2 ^ j * j.factorial * M * R := by
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 j.zero_le)
  have hr : ContDiff ℝ ∞ (fun y : E => ray p (y, t)) :=
    contDiff_const.add (contDiff_const.smul (contDiff_id.sub contDiff_const))
  have hSo : IsOpen ((fun y : E => ray p (y, t)) ⁻¹' U) := hU.preimage hr.continuous
  have hc : ContDiffOn ℝ ∞ (fun y => f (ray p (y, t))) ((fun y : E => ray p (y, t)) ⁻¹' U) :=
    hf.comp hr.contDiffOn fun _ h => h
  have hs : ContDiff ℝ ∞ (fun y : E => y - p) := contDiff_id.sub contDiff_const
  have h2 := norm_iteratedFDerivWithin_bilinear_le hb hb1 hSo hc hs.contDiffOn hxt (j := j)
    (A := j.factorial * M) (B := R) (by positivity)
    (fun i hi => norm_iteratedFDerivWithin_comp_ray_le hU hf ht hxt hM hi) fun i _ => by
      rw [iteratedFDerivWithin_of_isOpen _ hSo hxt]
      exact norm_iteratedFDeriv_sub_const_le p x hR hx _
  have h3 : ContDiffAt ℝ j (fun y => b (f (ray p (y, t)), y - p)) x :=
    ((hb.contDiff.comp_contDiffOn (hc.prodMk hs.contDiffOn)).contDiffAt (hSo.mem_nhds hxt)).of_le
      (by exact_mod_cast le_top)
  rw [iteratedFDeriv_const_smul_apply' h3]
  refine (norm_smul_le (t ^ n) (iteratedFDeriv ℝ j
    (fun y => b (f (ray p (y, t)), y - p)) x)).trans ?_
  rw [Real.norm_of_nonneg (pow_nonneg ht.1 n)]
  refine (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ ht.1 ht.2)).trans ?_
  rw [← iteratedFDerivWithin_of_isOpen j hSo hxt]
  exact h2.trans_eq (by ring)

end MathlibExt.Poincare
