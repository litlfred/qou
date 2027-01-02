import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReFixed
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReMem
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.EArcIm

/-!
# Distances along a half-turn

Archimedean step: T3 `genPath_sep`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set

variable {m : ℕ}

/-- Along a half-turn two points are apart by at least `1` in real part, or the right one is
above the left one. -/
theorem genPath_sep (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {a b : Fin (m + 1)} (hab : a < b) :
    1 ≤ |(genPath j t b - genPath j t a).re| ∨ 0 < (genPath j t b - genPath j t a).im := by
  have hv : (a : ℕ) < b := hab
  have hcs : ((j.castSucc : Fin (m+1)) : ℕ) = j := rfl
  have hsu : ((j.succ : Fin (m+1)) : ℕ) = j + 1 := rfl
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  by_cases ha : a = j.castSucc ∨ a = j.succ <;> by_cases hb : b = j.castSucc ∨ b = j.succ
  · have ha' : a = j.castSucc := by
      rcases ha with h | h
      · exact h
      · rcases hb with h' | h' <;> · rw [h, h'] at hv; omega
    have hb' : b = j.succ := by
      rcases hb with h' | h'
      · rw [ha', h'] at hv; omega
      · exact h'
    subst ha' hb'
    have hdiff : genPath j t j.succ - genPath j t j.castSucc = eArc t := by
      simp only [genPath, if_neg hne.symm, if_true]; ring
    rw [hdiff, eArc_re, eArc_im]
    rcases eq_or_lt_of_le ht.1 with rfl | h0
    · left; simp
    rcases eq_or_lt_of_le ht.2 with rfl | h1
    · left; simp
    · right
      exact Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos h0)
        (by nlinarith [Real.pi_pos])
  · left
    push_neg at hb
    have h1 := genPath_re_mem j t a ha
    have h2 := genPath_re_fixed j t b hb.1 hb.2
    have h3 : (j : ℕ) + 2 ≤ b := by
      have hb1 : (b : ℕ) ≠ j + 1 := fun h => hb.2 (Fin.ext h)
      rcases ha with rfl | rfl <;> omega
    have h4 : ((j : ℕ) : ℝ) + 2 ≤ (b : ℕ) := by exact_mod_cast h3
    rw [Complex.sub_re, h2]
    exact le_abs.2 (Or.inl (by linarith [h1.2]))
  · left
    push_neg at ha
    have h1 := genPath_re_mem j t b hb
    have h2 := genPath_re_fixed j t a ha.1 ha.2
    have h3 : (a : ℕ) + 1 ≤ j := by
      have hb1 : (a : ℕ) ≠ j := fun h => ha.1 (Fin.ext h)
      rcases hb with rfl | rfl <;> omega
    have h4 : ((a : ℕ) : ℝ) + 1 ≤ (j : ℕ) := by exact_mod_cast h3
    rw [Complex.sub_re, h2]
    exact le_abs.2 (Or.inl (by linarith [h1.1]))
  · left
    push_neg at ha hb
    rw [Complex.sub_re, genPath_re_fixed j t a ha.1 ha.2, genPath_re_fixed j t b hb.1 hb.2]
    have h4 : ((a : ℕ) : ℝ) + 1 ≤ (b : ℕ) := by exact_mod_cast hv
    exact le_abs.2 (Or.inl (by linarith))

end KZHolonomy.Cabling
