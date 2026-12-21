import QOU.Transcendental.BraidKnotOctonion.CechSphereGood.AbsCoordLeOne
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 2 of 8: `norm_sub_le_of_rescale`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_sub_le_of_rescale
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

/-- Two unit vectors that are positive multiples `x = s • a`, `y = s' • b`. -/
theorem norm_sub_le_of_rescale {x y a b : E3} {s s' : ℝ} (hs : 0 < s) (hs' : 0 < s')
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (ha : x = s • a) (hb : y = s' • b) :
    ‖x - y‖ ≤ 2 * s * ‖a - b‖ := by
  have hna : ‖a‖ = 1 / s := by
    rw [ha, norm_smul, Real.norm_eq_abs, abs_of_pos hs] at hx
    field_simp; linarith
  have hnb : ‖b‖ = 1 / s' := by
    rw [hb, norm_smul, Real.norm_eq_abs, abs_of_pos hs'] at hy
    field_simp; linarith
  have e : x - y = s • (a - b) + (s - s') • b := by
    rw [ha, hb, smul_sub, sub_smul]; abel
  have h2 : ‖(s - s') • b‖ ≤ s * ‖a - b‖ := by
    rw [norm_smul, Real.norm_eq_abs, hnb]
    have hk : |s - s'| * (1 / s') = s * |1 / s' - 1 / s| := by
      rw [show 1 / s' - 1 / s = (s - s') / (s * s') by field_simp]
      rw [abs_div, abs_mul, abs_of_pos hs, abs_of_pos hs']
      field_simp
    rw [hk]
    have := abs_norm_sub_norm_le b a
    rw [hna, hnb, ← norm_neg (b - a), neg_sub] at this
    exact mul_le_mul_of_nonneg_left this hs.le
  calc ‖x - y‖ = ‖s • (a - b) + (s - s') • b‖ := by rw [e]
    _ ≤ ‖s • (a - b)‖ + ‖(s - s') • b‖ := norm_add_le _ _
    _ ≤ s * ‖a - b‖ + s * ‖a - b‖ := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs]; linarith
    _ = 2 * s * ‖a - b‖ := by ring
end CentralExtension.Cech
