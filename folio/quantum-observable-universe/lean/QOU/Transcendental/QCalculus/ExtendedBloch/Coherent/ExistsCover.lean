import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogQuad
import QOU.Transcendental.QCalculus.ExtendedBloch.IsPreconnectedFtplus

/-!
# The point of the cover given by four labels: `exists_cover_quadLift`

Archimedean step: T2 ExtendedBloch.exists_cover_quadLift
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

variable {A : Type*}

/-- **Four labels with chosen logarithms give a symbol** `[z; p, q]`: a point of the cover `Ĉ` with the logarithmic coordinates `quadLift`. -/
theorem exists_cover_quadLift {p c : A → A → ℂ} {i j k l : A} (h01 : IsLogPair p c i j) (h02 : IsLogPair p c i k) (h03 : IsLogPair p c i l)
    (h12 : IsLogPair p c j k) (h13 : IsLogPair p c j l) (h23 : IsLogPair p c k l) (hP : Plucker p i j k l) :
    ∃ s : Cover, s.dev = quadLift p c i j k l := by
  have n01 := h01.1
  have n02 := h02.1
  have n03 := h03.1
  have n12 := h12.1
  have n13 := h13.1
  have n23 := h23.1
  have hz1 : 1 - p i l * p j k / (p i k * p j l) = p i j * p k l / (p i k * p j l) := by
    unfold Plucker at hP
    field_simp
    linear_combination -hP
  obtain ⟨h0, h1, ⟨a, ha⟩, b, hb⟩ : IsLift (quadLift p c i j k l) := by
    refine isLift_of_exp (div_ne_zero (mul_ne_zero n03 n12) (mul_ne_zero n02 n13))
      (by rw [hz1]; exact div_ne_zero (mul_ne_zero n01 n23) (mul_ne_zero n02 n13)) ?_ ?_
    · rw [show 2 * (c i l + c j k - c i k - c j l) = (2 * c i l + 2 * c j k) - (2 * c i k + 2 * c j l) by ring, Complex.exp_sub, Complex.exp_add, Complex.exp_add,
        h03.2, h12.2, h02.2, h13.2]
      ring
    · rw [hz1, show 2 * -(-(c i j + c k l - c i k - c j l)) = (2 * c i j + 2 * c k l) - (2 * c i k + 2 * c j l) by ring, Complex.exp_sub, Complex.exp_add,
        Complex.exp_add, h01.2, h23.2, h02.2, h13.2]
      ring
  exact ⟨Cover.mk (principal _ h0 h1) a b, Prod.ext rfl (Prod.ext ha.symm hb.symm)⟩

end ExtendedBloch
