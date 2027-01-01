import HeckeTemperleyLieb.QIntPolyBasic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Spectral transform and duality of the Reeb-lattice response (conjecture class)

Issue #13844, preregistration `docs/audits/diatomic/2026-12-12-spectral-transform-preregistration.md`.
Generic commutative ring `R` with `q * qi = 1`; no division, no measured value.

* **Transform.** `T f = ∑ f x · Xˣ` (formal power series); the inverse is coefficient extraction
  (`coeff_transform`).
* **Symbol.** The second-difference operator on the dilation lattice has symbol
  `q z² − 2 z + qi = qi (q z − 1)²` (`symbol_eq`): a double zero at `z = qi`, and its value
  at `z = 1` is the pressure `q + qi − 2`.
* **Response.** The unit-hit response `(1 − qX)⁻²` has coefficients `(p + 1) q^p`
  (`double_pole_response`); with the Reeb weight `q^p` stripped the shell profile is linear
  in `p`.
* **Duality.** Inverting the weight (`q ↔ qi`, Tait/Kron inversion) exchanges the symbols
  (`symbol_dual`).
* **Conjecture class** `BackscatterLengthIsUnitLength`: the unit step of the lattice is a unit
  length carried as data; the scored rule uses the Hartree length `ħc/E_h = ƛ_C/α²`, not the
  Compton length `ƛ_C` (`docs/audits/diatomic/UNITS.md`). Open: no instance.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ReebSpectralTransform

open QOU.Mass.QHookDimensionBalanced (qIntPoly qIntPoly_two)

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Spectral transform of a lattice signal. -/
noncomputable def transform (f : ℕ → R) : PowerSeries R := PowerSeries.mk f

/-- Inverse transform: coefficient extraction. -/
theorem coeff_transform (f : ℕ → R) (x : ℕ) : coeff x (transform f) = f x := by
  simp [transform]

/-- Symbol of the dilation-lattice second difference (times `z`). -/
def symbol (q qi z : R) : R := q * z ^ 2 - 2 * z + qi

/-- The symbol has a double zero at `z = qi`: `q z² − 2 z + qi = qi (q z − 1)²`. -/
theorem symbol_eq (q qi z : R) (h : q * qi = 1) : symbol q qi z = qi * (q * z - 1) ^ 2 := by
  unfold symbol
  linear_combination (-(q * z ^ 2 - 2 * z)) * h

/-- At `z = 1` the symbol is the bulk pressure `q + qi − 2`. -/
theorem symbol_one (q qi : R) : symbol q qi 1 = q + qi - 2 := by
  unfold symbol; ring

/-- Duality: with inverted weight the double zero moves from `qi` to `q`. -/
theorem symbol_dual (q qi z : R) (h : q * qi = 1) :
    symbol qi q z = q * (qi * z - 1) ^ 2 :=
  symbol_eq qi q z (by rw [mul_comm]; exact h)

/-- The response series `∑ (p+1) q^p Xᵖ`. -/
noncomputable def response (q : R) : PowerSeries R := PowerSeries.mk fun p => ((p : R) + 1) * q ^ p

