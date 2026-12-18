import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# QOU.PodlesSpinorCurvature — trace and scalar part of the Podleś spinor curvature

On the Podleś sphere the Weitzenböck formula reads `𝒟² = Δ^𝕊 + c(R)` with
`c(R) = s⁻¹ · diag(q², q⁻²)`, `s = q² + q⁻²`, and the scalar curvature is
`r = [2]_q (q⁶ + q⁻⁶) / s` with `[2]_q = q + q⁻¹`
([mesland-rennie2024] Thm 5.5, Prop 5.6, Prop 4.3).

Ring-first: `q⁻¹` and `s⁻¹` are carried as units `qi`, `si` with `q * qi = 1`
and `s * si = 1`; no fractions appear.

LaTeX label: `prop:podles-spinor-curvature-trace`
-/

namespace QOU.PodlesSpinorCurvature

open Polynomial

/-- The polynomial `q⁷ · s · (r − 4 c₊)` in `q` with integer coefficients. -/
noncomputable def discrepancy : ℤ[X] := X ^ 14 + X ^ 12 - 4 * X ^ 9 + X ^ 2 + 1

/-- **Trace and scalar part of the Podleś spinor curvature.**
For a unit `q` (inverse `qi`) with `s = q² + qi²` a unit (inverse `si`), put
`c₊ = si q²`, `c₋ = si qi²` (the diagonal entries of `c(R)`) and
`r = (q + qi)(q⁶ + qi⁶) si`. Then
1. `c₊ + c₋ = 1`: the trace of `c(R)` is `1` for every `q`;
2. `q⁷ s (r − 4 c₊)` is the value at `q` of `discrepancy`;
3. `discrepancy` is a nonzero integer polynomial with `discrepancy(1) = 0`;
4. at `q = qi = 1`: `c₊ = c₋` and `4 c₊ = r`;
5. `c(R)` is scalar only if `q⁴ = 1`: `c₊ = c₋` forces `q ^ 4 = 1`. -/
theorem podles_spinor_curvature_trace {R : Type*} [CommRing R]
    (q qi s si : R) (hq : q * qi = 1) (hs : s = q ^ 2 + qi ^ 2) (hsi : s * si = 1) :
    si * q ^ 2 + si * qi ^ 2 = 1 ∧
    q ^ 7 * s * ((q + qi) * (q ^ 6 + qi ^ 6) * si - 4 * (si * q ^ 2))
      = (discrepancy.map (Int.castRingHom R)).eval q ∧
    (discrepancy ≠ 0 ∧ discrepancy.eval 1 = 0) ∧
    (q = 1 → qi = 1 →
      si * q ^ 2 = si * qi ^ 2 ∧ 4 * (si * q ^ 2) = (q + qi) * (q ^ 6 + qi ^ 6) * si) ∧
    (si * q ^ 2 = si * qi ^ 2 → q ^ 4 = 1) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [← mul_add, ← hs, mul_comm, hsi]
  · simp only [discrepancy, Polynomial.map_add, Polynomial.map_sub, Polynomial.map_mul,
      Polynomial.map_pow, Polynomial.map_X, Polynomial.map_one, Polynomial.map_ofNat,
      eval_add, eval_sub, eval_mul, eval_pow, eval_X, eval_one, eval_ofNat]
    subst hs
    have hk : ∀ k : ℕ, q ^ k * qi ^ k = 1 := fun k => by rw [← mul_pow, hq, one_pow]
    have h1 : q ^ 13 * qi = q ^ 12 := by
      linear_combination q ^ 12 * hq
    have h2 : q ^ 8 * qi ^ 6 = q ^ 2 := by
      linear_combination q ^ 2 * hk 6
    have h3 : q ^ 7 * qi ^ 7 = 1 := hk 7
    linear_combination
      (q ^ 7 * ((q + qi) * (q ^ 6 + qi ^ 6) - 4 * q ^ 2)) * hsi + h1 + h2 + h3
  · intro h
    have := congrArg (Polynomial.eval (2 : ℤ)) h
    simp [discrepancy] at this
  · simp [discrepancy]
  · intro h1 h2
    subst h1 h2
    constructor
    · ring
    · ring
  · intro h
    linear_combination q ^ 2 * s * h - q ^ 2 * (q ^ 2 - qi ^ 2) * hsi + (q * qi + 1) * hq

end QOU.PodlesSpinorCurvature
