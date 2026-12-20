/-
# A character with mixed σ-spectrum is not letter-multiplicative — so a
# two-row block's log-weight is not a bond functional by any general argument

Companion to `QOU/Mass/OneRowBlockLetterProduct.lean` (bean `qou-vn6h`,
`computations/brng_two_row_dominant_block_a6_probe.py`). Proved over a generic
commutative ring `[CommRing R]` (with `[IsDomain R]` where quadratic-factor
splitting / cancellation is used) and unit parameter `q : Rˣ` (§7c).

-- Ref: [leitner2026] §"Frobenius pairing", per-block characters of `H_n(q)`
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic

namespace QOU.Mass.MixedSpectrumCharacterNotLetterMultiplicative

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- The Hecke relation for a generator `σ` with unit parameter `q : Rˣ`:
`σ² = (q − q⁻¹) σ + 1` (§7a). -/
def HeckeRel (σ : H) (q : Rˣ) : Prop := σ * σ = ((q : R) - (↑q⁻¹ : R)) • σ + 1

/-- `χ` is right-multiplicative for the letter `σ` with scalar `q'`:
`χ(x σ) = q' χ(x)` for every `x`. -/
def RightLetterMultiplicative (χ : H →ₗ[R] R) (σ : H) (q' : R) : Prop :=
  ∀ x : H, χ (x * σ) = q' * χ x

/-- Right-multiplicativity forces the scalar onto the Hecke quadratic:
`(q'² − (q − q⁻¹) q' − 1) · χ(1) = 0`. -/
theorem quadratic_of_rightLetterMultiplicative (χ : H →ₗ[R] R) (σ : H) (q : Rˣ) (q' : R)
    (hrel : HeckeRel σ q) (hmul : RightLetterMultiplicative χ σ q') :
    (q' * q' - ((q : R) - (↑q⁻¹ : R)) * q' - 1) * χ 1 = 0 := by
  have hσ : χ σ = q' * χ 1 := by simpa using hmul 1
  have h1 : χ (σ * σ) = q' * (q' * χ 1) := by rw [hmul σ, hσ]
  have h2 : χ (σ * σ) = ((q : R) - (↑q⁻¹ : R)) * (q' * χ 1) + χ 1 := by
    rw [hrel, map_add, map_smul, smul_eq_mul, hσ]
  have h3 : q' * (q' * χ 1) = ((q : R) - (↑q⁻¹ : R)) * (q' * χ 1) + χ 1 := h1.symm.trans h2
  linear_combination h3

/-- Over a domain, with `χ(1) ≠ 0`, the scalar is one of the two Hecke eigenvalues. -/
theorem root_of_rightLetterMultiplicative [IsDomain R] (χ : H →ₗ[R] R) (σ : H) (q : Rˣ) (q' : R)
    (h1 : χ 1 ≠ 0) (hrel : HeckeRel σ q) (hmul : RightLetterMultiplicative χ σ q') :
    q' = (q : R) ∨ q' = -(↑q⁻¹ : R) := by
  have hquad := quadratic_of_rightLetterMultiplicative χ σ q q' hrel hmul
  have hfac : (q' - (q : R)) * (q' + (↑q⁻¹ : R)) = 0 := by
    have h0 : q' * q' - ((q : R) - (↑q⁻¹ : R)) * q' - 1 = 0 :=
      (mul_eq_zero.mp hquad).resolve_right h1
    have hsplit : (q' - (q : R)) * (q' + (↑q⁻¹ : R)) =
        q' * q' - ((q : R) - (↑q⁻¹ : R)) * q' - 1 := by
      linear_combination -q.mul_inv
    rw [hsplit, h0]
  rcases mul_eq_zero.mp hfac with h | h
  · left; exact sub_eq_zero.mp h
  · right; exact eq_neg_of_add_eq_zero_left h

/-- **Mixed spectrum excludes letter-multiplicativity.** -/
theorem mixedSpectrum_not_rightLetterMultiplicative [IsDomain R] (χ : H →ₗ[R] R) (σ : H)
    (q : Rˣ) (dp dm : R) (hqq : (q : R) + (↑q⁻¹ : R) ≠ 0)
    (hdp : dp ≠ 0) (hdm : dm ≠ 0)
    (hrel : HeckeRel σ q)
    (h1 : χ 1 = dp + dm) (hσ : χ σ = dp * (q : R) - dm * (↑q⁻¹ : R)) (h1ne : χ 1 ≠ 0) :
    ¬ ∃ q' : R, RightLetterMultiplicative χ σ q' := by
  rintro ⟨q', hmul⟩
  have hσ' : χ σ = q' * χ 1 := by simpa using hmul 1
  rw [h1, hσ] at hσ'
  rcases root_of_rightLetterMultiplicative χ σ q q' h1ne hrel hmul with h | h
  · rw [h] at hσ'
    have h0 : dm * ((q : R) + (↑q⁻¹ : R)) = 0 := by linear_combination -hσ'
    rcases mul_eq_zero.mp h0 with h' | h'
    · exact hdm h'
    · exact hqq h'
  · rw [h] at hσ'
    have h0 : dp * ((q : R) + (↑q⁻¹ : R)) = 0 := by linear_combination hσ'
    rcases mul_eq_zero.mp h0 with h' | h'
    · exact hdp h'
    · exact hqq h'

/-- Natural multiplicities, characteristic zero. -/
theorem twoRow_not_rightLetterMultiplicative [IsDomain R] [CharZero R] (χ : H →ₗ[R] R) (σ : H)
    (q : Rˣ) (dp dm : ℕ) (hqq : (q : R) + (↑q⁻¹ : R) ≠ 0)
    (hdp : 0 < dp) (hdm : 0 < dm) (hrel : HeckeRel σ q)
    (h1 : χ 1 = (dp : R) + (dm : R))
    (hσ : χ σ = (dp : R) * (q : R) - (dm : R) * (↑q⁻¹ : R)) :
    ¬ ∃ q' : R, RightLetterMultiplicative χ σ q' := by
  have hdp' : (dp : R) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.pos_iff_ne_zero.mp hdp)
  have hdm' : (dm : R) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.pos_iff_ne_zero.mp hdm)
  have h1ne : χ 1 ≠ 0 := by
    rw [h1]
    exact_mod_cast Nat.pos_iff_ne_zero.mp (Nat.add_pos_left hdp dm)
  exact mixedSpectrum_not_rightLetterMultiplicative χ σ q (dp : R) (dm : R)
    hqq hdp' hdm' hrel h1 hσ h1ne

/-- An affine letter `c·σ + d·1` with unit `c : Rˣ` is right-multiplicative with
scalar `φ` iff `σ` is, with scalar `(φ − d)·c⁻¹`. -/
theorem letter_multiplicative_iff_sigma (χ : H →ₗ[R] R) (σ : H) (c : Rˣ) (d φ : R) :
    (∀ x : H, χ (x * ((c : R) • σ + d • (1 : H))) = φ * χ x) ↔
      RightLetterMultiplicative χ σ ((φ - d) * (↑c⁻¹ : R)) := by
  have key : ∀ x : H, χ (x * ((c : R) • σ + d • (1 : H))) = (c : R) * χ (x * σ) + d * χ x := by
    intro x
    rw [mul_add, Algebra.mul_smul_comm, Algebra.mul_smul_comm, mul_one, map_add, map_smul,
      map_smul, smul_eq_mul, smul_eq_mul]
  constructor
  · intro h x
    have hx := (key x).symm.trans (h x)
    have hcx : (c : R) * χ (x * σ) = (φ - d) * χ x := by linear_combination hx
    calc χ (x * σ) = ((↑c⁻¹ : R) * (c : R)) * χ (x * σ) := by rw [c.inv_mul, one_mul]
      _ = (↑c⁻¹ : R) * ((c : R) * χ (x * σ)) := by ring
      _ = ((φ - d) * (↑c⁻¹ : R)) * χ x := by rw [hcx]; ring
  · intro h x
    rw [key x, h x]
    calc (c : R) * (((φ - d) * (↑c⁻¹ : R)) * χ x) + d * χ x
        = (φ - d) * ((c : R) * (↑c⁻¹ : R)) * χ x + d * χ x := by ring
      _ = φ * χ x := by rw [c.mul_inv]; ring

end QOU.Mass.MixedSpectrumCharacterNotLetterMultiplicative
