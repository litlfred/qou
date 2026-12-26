import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivBilinearRayLe

/-!
# The growth of the cone operator, step 7 of 8: `norm_iteratedFDeriv_integral_ray_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_iteratedFDeriv_integral_ray_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- The growth of the integral over the rays to `p`, for any bilinear map of norm at most `1`. -/
theorem norm_iteratedFDeriv_integral_ray_le {V Z : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z] {b : V × E → Z} (hb : IsBoundedBilinearMap ℝ b)
    (hb1 : ∀ x y, ‖b (x, y)‖ ≤ ‖x‖ * ‖y‖) (n : ℕ)
    {U : Set E} (hU : IsOpen U) {p : E} (hp : StarConvex ℝ p U) {f : E → V}
    (hf : ContDiffOn ℝ ∞ f U) {S : Set E} (hSU : S ⊆ U) (hpS : StarConvex ℝ p S) {R M : ℝ}
    (hR : 1 ≤ R) (hS : ∀ x ∈ S, ‖x - p‖ ≤ R) {j : ℕ}
    (hM : ∀ i ≤ j, ∀ x ∈ S, ‖iteratedFDeriv ℝ i f x‖ ≤ M) {x : E} (hx : x ∈ S) :
    ‖iteratedFDeriv ℝ j
      (fun y => ∫ t in (0 : ℝ)..1, t ^ n • b (f (ray p (y, t)), y - p)) x‖ ≤
      2 ^ j * j.factorial * M * R := by
  have h1 : ContDiffOn ℝ ∞ (fun z : E × ℝ => f (ray p z)) (ray p ⁻¹' U) :=
    hf.comp (contDiff_const.add (contDiff_snd.smul
      (contDiff_fst.sub contDiff_const))).contDiffOn fun _ h => h
  have h2 : ContDiff ℝ ∞ (fun z : E × ℝ => z.1 - p) := contDiff_fst.sub contDiff_const
  have h3 : ContDiffOn ℝ ∞ (fun z : E × ℝ => z.2 ^ n • b (f (ray p z), z.1 - p)) (ray p ⁻¹' U) :=
    (contDiff_snd.pow n).contDiffOn.smul
      (hb.contDiff.comp_contDiffOn (h1.prodMk h2.contDiffOn))
  exact norm_iteratedFDeriv_integral_le (hU.preimage (continuous_ray p)) hU
    (fun _ hy _ ht => ray_mem hp hy ht) h3 j (hSU hx) fun _ ht =>
      norm_iteratedFDeriv_bilinear_ray_le hb hb1 n hU hf ht (hSU (ray_mem hpS hx ht)) hR (hS x hx)
        fun i hi => hM i hi _ (ray_mem hpS hx ht)

end MathlibExt.Poincare
