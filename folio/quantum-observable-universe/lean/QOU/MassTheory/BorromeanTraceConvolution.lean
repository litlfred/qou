import BraidKnotOctonion.BorromeanMarkovTrace
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Quaternion
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The quaternion trace and the Markov trace of the Borromean braid

Send the six letters of `(σ₁σ₂⁻¹)³`, multiplied by their crossing signs, to the quaternion units
`i, j, i, j, i, j`. The trace of the ordered product `∏ (1 + h eₖ)` in the two-dimensional complex
representation is the polynomial `2 - 12 h² - 6 h⁴`. The Markov trace `t` of the same braid is
determined by `(h² + 4) t = 4 + h² - 3h⁴ - h⁶`.

Over every nontrivial commutative ring in which `2` is a unit there is exactly one power series `f`
in `h` with `f` times the quaternion trace equal to the Markov trace, and `f` is not a polynomial.
So the two expansions are related by one convolution, and its kernel has infinite support.

The proof is division with remainder: a polynomial `f` would make `h² + 4` divide
`4 + h² - 3h⁴ - h⁶`, whose remainder modulo `h² + 4` is `16`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.MassTheory.BorromeanTraceConvolution

open Polynomial QOU.BraidsAndKnots

variable {R : Type*} [CommRing R]

/-- The ordered product `∏ (1 + h eₖ)` over the six signed crossing units `i, j, i, j, i, j`. -/
noncomputable def quaternionProduct (R : Type*) [CommRing R] : Quaternion R[X] :=
  ((1 + ⟨0, X, 0, 0⟩) * (1 + ⟨0, 0, X, 0⟩)) ^ 3

/-- The trace of `quaternionProduct` in the two-dimensional complex representation, in which
`a + bi + cj + dk` has trace `2a`. -/
noncomputable def quaternionTrace (R : Type*) [CommRing R] : R[X] := 2 * (quaternionProduct R).re

theorem quaternionTrace_eq : quaternionTrace R = 2 - 12 * X ^ 2 - 6 * X ^ 4 := by
  simp only [quaternionTrace, quaternionProduct, pow_succ, pow_zero, one_mul,
    Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add,
    Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one]
  ring

/-- A power series is the Markov trace of the Borromean braid when it solves the defining relation
`(h² + 4) t = 4 + h² - 3h⁴ - h⁶`. -/
def IsMarkovSeries (t : PowerSeries R) : Prop := IsBorromeanMarkovTrace (PowerSeries.X : PowerSeries R) t

theorem isUnit_quaternionTrace (h2 : IsUnit (2 : R)) :
    IsUnit (quaternionTrace R : PowerSeries R) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, ← PowerSeries.coeff_zero_eq_constantCoeff_apply,
    Polynomial.coeff_coe, quaternionTrace_eq]
  simpa [coeff_zero_eq_eval_zero] using h2

theorem isUnit_den (h2 : IsUnit (2 : R)) :
    IsUnit (trM_borromean_den (PowerSeries.X : PowerSeries R)) := by
  rw [PowerSeries.isUnit_iff_constantCoeff]
  have e : PowerSeries.constantCoeff (trM_borromean_den (PowerSeries.X : PowerSeries R)) = 2 ^ 2 := by
    rw [trM_borromean_den, map_add, map_pow, PowerSeries.constantCoeff_X, map_ofNat]; norm_num
  rw [e]; exact h2.pow 2

/-- `h² + 4` does not divide `4 + h² - 3h⁴ - h⁶`: the remainder is `16`. -/
theorem not_den_dvd_num (h16 : (16 : R) ≠ 0) :
    ¬ trM_borromean_den (X : R[X]) ∣ trM_borromean_num X := by
  intro h
  have hd : trM_borromean_den (X : R[X]) ∣ C 16 := by
    have e : (C 16 : R[X]) = trM_borromean_num X -
        trM_borromean_den X * (-X ^ 4 + X ^ 2 - 3) := by
      rw [show (C 16 : R[X]) = 16 from rfl]; unfold trM_borromean_num trM_borromean_den; ring
    rw [e]; exact dvd_sub h (dvd_mul_right _ _)
  haveI : Nontrivial R := ⟨16, 0, h16⟩
  have hf : trM_borromean_den (X : R[X]) = X ^ 2 + C 4 := rfl
  rw [hf] at hd
  refine (monic_X_pow_add_C (4 : R) two_ne_zero).not_dvd_of_natDegree_lt (C_ne_zero.2 h16) ?_ hd
  rw [natDegree_C, natDegree_X_pow_add_C]; norm_num

/-- **One convolution relates the two expansions, and its kernel is infinite.** Over a nontrivial
commutative ring in which `2` is a unit:

