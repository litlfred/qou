import Mathlib.Tactic

/-!
# The bar-odd channel is the ι-odd antisymmetric off-diagonal contraction

**Bar-grade selection rule for the `5₂` state-integral chirality split** over any commutative
ring `F` with unit cusp modulus `β : Fˣ`.
-/

namespace QOU.QBeta.BarOddAntisymOffDiagonal

variable {F : Type*} [CommRing F]

/-- The `β`-graded antisymmetric off-diagonal contraction `ω(β, p, q) = β p - β⁻¹ q`. -/
def omega (β : Fˣ) (p q : F) : F := (β : F) * p - ((β⁻¹ : Fˣ) : F) * q

/-- The `ι`-even companion `s(β, p, q) = β p + β⁻¹ q`. -/
def sEven (β : Fˣ) (p q : F) : F := (β : F) * p + ((β⁻¹ : Fˣ) : F) * q

/-- **`ω` is `ι`-odd:** `ω(β⁻¹, q, p) = -ω(β, p, q)`. -/
theorem omega_iota_odd (β : Fˣ) (p q : F) :
    omega β⁻¹ q p = -omega β p q := by
  unfold omega
  rw [inv_inv]
  ring

/-- **The companion `s` is `ι`-even:** `s(β⁻¹, q, p) = s(β, p, q)`. -/
theorem sEven_iota_invariant (β : Fˣ) (p q : F) :
    sEven β⁻¹ q p = sEven β p q := by
  unfold sEven
  rw [inv_inv]
  ring

/-- **Direct vanishing on the `ι`-fixed locus (`β² = 1`, `p = q`).** -/
theorem omega_of_iotaFixed (β : Fˣ) (p q : F) (hsq : β * β = 1)
    (hpq : p = q) : omega β p q = 0 := by
  have hinv : β⁻¹ = β := inv_eq_of_mul_eq_one_right hsq
  unfold omega
  rw [hinv, hpq]
  ring

/-- **Parity route to vanishing on the `ι`-fixed locus (`2` non-zero-divisor).** -/
theorem omega_zero_on_iotaFixed [IsDomain F] (β : Fˣ) (p q : F)
    (hself : β⁻¹ = β) (hpq : q = p) (h2 : (2 : F) ≠ 0) :
    omega β p q = 0 := by
  have hfix : omega β⁻¹ q p = omega β p q := by rw [hself, hpq]
  have hodd : omega β⁻¹ q p = -omega β p q := omega_iota_odd β p q
  rw [hfix] at hodd
  have h2w : (2 : F) * omega β p q = 0 := by linear_combination hodd
  exact (mul_eq_zero.mp h2w).resolve_left h2

/-- **A nonzero bar-odd datum forces a chiral (non-`ι`-fixed) triple.** -/
theorem omega_ne_zero_imp_chiral (β : Fˣ) (p q : F)
    (hne : omega β p q ≠ 0) : ¬ (β * β = 1 ∧ p = q) := by
  rintro ⟨hsq, hpq⟩
  exact hne (omega_of_iotaFixed β p q hsq hpq)

end QOU.QBeta.BarOddAntisymOffDiagonal
