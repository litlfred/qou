import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.Mover
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry
import MathlibExt.KZHolonomy.Clustering

/-!
# When the points of a mover lie in the region of the flat section

Archimedean step: T3 `Mover.path_mem_region`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}

/-- A mover is in the region of the flat section at time `t` and cluster size `e` when its coordinates
satisfy `SlitRegion`. -/
theorem Mover.path_mem_region (μ : Mover b ζ) {e t : ℝ}
    (h : SlitRegion (fun x => (μ.z t (b x)).re + e * (μ.w t x).re)
      fun x => (μ.z t (b x)).im + e * (μ.w t x).im) : μ.path e t ∈ kzRegion N := by
  intro x y hxy
  have hr : ∀ x, (μ.path e t x).re = (μ.z t (b x)).re + e * (μ.w t x).re ∧
      (μ.path e t x).im = (μ.z t (b x)).im + e * (μ.w t x).im := fun x => by
    constructor <;> simp [Mover.path]
  unfold GoodDiff
  rw [Complex.sub_re, Complex.sub_im, (hr x).1, (hr y).1, (hr x).2, (hr y).2]
  exact h x y hxy

end KZHolonomy.Cabling
