import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffDeriv

/-!
# The logarithm turns by `iπ` along a half-turn

The values of `log(z_a − z_b)` at the two ends of the half-turn `γ_j` agree after relabelling by
`s_j`, except for the pair `{j, j+1}`, whose logarithm grows by `iπ`.

Archimedean step: T3 `logDiff_basePt_swap` (`log i − log(−i) = iπ`).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy

variable {m : ℕ}

/-- The logarithms at the two ends of the half-turn. -/
theorem logDiff_basePt_swap (j : Fin m) (a b : Fin (m + 1)) :
    logDiff (basePt (adjSwap j)) (adjSwap j a) (adjSwap j b) = logDiff (basePt 1) a b +
      if (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc) then Real.pi * I
      else 0 := by
  have hinv : ∀ c, basePt (adjSwap j) (adjSwap j c) = ((c : ℕ) : ℂ) := fun c => by
    simp [basePt, adjSwap]
  have h1 : ∀ c : Fin (m + 1), basePt 1 c = ((c : ℕ) : ℂ) := fun c => rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have e1 : Complex.log (-I * (((j : ℕ) : ℂ) + 1 - ((j : ℕ) : ℂ))) = -(Real.pi / 2) * I := by
    rw [add_sub_cancel_left, mul_one, log_neg_I]
  have e2 : Complex.log (-I * (((j : ℕ) : ℂ) - (((j : ℕ) : ℂ) + 1))) = Real.pi / 2 * I := by
    rw [show -I * (((j : ℕ) : ℂ) - (((j : ℕ) : ℂ) + 1)) = I by ring, log_I]
  unfold logDiff
  simp only [hinv, h1]
  by_cases hp : (a = j.castSucc ∧ b = j.succ) ∨ (a = j.succ ∧ b = j.castSucc)
  · rw [if_pos hp]
    rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have hlt : j.castSucc < j.succ := Fin.castSucc_lt_succ (i := j)
      have hs : ¬ adjSwap j j.castSucc < adjSwap j j.succ := by
        rw [adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right]; exact hlt.not_gt
      rw [if_neg hs, if_pos hlt, hcj, hsj]
      push_cast
      rw [e1, e2]; ring
    · have hlt : j.castSucc < j.succ := Fin.castSucc_lt_succ (i := j)
      have hs : adjSwap j j.succ < adjSwap j j.castSucc := by
        rw [adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right]; exact hlt
      rw [if_pos hs, if_neg hlt.not_gt, hcj, hsj]
      push_cast
      rw [e1, e2]; ring
  · rw [if_neg hp, add_zero]
    have hiff : adjSwap j a < adjSwap j b ↔ a < b := by
      simp only [Fin.ext_iff, hcj, hsj] at hp
      rw [Fin.lt_def, Fin.lt_def, adjSwap_val, adjSwap_val]
      split_ifs <;> omega
    simp only [hiff]

end KZHolonomy
