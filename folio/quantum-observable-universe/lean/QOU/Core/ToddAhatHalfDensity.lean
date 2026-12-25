import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Exp

/-!
# The half-density twist turns the Todd series into the `Â` series

Part (1) of bean `qou-q40u` (gist §4.1). The half-density polarization of Bressler, Nest and
Tsygan [bressler-nest-tsygan2002a] multiplies the Todd class by `e^{−λ/2}` to get the
`Â` class:

`e^{−λ/2} · Td(λ) = Â(λ)`,   `Td(λ) = λ / (1 − e^{−λ})`,   `Â(λ) = λ / (e^{λ/2} − e^{−λ/2})`.

Two forms are proved.

* **At a unit `s = q^{1/2}`** (`halfDensity_resolvent`): over any commutative ring, the forward
  resolvent denominator `1 − q^{−1}`, twisted by the half density `s`, is the balanced
  denominator: `s · (1 − s^{−2}) = s − s^{−1}`. So the causal resolvent `(1 − q^{−1})^{−1}`
  times `q^{−1/2}` is the Weyl-balanced `(q^{1/2} − q^{−1/2})^{−1}`
  (`halfDensity_inverse`).
* **As formal power series** (`exp_neg_half_mul_todd`): over any `ℚ`-algebra, with `Td` and `Â`
  defined as the inverses of the series `(1 − e^{−X})/X` and `(e^{X/2} − e^{−X/2})/X` (both with
  constant term `1`), `e^{−X/2} · Td = Â`.

Both are identities of the scalars; the class `WeylBalancedFiniteQDilogScale` of
`NineStrandConditionalDischarge` is a separate open statement and is not used or discharged here.

Refs: [bressler-nest-tsygan2002a].
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Core.ToddAhatHalfDensity

open PowerSeries

/-! ## At a unit square root of `q` -/

section Unit

variable {R : Type*} [CommRing R] (s : Rˣ)

/-- **Half-density twist of the forward denominator**: `s (1 − s^{−2}) = s − s^{−1}`. -/
theorem halfDensity_resolvent :
    (s : R) * (1 - ((s⁻¹ : Rˣ) : R) ^ 2) = (s : R) - ((s⁻¹ : Rˣ) : R) := by
  have h : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination (-(((s⁻¹ : Rˣ) : R))) * h

/-- **The causal resolvent times `q^{−1/2}` is the balanced resolvent.** If `1 − q^{−1}` is a
unit (`q = s²`), then so is `s − s^{−1}`, and
`s^{−1} · (1 − q^{−1})^{−1} = (s − s^{−1})^{−1}`. -/
theorem halfDensity_inverse (u : Rˣ) (hu : (u : R) = 1 - ((s⁻¹ : Rˣ) : R) ^ 2) :
    ∃ v : Rˣ, (v : R) = (s : R) - ((s⁻¹ : Rˣ) : R) ∧
      ((s⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R) = ((v⁻¹ : Rˣ) : R) := by
  refine ⟨s * u, ?_, ?_⟩
  · rw [Units.val_mul, hu, halfDensity_resolvent]
  · rw [mul_inv_rev, Units.val_mul, mul_comm]

end Unit

/-! ## As formal power series -/

section Series

variable (A : Type*) [CommRing A] [Algebra ℚ A]

/-- `e^{aX}`. -/
noncomputable def expS (a : ℚ) : A⟦X⟧ := rescale (algebraMap ℚ A a) (exp A)

theorem expS_mul (a b : ℚ) : expS A a * expS A b = expS A (a + b) := by
  simp only [expS, map_add]
  exact exp_mul_exp_eq_exp_add _ _

theorem expS_zero : expS A 0 = 1 := by
  simp [expS]

/-- The series `(f − f(0))/X`: drop the constant term and shift. -/
noncomputable def divX (f : A⟦X⟧) : A⟦X⟧ := mk fun n => coeff (n + 1) f

theorem X_mul_divX (f : A⟦X⟧) (h0 : constantCoeff f = 0) : X * divX A f = f := by
  ext n
  rcases n with _ | n
  · simp [divX, h0]
  · rw [coeff_succ_X_mul]; simp [divX]

/-- `(1 − e^{−X})/X`, whose inverse is the Todd series. -/
noncomputable def toddDen : A⟦X⟧ := divX A (1 - expS A (-1))

/-- `(e^{X/2} − e^{−X/2})/X`, whose inverse is the `Â` series. -/
noncomputable def ahatDen : A⟦X⟧ := divX A (expS A (1 / 2) - expS A (-1 / 2))

theorem constantCoeff_expS (a : ℚ) : constantCoeff (expS A a) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, expS, coeff_rescale]
  simp

