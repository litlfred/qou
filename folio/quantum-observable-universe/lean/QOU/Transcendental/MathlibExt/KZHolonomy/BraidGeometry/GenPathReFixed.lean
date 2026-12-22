import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReMem

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `genPath_re_fixed`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma genPath_re_fixed (j : Fin m) (t : ℝ) (k : Fin (m + 1)) (h1 : k ≠ j.castSucc)
    (h2 : k ≠ j.succ) : (genPath j t k).re = (k : ℕ) := by
  simp [genPath, h1, h2]

end KZHolonomy