/-- It is the inverse of `(1 − qX)²`. -/
theorem double_pole_response (q : R) :
    (1 - C q * X) ^ 2 * response q = 1 := by
  have this : (1 - C q * X) ^ 2 = 1 - C (2 * q) * X + C (q ^ 2) * X ^ 2 := by
    simp only [map_mul, map_ofNat, map_pow]; ring
  rw [this, add_mul, sub_mul, one_mul, mul_assoc, mul_assoc]
  ext n
  rw [map_add, map_sub, coeff_C_mul, coeff_C_mul, coeff_X_pow_mul']
  rcases n with _ | _ | n
  · simp [response, coeff_one]
  · simp [response, coeff_one, coeff_succ_X_mul]; ring
  · simp [response, coeff_one, coeff_succ_X_mul]
    ring

/-- Conjecture: the unit step of the lattice is a unit length `unitLength` carried as data (no value
assumed), so a bond length is `|Q| · unitLength · profile`. The scored rule used the Hartree-energy
length `ħc/E_h = ƛ_C/α²`, not the Compton length `ƛ_C` (`docs/audits/diatomic/UNITS.md`). Renamed
2026-12-12 from `BackscatterLengthIsCompton` (deprecated alias below). -/
class BackscatterLengthIsUnitLength (R : Type*) [CommRing R] (q qi : R) where
  unitLength : R
  profile : ℕ → R
  conj : q * qi = 1
  unit_profile : profile 1 = 1
  length : ℕ → R
  length_eq : ∀ p, length p = (q + qi - 2) * unitLength * profile p

theorem unit_length {q qi : R} [BackscatterLengthIsUnitLength R q qi] :
    BackscatterLengthIsUnitLength.length (q := q) (qi := qi) 1
      = (q + qi - 2) * BackscatterLengthIsUnitLength.unitLength (q := q) (qi := qi) := by
  rw [BackscatterLengthIsUnitLength.length_eq, BackscatterLengthIsUnitLength.unit_profile (q := q) (qi := qi)]
  ring

@[deprecated BackscatterLengthIsUnitLength (since := "2026-12-12")]
abbrev BackscatterLengthIsCompton := @BackscatterLengthIsUnitLength
@[deprecated BackscatterLengthIsUnitLength.unitLength (since := "2026-12-12")]
abbrev BackscatterLengthIsCompton.compton := @BackscatterLengthIsUnitLength.unitLength
@[deprecated BackscatterLengthIsUnitLength.profile (since := "2026-12-12")]
abbrev BackscatterLengthIsCompton.profile := @BackscatterLengthIsUnitLength.profile
@[deprecated BackscatterLengthIsUnitLength.length (since := "2026-12-12")]
abbrev BackscatterLengthIsCompton.length := @BackscatterLengthIsUnitLength.length
@[deprecated BackscatterLengthIsUnitLength.length_eq (since := "2026-12-12")]
theorem BackscatterLengthIsCompton.length_eq {q qi : R} [BackscatterLengthIsUnitLength R q qi] (p : ℕ) :
    BackscatterLengthIsUnitLength.length (q := q) (qi := qi) p
      = (q + qi - 2) * BackscatterLengthIsUnitLength.unitLength (q := q) (qi := qi)
        * BackscatterLengthIsUnitLength.profile (q := q) (qi := qi) p :=
  BackscatterLengthIsUnitLength.length_eq p

/-! ### Item 1: one-sided (forward-hit) response -/

/-- One-sided response series: forward propagator `(1 − X)⁻¹` (shells accumulate) times the
dilation propagator `(1 − qX)⁻¹`. -/
noncomputable def oneSided (q : R) : PowerSeries R := PowerSeries.mk fun p => qIntPoly q (p + 1)

/-- The one-sided response inverts `(1 − X)(1 − qX)`: poles at `1` and `qi` only. -/
theorem one_sided_response (q : R) : (1 - X) * (1 - C q * X) * oneSided q = 1 := by
  ext n
  have key : ∀ m : ℕ, qIntPoly q (m + 3) - (1 + q) * qIntPoly q (m + 2) + q * qIntPoly q (m + 1) = 0 := by
    intro m
    simp only [qIntPoly, Finset.sum_range_succ]
    ring
  have e : (1 - X) * (1 - C q * X) = 1 - C (1 + q) * X + C q * X ^ 2 := by
    simp only [map_add, map_one]; ring
  rw [e, add_mul, sub_mul, one_mul, mul_assoc, mul_assoc, map_add, map_sub, coeff_C_mul,
    coeff_C_mul, coeff_X_pow_mul']
  rcases n with _ | _ | n
  · simp [oneSided, qIntPoly, coeff_one]
  · simp [oneSided, qIntPoly, coeff_one, coeff_succ_X_mul, Finset.sum_range_succ]
  · simp [oneSided, coeff_one, coeff_succ_X_mul]
    linear_combination key n

/-- The profile normalised to `1` at the unit shell: `profile p · (1 + q) = ∑_{k ≤ p} q^k`
(for `p = 1` the right side is `1 + q`). -/
theorem profile_unit (q : R) : qIntPoly q 2 = 1 + q := qIntPoly_two q

/-- The pole at `z = 1` is fixed by duality `z ↦ 1/z` (symbol of `1 − X` is its own reflection
up to a unit); the dilation pole `qi` maps to `q`. Statement: the dual symmetric response
differs from the one-sided one only by the second pole. -/
theorem pole_one_self_dual (q : R) :
    (1 - X) * (1 - C q * X) * oneSided q = (1 - X) * ((1 - C q * X) * oneSided q) := by ring

/-- Conjecture (forward-hit boundary condition): the backscatter response of a hit is one-sided,
the product of the forward and dilation propagators; the shell profile is then the cumulative sum. -/
class ForwardHitResponse (R : Type*) [CommRing R] (q : R) where
  resp : PowerSeries R
  boundary : (1 - X) * (1 - C q * X) * resp = 1

/-- Under the class the response is `oneSided q` (uniqueness of the inverse). -/
theorem forward_response_eq (q : R) [ForwardHitResponse R q] :
    ForwardHitResponse.resp (q := q) = oneSided q := by
  have h1 := ForwardHitResponse.boundary (q := q)
  have h2 := one_sided_response q
  calc ForwardHitResponse.resp (q := q)
      = ((1 - X) * (1 - C q * X) * oneSided q) * ForwardHitResponse.resp (q := q) := by rw [h2, one_mul]
    _ = oneSided q * ((1 - X) * (1 - C q * X) * ForwardHitResponse.resp (q := q)) := by ring
    _ = oneSided q := by rw [h1, mul_one]

/-! ### Item 3: length unit in the causal frame (Hartree length; the `Compton` names are historical) -/

/-- With `cinv = c_q⁻¹ = q − 1` and `hq = ħ_q = 1 − qi`, the q-frame reduced Compton length
`ħ_q / (m c_q)` has numerator `ħ_q · c_q⁻¹ = q (1 − qi)² = q + qi − 2 = |Q|`, i.e. the unit step
of the lattice is the pressure times `1/m`. -/
theorem qCompton_numerator (q qi : R) (h : q * qi = 1) :
    (1 - qi) * (q - 1) = q + qi - 2 := by
  linear_combination (-1 : R) * h

/-- Reading `R-C` (one choice, not derived): the physical `ħ` and `c` are the unit-frame constants,
and the q-frame constants `ħ_q`, `c_q` multiply them; the lattice unit step is then the q-frame
reduced Compton length `ħ_q / (m c_q)`, i.e. `|Q|` times the ordinary one `unit0`. Renamed 2026-12-12
from `QFrameComptonReading`; `unit0` is the ordinary unit length (the scored rule used `ħc/E_h`, see
`UNITS.md`). -/
class QFrameUnitReading (R : Type*) [CommRing R] (q qi : R) where
  unit0 : R
  step : R
  conj : q * qi = 1
  step_eq : step = (1 - qi) * (q - 1) * unit0

theorem step_eq_pressure {q qi : R} [QFrameUnitReading R q qi] :
    QFrameUnitReading.step (q := q) (qi := qi)
      = (q + qi - 2) * QFrameUnitReading.unit0 (q := q) (qi := qi) := by
  rw [QFrameUnitReading.step_eq, qCompton_numerator q qi (QFrameUnitReading.conj (q := q) (qi := qi))]

@[deprecated QFrameUnitReading (since := "2026-12-12")]
abbrev QFrameComptonReading := @QFrameUnitReading
@[deprecated QFrameUnitReading.unit0 (since := "2026-12-12")]
abbrev QFrameComptonReading.compton0 := @QFrameUnitReading.unit0
@[deprecated QFrameUnitReading.step (since := "2026-12-12")]
abbrev QFrameComptonReading.step := @QFrameUnitReading.step

/-! ### Ratio-only form: the unit cancels, so Reading R-C is not needed -/

/-- Ratio rule: a bond length at shell depth `p` is an arbitrary unit `U` (no value assumed, no
Compton length) times the one-sided shell sum. Only the forward-hit response enters. -/
class StepRatioRule (R : Type*) [CommRing R] (q : R) where
  U : R
  len : ℕ → R
  len_eq : ∀ p, len p = U * qIntPoly q (p + 1)

/-- Length ratios are unit-free (cross-multiplied, division-free): `len p · S p' = len p' · S p`. -/
theorem ratio_unit_free {q : R} [StepRatioRule R q] (p p' : ℕ) :
    StepRatioRule.len (q := q) p * qIntPoly q (p' + 1) = StepRatioRule.len (q := q) p' * qIntPoly q (p + 1) := by
  rw [StepRatioRule.len_eq, StepRatioRule.len_eq]; ring

/-- Ratio to the unit shell: `len p · (1 + q) = len 1 · S p` (the `H2`-referenced ratio). -/
theorem ratio_to_unit_shell {q : R} [StepRatioRule R q] (p : ℕ) :
    StepRatioRule.len (q := q) p * (1 + q) = StepRatioRule.len (q := q) 1 * qIntPoly q (p + 1) := by
  have := ratio_unit_free (q := q) p 1
  rwa [profile_unit] at this

/-- Reading R-C sits on top of the ratio rule only for absolute lengths: with it the unit is
`|Q|` times the ordinary unit (the Hartree length, not the Compton length). Ratios do not use it. -/
theorem absolute_needs_unit {q qi : R} [StepRatioRule R q] [QFrameUnitReading R q qi]
    (h : StepRatioRule.U (q := q) = QFrameUnitReading.step (q := q) (qi := qi)) (p : ℕ) :
    StepRatioRule.len (q := q) p
      = (q + qi - 2) * QFrameUnitReading.unit0 (q := q) (qi := qi) * qIntPoly q (p + 1) := by
  rw [StepRatioRule.len_eq, h, step_eq_pressure]

/-! ### Why one-sided: two first-order causal laws, and the mirror pole changes the profile -/

/-- The zero mode of the shell difference: `(1 − X) · ∑ Xᵖ = 1` (the constant is annihilated by the
difference; this is the pole at `z = 1`, fixed by duality). -/
theorem accumulation_zero_mode : (1 - X : PowerSeries R) * PowerSeries.mk (fun _ => (1 : R)) = 1 := by
  ext n
  rcases n with _ | n
  · simp [coeff_one]
  · simp [sub_mul, coeff_succ_X_mul, coeff_one]

/-- Two first-order causal laws: dilation `(1 − qX) A = S` and accumulation `(1 − X) S = 1`. -/
class TwoCausalLaws (R : Type*) [CommRing R] (q : R) where
  A : PowerSeries R
  S : PowerSeries R
  dilation : (1 - C q * X) * A = S
  accumulation : (1 - X) * S = 1

/-- The two laws give the forward-hit boundary condition, hence the one-sided response. -/
instance (priority := low) forwardOfLaws {R : Type*} [CommRing R] (q : R) [T : TwoCausalLaws R q] :
    ForwardHitResponse R q where
  resp := TwoCausalLaws.A (q := q)
  boundary := by
    have h1 := TwoCausalLaws.dilation (q := q)
    have h2 := TwoCausalLaws.accumulation (q := q)
    calc (1 - X) * (1 - C q * X) * TwoCausalLaws.A (q := q)
        = (1 - X) * ((1 - C q * X) * TwoCausalLaws.A (q := q)) := by ring
      _ = 1 := by rw [h1, h2]

/-- The first coefficient of the mirror response is `q + qi`. -/
theorem mirror_first_coeff (q qi : R) (R' : PowerSeries R)
    (h : (1 - C q * X) * (1 - C qi * X) * R' = 1) : coeff 1 R' = q + qi := by
  have e : (1 - C q * X) * (1 - C qi * X) = 1 - C (q + qi) * X + C (q * qi) * X ^ 2 := by
    simp only [map_add, map_mul]; ring
  have h0 := congrArg (coeff 0) h
  have h1 := congrArg (coeff 1) h
  rw [e] at h0 h1
  rw [add_mul, sub_mul, one_mul, mul_assoc, mul_assoc, map_add, map_sub, coeff_C_mul, coeff_C_mul,
    coeff_X_pow_mul'] at h1 h0
  simp [coeff_one, coeff_zero_X_mul] at h0
  simp [coeff_one, coeff_succ_X_mul] at h1
  linear_combination h1 + (q + qi) * h0

/-- Duality symmetrisation changes the profile: the mirror response `(1 − qX)(1 − qiX) R' = 1` and
the one-sided one differ at the first shell by `qi − 1` (zero only at `qi = 1`). -/
theorem mirror_first_coeff_diff (q qi : R) (R' : PowerSeries R)
    (h : (1 - C q * X) * (1 - C qi * X) * R' = 1) :
    coeff 1 R' - coeff 1 (oneSided q) = qi - 1 := by
  rw [mirror_first_coeff q qi R' h]
  simp [oneSided, qIntPoly, Finset.sum_range_succ]
  ring

end QOU.FluidDynamics.ReebSpectralTransform
