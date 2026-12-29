import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReFixed

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `goodDiff_genPath`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

/-- All pairs except the reversed moving pair have good differences along `γ_j`. -/
lemma goodDiff_genPath (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (x y : Fin (m + 1))
    (hxy : x ≠ y) (hrev : ¬ (x = j.succ ∧ y = j.castSucc)) :
    GoodDiff (genPath j t y - genPath j t x) := by
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have hcs : ((j.castSucc : Fin (m+1)) : ℕ) = j := rfl
  have hsu : ((j.succ : Fin (m+1)) : ℕ) = j + 1 := rfl
  by_cases hxm : x = j.castSucc ∨ x = j.succ <;> by_cases hym : y = j.castSucc ∨ y = j.succ
  · -- both moving: necessarily x = castSucc, y = succ
    have hx : x = j.castSucc := by
      rcases hxm with h | h
      · exact h
      · rcases hym with h' | h'
        · exact absurd ⟨h, h'⟩ hrev
        · exact absurd (h.trans h'.symm) hxy
    have hy : y = j.succ := by
      rcases hym with h' | h'
      · exact absurd (hx.trans h'.symm) hxy
      · exact h'
    subst hx hy
    have hdiff : genPath j t j.succ - genPath j t j.castSucc = eArc t := by
      simp only [genPath, if_neg hne.symm, if_true]; ring
    rw [hdiff]
    unfold GoodDiff
    rw [eArc_re, eArc_im]
    have hsin : 0 ≤ Real.sin (Real.pi * t) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith [Real.pi_pos, ht.1])
        (by nlinarith [Real.pi_pos, ht.2])
    by_cases hc : Real.cos (Real.pi * t) = 0
    · right
      have := Real.sin_sq_add_cos_sq (Real.pi * t)
      rw [hc] at this
      rcases eq_or_lt_of_le hsin with h | h
      · rw [← h] at this; norm_num at this
      · exact h
    · left; exact hc
  · -- x moving, y fixed
    left
    push_neg at hym
    rw [sub_re, genPath_re_fixed j t y hym.1 hym.2]
    obtain ⟨hl, hu⟩ := genPath_re_mem j t x hxm
    have hy1 : (y : ℕ) ≠ j := fun h => hym.1 (Fin.ext (h.trans hcs.symm))
    have hy2 : (y : ℕ) ≠ j + 1 := fun h => hym.2 (Fin.ext (h.trans hsu.symm))
    intro h
    have hyr : ((y : ℕ) : ℝ) = (genPath j t x).re := by linarith
    have a1 : (j : ℕ) ≤ (y : ℕ) := by exact_mod_cast (hyr ▸ hl)
    have a2 : (y : ℕ) ≤ (j : ℕ) + 1 := by exact_mod_cast (hyr ▸ hu)
    omega
  · -- x fixed, y moving
    left
    push_neg at hxm
    rw [sub_re, genPath_re_fixed j t x hxm.1 hxm.2]
    obtain ⟨hl, hu⟩ := genPath_re_mem j t y hym
    have hx1 : (x : ℕ) ≠ j := fun h => hxm.1 (Fin.ext (h.trans hcs.symm))
    have hx2 : (x : ℕ) ≠ j + 1 := fun h => hxm.2 (Fin.ext (h.trans hsu.symm))
    intro h
    have hxr : ((x : ℕ) : ℝ) = (genPath j t y).re := by linarith
    have a1 : (j : ℕ) ≤ (x : ℕ) := by exact_mod_cast (hxr ▸ hl)
    have a2 : (x : ℕ) ≤ (j : ℕ) + 1 := by exact_mod_cast (hxr ▸ hu)
    omega
  · -- both fixed
    left
    push_neg at hxm hym
    rw [sub_re, genPath_re_fixed j t x hxm.1 hxm.2, genPath_re_fixed j t y hym.1 hym.2]
    intro h
    exact hxy (Fin.ext (by exact_mod_cast (sub_eq_zero.1 h).symm))

end KZHolonomy
