import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.ConvergentShift

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `convergent_map`

A step of `Level`.

Archimedean step: T2 convergent_map
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

theorem convergent_map {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F] {X : ℤ → E}
    (h : Convergent X) {T : E → F} (h0 : T 0 = 0) {c : ℝ} (hc : 0 ≤ c) (hT : ∀ x, ‖T x‖ ≤ c * ‖x‖) :
    Convergent fun n => T (X n) := by
  obtain ⟨⟨N, hN⟩, C, r, hr, hC⟩ := h
  exact ⟨⟨N, fun n hn => by simp only [hN n hn, h0]⟩, c * C, r, hr, fun n => (hT _).trans (by
    rw [mul_assoc]; gcongr; exact hC n)⟩

end MathlibExt.BirkhoffGuenther