theorem constantCoeff_toddDen : constantCoeff (toddDen A) = 1 := by
  have : coeff 1 (expS A (-1)) = -1 := by
    simp [expS, coeff_rescale]
  simp [toddDen, divX, ← coeff_zero_eq_constantCoeff_apply, this]

theorem constantCoeff_ahatDen : constantCoeff (ahatDen A) = 1 := by
  have h1 : coeff 1 (expS A (1 / 2)) = algebraMap ℚ A (1 / 2) := by
    simp [expS, coeff_rescale]
  have h2 : coeff 1 (expS A (-1 / 2)) = algebraMap ℚ A (-1 / 2) := by
    simp [expS, coeff_rescale]
  simp only [ahatDen, divX, ← coeff_zero_eq_constantCoeff_apply, coeff_mk, zero_add, map_sub,
    h1, h2]
  rw [← map_sub]
  norm_num

/-- The Todd series `X / (1 − e^{−X})`. -/
noncomputable def todd : A⟦X⟧ := invOfUnit (toddDen A) 1

/-- The `Â` series `X / (e^{X/2} − e^{−X/2})`. -/
noncomputable def ahat : A⟦X⟧ := invOfUnit (ahatDen A) 1

theorem toddDen_mul_todd : toddDen A * todd A = 1 :=
  mul_invOfUnit _ _ (by rw [constantCoeff_toddDen]; rfl)

theorem ahatDen_mul_ahat : ahatDen A * ahat A = 1 :=
  mul_invOfUnit _ _ (by rw [constantCoeff_ahatDen]; rfl)

/-- The half-density twist of the Todd denominator is the `Â` denominator:
`e^{−X/2} · (e^{X/2} − e^{−X/2})/X = (1 − e^{−X})/X`. -/
theorem expS_mul_ahatDen : expS A (-1 / 2) * ahatDen A = toddDen A := by
  have hc : ∀ a, constantCoeff (expS A a) = 1 := constantCoeff_expS A
  have hX : X * (expS A (-1 / 2) * ahatDen A) = X * toddDen A := by
    rw [mul_left_comm, ahatDen, X_mul_divX _ _ (by simp [hc]), toddDen,
      X_mul_divX _ _ (by simp [hc]), mul_sub, expS_mul, expS_mul]
    norm_num [expS_zero]
  exact (X_mul_cancel hX)
where
  X_mul_cancel {f g : A⟦X⟧} (h : X * f = X * g) : f = g := by
    ext n
    have := congrArg (coeff (n + 1)) h
    simpa [coeff_succ_X_mul] using this

/-- **Bressler–Nest–Tsygan half-density twist**: `e^{−X/2} · Td(X) = Â(X)`. -/
theorem exp_neg_half_mul_todd : expS A (-1 / 2) * todd A = ahat A := by
  have h1 := toddDen_mul_todd A
  have h2 := ahatDen_mul_ahat A
  rw [← expS_mul_ahatDen] at h1
  -- `ahatDen` has the two-sided inverses `ahat` and `e^{−X/2} · Td`
  calc expS A (-1 / 2) * todd A
      = (ahatDen A * ahat A) * (expS A (-1 / 2) * todd A) := by rw [h2, one_mul]
    _ = ahat A * ((expS A (-1 / 2) * ahatDen A) * todd A) := by ring
    _ = ahat A := by rw [h1, mul_one]

end Series

end QOU.Core.ToddAhatHalfDensity
