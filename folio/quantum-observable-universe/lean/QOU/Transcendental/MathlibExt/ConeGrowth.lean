import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivIntegralRayLe

/-!
# The growth of the cone operator

Let `S` be a subset of an open set `U` in a normed space, star-shaped about `p`, with all points of
`S` at distance at most `R` from `p`, where `R ≥ 1`.  If the iterated derivatives of order at most
`j` of a form `η` are bounded by `M` on `S`, then those of its cone with vertex `p` are bounded by
`2ʲ j! M R` on `S`.  So each cone operator costs one factor `R`, whatever the number of
derivatives.

* `Poincare.norm_iteratedFDeriv_cone_le`: the bound.

Archimedean step: T3 `Poincare.norm_iteratedFDeriv_cone_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- **The growth of the cone operator.** -/
theorem norm_iteratedFDeriv_cone_le {U : Set E} (hU : IsOpen U) {p : E} (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F} (hη : ContDiffOn ℝ ∞ η U) {S : Set E} (hSU : S ⊆ U)
    (hpS : StarConvex ℝ p S) {R M : ℝ} (hR : 1 ≤ R) (hS : ∀ x ∈ S, ‖x - p‖ ≤ R) {j : ℕ}
    (hM : ∀ i ≤ j, ∀ x ∈ S, ‖iteratedFDeriv ℝ i η x‖ ≤ M) {x : E} (hx : x ∈ S) :
    ‖iteratedFDeriv ℝ j (cone p η) x‖ ≤ 2 ^ j * j.factorial * M * R := by
  have h := norm_iteratedFDeriv_integral_ray_le (V := E [⋀^Fin (n + 1)]→L[ℝ] F)
    (Z := E [⋀^Fin n]→L[ℝ] F) (b := fun q => q.1.curryLeft q.2) isBoundedBilinearMap_curryLeft
    (fun f e => norm_curryLeft_apply_le f e) n hU hp hη hSU hpS hR hS hM hx
  exact h

end MathlibExt.Poincare
