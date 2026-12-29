import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathZero

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `genPath_one`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma genPath_one (j : Fin m) : genPath j 1 = basePt (Equiv.swap j.castSucc j.succ) := by
  ext1 k
  simp only [genPath, basePt, eArc_one]
  have hne : j.castSucc ≠ j.succ := Fin.castSucc_lt_succ (i := j) |>.ne
  split_ifs with h1 h2
  · subst h1; simp; ring
  · subst h2; simp [Equiv.swap_apply_right]; ring
  · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

end KZHolonomy
