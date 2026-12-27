import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent.ConvShiftCoeff

/-!
# The ring of convergent Laurent series and its `q`-shift

Archimedean step: T2 ofConvergent_coeff
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

/-- The monomial `a zⁿ`. -/
noncomputable def monomial (n : ℤ) (a : R) : convLaurent R := ⟨single n a, by
  refine convergent_coeff (C := ‖a‖ * (1 : ℝ)) one_pos fun m => ?_
  rw [one_zpow, mul_one, mul_one, coeff_single]; split_ifs <;> simp⟩

/-- A convergent sequence of coefficients as a Laurent series. -/
def ofConvergent (X : ℤ → R) (h : Convergent X) : convLaurent R :=
  ⟨⟨X, (BddBelow.isWF (by
    obtain ⟨⟨N, hN⟩, -⟩ := h
    exact ⟨N, fun n hn => by by_contra c; exact hn (hN n (not_le.1 c))⟩)).isPWO⟩, h⟩

theorem ofConvergent_coeff (X : ℤ → R) (h : Convergent X) (n : ℤ) :
    (ofConvergent X h : HahnSeries ℤ R).coeff n = X n := rfl

end MathlibExt.BirkhoffGuenther
