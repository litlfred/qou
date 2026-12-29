import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.ConvergentApply

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `convergent_shift`

A step of `Level`.

Archimedean step: T2 convergent_shift
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

theorem convergent_shift {E : Type*} [NormedAddCommGroup E] {X : ℤ → E} (h : Convergent X) (m : ℤ) :
    Convergent fun n => X (n + m) := by
  obtain ⟨⟨N, hN⟩, C, r, hr, hC⟩ := h
  exact ⟨⟨N - m, fun n hn => hN _ (by omega)⟩, C * r ^ m, r, hr, fun n => (hC _).trans (le_of_eq (by
    rw [zpow_add₀ hr.ne']; ring))⟩

end MathlibExt.BirkhoffGuenther
