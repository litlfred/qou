import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay.AnalyticAtGeomKer

/-!
# The series of ray integrals is modular resurgent: `hasSum_geomKer`

A step of `ModularRay`.

Archimedean step: T2 hasSum_geomKer
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem hasSum_geomKer (ℓ : ℕ) {x : ℂ} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => if ℓ ≤ n then (1 : ℂ) * x ^ n else 0) (geomKer ℓ x) := by
  have h1 := (hasSum_geometric_of_norm_lt_one hx).mul_left (x ^ ℓ)
  refine (hasSum_nat_add_iff' (f := fun n : ℕ => if ℓ ≤ n then (1 : ℂ) * x ^ n else 0) ℓ).1 ?_
  rw [Finset.sum_eq_zero fun n hn => if_neg (not_le.2 (Finset.mem_range.1 hn)), sub_zero]
  refine h1.congr_fun fun n => ?_
  rw [if_pos (Nat.le_add_left ℓ n), pow_add]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
