import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.ConvergentPi

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `convergent_apply`

A step of `Level`.

Archimedean step: T2 convergent_apply
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

theorem convergent_apply {X : ℤ → ι → ι → R} (h : Convergent X) (i j : ι) : Convergent fun n =>
    X n i j := by
  obtain ⟨⟨N, hN⟩, C, r, hr, hC⟩ := h
  exact ⟨⟨N, fun n hn => by simp only [hN n hn]; rfl⟩, C, r, hr, fun n =>
    ((norm_le_pi_norm (X n i) j).trans (norm_le_pi_norm (X n) i)).trans (hC n)⟩

end MathlibExt.BirkhoffGuenther