1. the quaternion trace is `2 - 12 h² - 6 h⁴`;
2. the Markov trace exists and is unique as a power series in `h`;
3. its coefficients at `h⁰` and `h²` are `1` and `0`;
4. exactly one power series `f` carries the quaternion trace to the Markov trace;
5. the Markov trace is not a polynomial;
6. no polynomial carries the quaternion trace to it. -/
theorem borromean_trace_convolution [Nontrivial R] (h2 : IsUnit (2 : R)) :
    quaternionTrace R = 2 - 12 * X ^ 2 - 6 * X ^ 4 ∧
    ∃ t : PowerSeries R, (∀ s : PowerSeries R, IsMarkovSeries s ↔ s = t) ∧
      PowerSeries.coeff 0 t = 1 ∧ PowerSeries.coeff 2 t = 0 ∧
      (∃! f : PowerSeries R, f * (quaternionTrace R : PowerSeries R) = t) ∧
      (∀ g : R[X], (g : PowerSeries R) ≠ t) ∧
      ∀ f : R[X], (f : PowerSeries R) * (quaternionTrace R : PowerSeries R) ≠ t := by
  refine ⟨quaternionTrace_eq, ?_⟩
  obtain ⟨u, hu⟩ := isUnit_den h2
  obtain ⟨a, ha⟩ := isUnit_quaternionTrace (R := R) h2
  have h16 : (16 : R) ≠ 0 := by
    have : (16 : R) = 2 ^ 4 := by norm_num
    rw [this]; exact (h2.pow 4).ne_zero
  refine ⟨(↑u⁻¹ : PowerSeries R) * trM_borromean_num (PowerSeries.X : PowerSeries R), fun s => ?_, ?_⟩
  · rw [IsMarkovSeries, IsBorromeanMarkovTrace, ← hu, Units.eq_inv_mul_iff_mul_eq]
  · set t := (↑u⁻¹ : PowerSeries R) * trM_borromean_num PowerSeries.X with ht
    have hm : trM_borromean_den (PowerSeries.X : PowerSeries R) * t
        = trM_borromean_num PowerSeries.X := by rw [← hu, ht, Units.mul_inv_cancel_left]
    have h1 : trM_borromean_den (PowerSeries.X : PowerSeries R) * (t - 1)
        = PowerSeries.X ^ 4 * (-3 - PowerSeries.X ^ 2) :=
      borromean_markov_trace_closed_form_mul _ _ hm
    have h5 : t - 1 = PowerSeries.X ^ 4 * ((↑u⁻¹ : PowerSeries R) * (-3 - PowerSeries.X ^ 2)) := by
      rw [mul_left_comm, ← h1, ← hu, Units.inv_mul_cancel_left]
    have h6 : t = 1 + PowerSeries.X ^ 4 * ((↑u⁻¹ : PowerSeries R) * (-3 - PowerSeries.X ^ 2)) := by
      rw [← h5]; ring
    have hpoly : ∀ g : R[X], (g : PowerSeries R) ≠ t := by
      intro g hg
      apply not_den_dvd_num h16
      refine ⟨g, Polynomial.coe_injective R ?_⟩
      have hX : coeToPowerSeries.ringHom (X : R[X]) = PowerSeries.X := Polynomial.coe_X
      have e1 : ((trM_borromean_den (X : R[X]) : R[X]) : PowerSeries R)
          = trM_borromean_den PowerSeries.X := by
        change coeToPowerSeries.ringHom (X ^ 2 + 4 : R[X]) = PowerSeries.X ^ 2 + 4
        simp only [map_add, map_pow, hX, map_ofNat]
      have e2 : ((trM_borromean_num (X : R[X]) : R[X]) : PowerSeries R)
          = trM_borromean_num PowerSeries.X := by
        change coeToPowerSeries.ringHom (4 + X ^ 2 - 3 * X ^ 4 - X ^ 6 : R[X])
          = 4 + PowerSeries.X ^ 2 - 3 * PowerSeries.X ^ 4 - PowerSeries.X ^ 6
        simp only [map_add, map_sub, map_mul, map_pow, hX, map_ofNat]
      rw [Polynomial.coe_mul, hg, e1, e2, hm]
    refine ⟨?_, ?_, ⟨t * (↑a⁻¹ : PowerSeries R), ?_, ?_⟩, hpoly, fun f hf => hpoly (f * quaternionTrace R) ?_⟩
    · rw [h6, map_add, PowerSeries.coeff_X_pow_mul']; simp
    · rw [h6, map_add, PowerSeries.coeff_X_pow_mul', PowerSeries.coeff_one]; simp
    · change t * (↑a⁻¹ : PowerSeries R) * _ = t
      rw [← ha, Units.inv_mul_cancel_right]
    · intro g hg
      rw [← hg, ← ha, Units.mul_inv_cancel_right]
    · rw [Polynomial.coe_mul, hf]

end QOU.MassTheory.BorromeanTraceConvolution
