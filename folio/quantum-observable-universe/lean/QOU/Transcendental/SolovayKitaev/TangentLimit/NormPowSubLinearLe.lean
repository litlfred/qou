import QOU.Transcendental.SolovayKitaev.TangentLimit.NormPowSubOneLe

/-!
# norm pow sub linear le

One step of `TangentLimit.lean`.

Archimedean step: T3 `norm_pow_sub_linear_le`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
theorem norm_pow_sub_linear_le (y : unitary 𝓡) (k : ℕ) :
    ‖(y : 𝓡) ^ k - 1 - (k : ℝ) • ((y : 𝓡) - 1)‖ ≤ (k * ‖(y : 𝓡) - 1‖) ^ 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : (y : 𝓡) ^ (k + 1) - 1 - ((k + 1 : ℕ) : ℝ) • ((y : 𝓡) - 1) =
        ((y : 𝓡) ^ k - 1) * ((y : 𝓡) - 1) + ((y : 𝓡) ^ k - 1 - (k : ℝ) • ((y : 𝓡) - 1)) := by
      rw [pow_succ]; push_cast; rw [add_smul, one_smul]; noncomm_ring
    rw [e]
    calc _ ≤ (k * ‖(y : 𝓡) - 1‖) * ‖(y : 𝓡) - 1‖ + (k * ‖(y : 𝓡) - 1‖) ^ 2 := by
          refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_) ih)
          gcongr; exact norm_pow_sub_one_le y k
      _ ≤ _ := by push_cast; nlinarith [norm_nonneg ((y : 𝓡) - 1), sq_nonneg ‖(y : 𝓡) - 1‖,
          mul_nonneg (Nat.cast_nonneg (α := ℝ) k) (sq_nonneg ‖(y : 𝓡) - 1‖)]

end QOU.InformationTheory
