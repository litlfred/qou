/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.CocycleExtWordS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `cocycleExt_of_pos`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `cocycleExt_of_pos`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- Every element of `SL(2, ℤ)` with `c > 0` has the extension. -/
theorem cocycleExt_of_pos (hΩ : IsMeroCocycle Ω) (hT : Ω T = 1) (hS : CocycleExt Ω S) {γ : SL(2, ℤ)} (hγ : 0 < γ 1 0) : CocycleExt Ω γ := by
  obtain ⟨i, j, m, hm, rfl⟩ := SL2ZPresentation.exists_word (s := S) (t := T) SL2ZPresentation.S_pow_four SL2ZPresentation.T_S_T_S_T (g := γ)
    (by rw [SpecialLinearGroup.SL2Z_generators]; trivial)
  have hc : ∀ (k : ℕ) (g : SL(2, ℤ)), S ^ (2 * k) * g = g ∨ (S ^ (2 * k) * g) 1 0 = -g 1 0 := fun k g => by
    rcases Nat.even_or_odd' k with ⟨l, rfl | rfl⟩
    · left; rw [← mul_assoc, pow_mul, show 2 * 2 = 4 from rfl, SL2ZPresentation.S_pow_four, one_pow, one_mul]
    · right
      rw [show 2 * (2 * l + 1) = 4 * l + 2 by ring, pow_add, pow_mul, SL2ZPresentation.S_pow_four, one_pow, one_mul, sq]
      rw [show S * S = -1 from Subtype.ext (by decide)]
      simp
  have hcomm : ∀ (k : ℕ) (g : SL(2, ℤ)), g * S ^ (2 * k) = S ^ (2 * k) * g := fun k g => by
    have h2 : S ^ 2 = -1 := by rw [sq]; exact Subtype.ext (by decide)
    rw [pow_mul, h2]; rcases neg_one_pow_eq_or SL(2, ℤ) k with h | h <;> rw [h] <;> simp
  have key : S ^ i * m * S ^ j = S ^ (2 * (i / 2 + j / 2)) * (S ^ (i % 2) * m * S ^ (j % 2)) := by
    conv_lhs => rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, pow_add, pow_add]
    calc _ = S ^ (2 * (i / 2)) * (S ^ (i % 2) * m * S ^ (2 * (j / 2))) * S ^ (j % 2) := by simp only [mul_assoc]
      _ = _ := by rw [hcomm, mul_add, pow_add]; simp only [mul_assoc]
  obtain ⟨h1, h2⟩ := cocycleExt_word_S hΩ hT hS hm ⟨i % 2, Nat.mod_lt _ (by norm_num)⟩ ⟨j % 2, Nat.mod_lt _ (by norm_num)⟩
  rw [key] at hγ ⊢
  rcases hc (i / 2 + j / 2) (S ^ (i % 2) * m * S ^ (j % 2)) with h | h
  · rw [h]; exact h2
  · rw [h] at hγ; exact absurd hγ (by simpa using h1)

end

end MeroRing
