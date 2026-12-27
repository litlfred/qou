import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue

/-!
# The branches of the logarithms of a surgery

Archimedean step: T1 LabelData.exists_branch
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv ExtendedBloch MathlibExt.PermFourWeight
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- Two logarithms of numbers that agree up to a sign. -/
theorem exists_int_of_exp {c c₀ : ℂ} {s : ℤ} (hc : exp (c - s * (Real.pi * I)) = exp c₀) :
    ∃ k : ℤ, c = c₀ + k * (Real.pi * I) ∧ (k : ZMod 2) = s := by
  obtain ⟨j, hj⟩ := exp_eq_exp_iff_exists_int.1 hc
  refine ⟨s + 2 * j, ?_, ?_⟩
  · push_cast; linear_combination hj
  · push_cast; rw [show (2 : ZMod 2) = 0 from rfl, zero_mul, add_zero]

/-- **The branches.** The logarithms from the labels differ from the log-parameters by multiples of `π i`, whose parity is given by the signs. -/
theorem LabelData.exists_branch (E : LabelData h Γ z) (hz : ∀ i, 0 < (z i).im) : ∃ N : Fin n × Fin 3 → ℤ,
    (∀ x, E.L.edgeLog x = logParam z x + N x * (Real.pi * I)) ∧ (∀ i, ∑ c, N (i, c) = -1) ∧
      ∀ i, (N (i, 0) : ZMod 2) = numA (E.L.sign i) ∧ (N (i, 1) : ZMod 2) = numB (E.L.sign i) := by
  have key : ∀ i, ∃ N₀ N₁ : ℤ, E.L.edgeLog (i, 0) = Complex.log (z i) + N₀ * (Real.pi * I) ∧
      E.L.edgeLog (i, 1) = -Complex.log (1 - z i) + N₁ * (Real.pi * I) ∧ (N₀ : ZMod 2) = numA (E.L.sign i) ∧ (N₁ : ZMod 2) = numB (E.L.sign i) := fun i => by
    have hz0 : z i ≠ 0 := fun h => (hz i).ne' (by rw [h]; rfl)
    have hz1 : 1 - z i ≠ 0 := fun h => (hz i).ne' (by rw [← sub_eq_zero.1 h]; rfl)
    have hL : ∀ a b : Fin 4, a ≠ b → IsLogPair (labelP (E.L.x i)) (E.L.c i) (.v a) (.v b) := fun a b hab => E.L.log i _ _ hab
    have hp := fun a b hab => (hL a b hab).1
    have e2 := fun a b hab => (hL a b hab).exp_sub
    have hs := E.shape i 1 Perm.sign_one
    have hk : logParam z (edgeKey (edgeFlag (i, (1 : Perm (Fin 4))))) = Complex.log (z i) := rfl
    rw [hk, exp_log hz0] at hs
    simp only [Perm.coe_one, id_eq] at hs
    have pl := labelP_plucker (E.L.x i) (.v 0) (.v 1) (.v 2) (.v 3)
    unfold Plucker at pl
    obtain ⟨N₀, a1, a2⟩ := exists_int_of_exp (c := E.L.edgeLog (i, 0)) (c₀ := Complex.log (z i))
      (s := logSign (labelP (E.L.x i)) (E.L.c i) (.v 1) (.v 3) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 2) -
        logSign (labelP (E.L.x i)) (E.L.c i) (.v 1) (.v 2) - logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 3)) (by
      rw [exp_log hz0]
      have e : E.L.edgeLog (i, 0) = E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3) := rfl
      rw [e]
      have : ∀ a b c d A B C D w : ℂ, a + b - c - d - (A + B - C - D) * w = (a - A * w) + (b - B * w) - (c - C * w) - (d - D * w) := by intros; ring
      push_cast
      rw [this, exp_sub, exp_sub, exp_add, e2 1 3 (by decide), e2 0 2 (by decide), e2 1 2 (by decide), e2 0 3 (by decide), ← hs, div_div,
        mul_div_cancel_right₀ _ (mul_ne_zero (hp 1 2 (by decide)) (hp 0 3 (by decide)))])
    obtain ⟨N₁, b1, b2⟩ := exists_int_of_exp (c := E.L.edgeLog (i, 1)) (c₀ := -Complex.log (1 - z i))
      (s := logSign (labelP (E.L.x i)) (E.L.c i) (.v 1) (.v 2) + logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 3) -
        logSign (labelP (E.L.x i)) (E.L.c i) (.v 2) (.v 3) - logSign (labelP (E.L.x i)) (E.L.c i) (.v 0) (.v 1) + 1) (by
      rw [exp_neg, exp_log hz1]
      have e : E.L.edgeLog (i, 1) = E.L.c i (.v 1) (.v 2) + E.L.c i (.v 0) (.v 3) - E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 1) := rfl
      rw [e]
      have : ∀ a b c d A B C D w : ℂ, a + b - c - d - (A + B - C - D + 1) * w = (a - A * w) + (b - B * w) - (c - C * w) - (d - D * w) - w := by
        intros; ring
      push_cast
      rw [this, exp_sub, exp_sub, exp_sub, exp_add, e2 1 2 (by decide), e2 0 3 (by decide), e2 2 3 (by decide), e2 0 1 (by decide), exp_pi_mul_I,
        div_div, div_div, div_eq_iff (by
          exact mul_ne_zero (hp 2 3 (by decide)) (mul_ne_zero (hp 0 1 (by decide)) (neg_ne_zero.2 one_ne_zero))), eq_inv_mul_iff_mul_eq₀ hz1]
      linear_combination -hs + pl)
    refine ⟨N₀, N₁, a1, b1, ?_, ?_⟩
    · rw [a2]
      push_cast
      simp only [E.L.sign_eq, numA, CharTwo.sub_eq_add]
    · rw [b2]
      push_cast
      simp only [E.L.sign_eq, numB, CharTwo.sub_eq_add]
  choose N₀ N₁ a1 b1 a2 b2 using key
  refine ⟨fun x => ![N₀ x.1, N₁ x.1, -1 - N₀ x.1 - N₁ x.1] x.2, fun x => ?_, fun i => ?_, fun i => ⟨a2 i, b2 i⟩⟩
  · obtain ⟨i, c⟩ := x
    fin_cases c
    · exact a1 i
    · exact b1 i
    · show E.L.c i (.v 2) (.v 3) + E.L.c i (.v 0) (.v 1) - E.L.c i (.v 1) (.v 3) - E.L.c i (.v 0) (.v 2) =
        (Complex.log (1 - z i) - Complex.log (z i) + Real.pi * I) + ((-1 - N₀ i - N₁ i : ℤ) : ℂ) * (Real.pi * I)
      have h0 : E.L.c i (.v 1) (.v 3) + E.L.c i (.v 0) (.v 2) - E.L.c i (.v 1) (.v 2) - E.L.c i (.v 0) (.v 3) = _ := a1 i
      have h1 : E.L.c i (.v 1) (.v 2) + E.L.c i (.v 0) (.v 3) - E.L.c i (.v 2) (.v 3) - E.L.c i (.v 0) (.v 1) = _ := b1 i
      push_cast
      linear_combination -h0 - h1
  · rw [Fin.sum_univ_three]
    show N₀ i + N₁ i + (-1 - N₀ i - N₁ i) = -1
    ring

end QOU.HyperbolicVolume.Neumann
