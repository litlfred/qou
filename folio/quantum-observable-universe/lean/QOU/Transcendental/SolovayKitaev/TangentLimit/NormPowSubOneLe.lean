import QOU.Transcendental.SolovayKitaev.TangentSpace
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Rify

/-!
# norm pow sub one le

Powers of a unitary near the identity are linear up to a square.

One step of `TangentLimit.lean`.

Archimedean step: T3 `norm_pow_sub_one_le`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [NormedAlgebra ℝ 𝓡] [StarModule ℝ 𝓡] in
/-- Powers of a unitary near the identity are linear up to a square. -/
theorem norm_pow_sub_one_le (y : unitary 𝓡) (k : ℕ) : ‖(y : 𝓡) ^ k - 1‖ ≤ k * ‖(y : 𝓡) - 1‖ := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : (y : 𝓡) ^ (k + 1) - 1 = (y : 𝓡) ^ k * ((y : 𝓡) - 1) + ((y : 𝓡) ^ k - 1) := by
      rw [pow_succ]; noncomm_ring
    rw [e]
    have h1 : ‖(y : 𝓡) ^ k‖ = 1 := by
      have := CStarRing.norm_coe_unitary (y ^ k); simpa using this
    calc _ ≤ 1 * ‖(y : 𝓡) - 1‖ + k * ‖(y : 𝓡) - 1‖ := by
          refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans_eq (by rw [h1])) ih)
      _ = _ := by push_cast; ring

end QOU.InformationTheory
