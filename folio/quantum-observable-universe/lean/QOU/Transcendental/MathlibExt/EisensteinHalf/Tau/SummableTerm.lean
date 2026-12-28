import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.NormTermLe

/-!
# A double series over a quadrant: `summable_term`

A step of `Tau`.

Archimedean step: T2 summable_term
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem summable_term {c : ℂ} (h : c ∈ cutImag) :
    Summable fun q : ℕ × ℕ => tau (c * (q.1 + 1) + I * q.2) := by
  obtain ⟨d, hd, hd1, h1⟩ := exists_lower h
  exact .of_norm_bounded (summable_majorant.mul_left _)
    (norm_term_le hd (h1 c (by simpa using hd.le)))

end MathlibExt.EisensteinHalf
