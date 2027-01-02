import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathOne

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `genPath_re_mem`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

/-- Real parts along `γ_j`: the moving points stay in the strip `j ≤ re ≤ j + 1`. -/
lemma genPath_re_mem (j : Fin m) (t : ℝ) (k : Fin (m + 1))
    (hk : k = j.castSucc ∨ k = j.succ) :
    ((j : ℕ) : ℝ) ≤ (genPath j t k).re ∧ (genPath j t k).re ≤ (j : ℕ) + 1 := by
  have h1 := Real.neg_one_le_cos (Real.pi * t)
  have h2 := Real.cos_le_one (Real.pi * t)
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  rcases hk with rfl | rfl
  · simp only [genPath]; simp [eArc_re]; constructor <;> linarith
  · simp only [genPath, if_neg hne.symm]; simp [eArc_re]; constructor <;> linarith

end KZHolonomy
