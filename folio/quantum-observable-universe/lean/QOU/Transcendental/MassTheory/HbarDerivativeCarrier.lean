/-
# The ħ-derivative reading of `Vol/ħ²`: a conditional conjecture class and its exact algebra

Thread "Explain and Lean-prove Kashaev 4_1 volume issue" (2026-12-06), owner choice "Scope as
Conditional". Companion to `KashaevCarrierFacts.lean` / `KashaevCarrierBridge.lean`.

**`def:mass-identity` is not changed.** It is ring-valued (`𝔪(ϱ) ∈ R`), with no absolute value or
logarithm; those belong to the comparison step (the block says so). The derivative reading
replaces only the comparison map: instead of `x ↦ |φ(x)|`, a one-parameter family of ring
homomorphisms `φ_ħ` is read through the log-mass `L(ħ) = log |φ_ħ(𝔪(ϱ))|`, and the compared
quantity is `-L'(ħ)`.

* `HbarDerivativeCarrier L V ħ` (class, **no instance for any physical family**): `L` is
  differentiable at `ħ` and `-L'(ħ) = V/ħ²`.
* For the model shape `L = V/ħ + c` the class holds (`hbarReading_normLog`): so it is satisfiable
  and says something about the *remainder*, not about the leading term.
* With the Kashaev prefactor, `L = V/ħ - (3/2) log ħ + c`, the reading is `V/ħ² + 3/(2ħ)`, strictly
  above `V/ħ²` for `ħ > 0` (`hbarReading_withPrefactor_ne`): the class must be stated on the
  prefactor-stripped log (the "energy reading" of PR #9692), or the remainder must cancel `3/(2ħ)`.
* The variable matters: differentiating in `ħ = log q` instead of `ħ_q = 1 - q⁻¹` changes the
  reading by the factor `(ħ_q / log q)²`, strictly below `1` for `q > 1`
  (`hbarReading_normLog_lt`).

No measured value enters. Nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.KashaevCarrierFacts

namespace QOU.Transcendental.MassTheory.HbarCarrier

/-- The ħ-derivative reading of a log-mass function `L`: `-L'(ħ)`. -/
noncomputable def hbarReading (L : ℝ → ℝ) (h : ℝ) : ℝ := -deriv L h

/-- **Conditional conjecture class (no instance for a physical family).** The ħ-derivative
reading of the log-mass `L` at `ħ` is `V/ħ²`. -/
class HbarDerivativeCarrier (L : ℝ → ℝ) (V h : ℝ) : Prop where
  differentiable : DifferentiableAt ℝ L h
  carrier : hbarReading L h = V / h ^ 2

/-- The prefactor-stripped model log-mass `V/ħ + c`. -/
noncomputable def normLog (V c : ℝ) (h : ℝ) : ℝ := V / h + c

theorem hasDerivAt_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    HasDerivAt (normLog V c) (-(V / h ^ 2)) h := by
  unfold normLog
  have := ((hasDerivAt_inv hh).const_mul V).add_const c
  have e : -(V / h ^ 2) = V * (-(h ^ 2)⁻¹) := by field_simp
  rw [e]
  simpa [div_eq_mul_inv] using this

/-- The model shape satisfies the class: it is satisfiable, and constrains only the remainder. -/
theorem hbarReading_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    hbarReading (normLog V c) h = V / h ^ 2 := by
  unfold hbarReading
  rw [(hasDerivAt_normLog V c hh).deriv]; ring

instance normLog_carrier (V c : ℝ) {h : ℝ} [Fact (h ≠ 0)] :
    HbarDerivativeCarrier (normLog V c) V h :=
  ⟨(hasDerivAt_normLog V c (Fact.out)).differentiableAt, hbarReading_normLog V c Fact.out⟩

/-- The log-mass with the Kashaev prefactor `(3/2)·log N = -(3/2)·log ħ + const`. -/
noncomputable def withPrefactor (V c : ℝ) (h : ℝ) : ℝ := V / h - 3 / 2 * Real.log h + c

theorem hbarReading_withPrefactor (V c : ℝ) {h : ℝ} (hh : 0 < h) :
    hbarReading (withPrefactor V c) h = V / h ^ 2 + 3 / (2 * h) := by
  have h1 : HasDerivAt (fun x : ℝ => V / x - 3 / 2 * Real.log x + c)
      (-(V / h ^ 2) - 3 / 2 * h⁻¹) h := by
    have a := ((hasDerivAt_inv hh.ne').const_mul V)
    have b := (Real.hasDerivAt_log hh.ne').const_mul (3 / 2 : ℝ)
    have := (a.sub b).add_const c
    have e : -(V / h ^ 2) - 3 / 2 * h⁻¹ = V * (-(h ^ 2)⁻¹) - 3 / 2 * h⁻¹ := by field_simp
    rw [e]
    simpa [div_eq_mul_inv] using this
  unfold hbarReading withPrefactor
  rw [h1.deriv]; field_simp; ring

/-- With the prefactor the reading is strictly above `V/ħ²`: the class cannot be stated on the
raw log of the Kashaev family without a remainder that cancels `3/(2ħ)`. -/
theorem hbarReading_withPrefactor_ne (V c : ℝ) {h : ℝ} (hh : 0 < h) :
    V / h ^ 2 < hbarReading (withPrefactor V c) h := by
  rw [hbarReading_withPrefactor V c hh]
  have : 0 < 3 / (2 * h) := by positivity
  linarith

/-- The variable matters. For `q > 1`, `ħ_q = 1 - q⁻¹ < log q`, so the reading in `log q` is
strictly below the reading in `ħ_q` (same `V > 0`): `V/(log q)² < V/ħ_q²`. -/
theorem hbarReading_normLog_lt {V : ℝ} (hV : 0 < V) {q : ℝ} (hq : 1 < q) (c : ℝ) :
    hbarReading (normLog V c) (Real.log q) < hbarReading (normLog V c) (1 - q⁻¹) := by
  have hq0 : 0 < q := by linarith
  have hpos : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hl : 0 < Real.log q := Real.log_pos hq
  rw [hbarReading_normLog V c hl.ne', hbarReading_normLog V c hpos.ne']
  have hlt := QOU.Transcendental.MassTheory.KashaevCarrier.one_sub_inv_lt_log hq
  exact div_lt_div_of_pos_left hV (by positivity) (by nlinarith)

end QOU.Transcendental.MassTheory.HbarCarrier
