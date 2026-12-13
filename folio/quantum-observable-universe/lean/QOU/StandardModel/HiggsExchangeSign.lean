import Mathlib.Tactic

/-!
# Mirror-even parts are polynomials in the loop value; exchange signs under the mirror

Two facts behind the Higgs table (rows 2 and 7 of the audit).

* `power_sum_rec`, `power_sum_poly`: the mirror-even part `s n = q^n + q⁻ⁿ` of a twist
  eigenvalue obeys `s (n+2) = (q + q⁻¹) s (n+1) - s n`, so every `s n` is an integer
  polynomial in the loop value `d = -(q + q⁻¹)` (`power_sum_poly` gives the explicit
  polynomial family). The mirror alone therefore cannot single out one carrier's even part.
* `exchange_even`, `exchange_odd`: if a coupling `g` is mirror-even (`μ g = g`) the
  particle-antiparticle exchange product `g · μ g` equals the particle-particle one `g · g`;
  if it is mirror-odd (`μ g = -g`) the sign flips. Over an ordered field with `g ≠ 0`
  (`exchange_even_pos`) the even exchange has the same sign for every pairing: a scalar
  mediator acts the same way on matter and antimatter, a vector one does not.

Ring-first where possible, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsExchangeSign

section Ring
variable {R : Type*} [CommRing R]

/-- Power sums of a unit and its inverse. -/
def s (q qi : R) (n : ℕ) : R := q ^ n + qi ^ n

/-- The Chebyshev-type recurrence. -/
theorem power_sum_rec {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    s q qi (n + 2) = (q + qi) * s q qi (n + 1) - s q qi n := by
  unfold s
  linear_combination (-(q ^ n) - qi ^ n) * hq

/-- Integer polynomials in `t`, defined by the same recurrence. -/
noncomputable def P : ℕ → Polynomial ℤ
  | 0 => 2
  | 1 => Polynomial.X
  | n + 2 => Polynomial.X * P (n + 1) - P n

/-- Every mirror-even part `q^n + q⁻ⁿ` is the polynomial `P n` evaluated at `q + q⁻¹`,
    hence a polynomial in the loop value `d = -(q + q⁻¹)`. -/
theorem power_sum_poly {q qi : R} (hq : q * qi = 1) :
    ∀ n : ℕ, s q qi n = (P n).eval₂ (Int.castRingHom R) (q + qi)
  | 0 => by simp [s, P]; norm_num
  | 1 => by simp [s, P]
  | n + 2 => by
      rw [power_sum_rec hq, power_sum_poly hq (n + 1), power_sum_poly hq n]
      simp [P]

/-- Mirror-even coupling: particle-antiparticle exchange equals particle-particle. -/
theorem exchange_even (μ : R → R) {g : R} (h : μ g = g) : g * μ g = g * g := by rw [h]

/-- Mirror-odd coupling: the sign flips for the antiparticle. -/
theorem exchange_odd (μ : R → R) {g : R} (h : μ g = -g) : g * μ g = -(g * g) := by
  rw [h, mul_neg]

end Ring

/-- Over an ordered field, a nonzero mirror-even coupling gives a positive product for
    both pairings, and a mirror-odd one gives opposite signs. -/
theorem exchange_even_pos {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (μ : F → F) {g : F} (hg : g ≠ 0) :
    (μ g = g → 0 < g * μ g ∧ 0 < g * g) ∧ (μ g = -g → g * μ g < 0 ∧ 0 < g * g) := by
  have hpos : 0 < g * g := mul_self_pos.mpr hg
  refine ⟨fun h => ⟨by rw [h]; exact hpos, hpos⟩, fun h => ⟨?_, hpos⟩⟩
  rw [h, mul_neg]; linarith

end QOU.StandardModel.HiggsExchangeSign
