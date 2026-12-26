import QOU.QuantumGroup.PodlesWeitzenbock
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# QOU.PodlesSpinorCurvature — trace and scalar part of the Podleś spinor curvature

`podles_spinor_curvature` is the whole proposition over a commutative ring in which `q` and `q² + q⁻²` are invertible:
the Weitzenböck formula `𝒟² = Δ + c(R)` with `c(R) = w · diag(q², q⁻²)`, `w = (q² + q⁻²)⁻¹`, the scalar curvature
`r = w [2] (q⁶ + q⁻⁶)`, and the comparison of the two. The geometry is proved in `QOU.QuantumGroup.PodlesForms` and
`QOU.QuantumGroup.PodlesWeitzenbock`; `podles_spinor_curvature_trace` is the comparison alone, with `q⁻¹` and
`(q² + q⁻²)⁻¹` carried as named inverses `qi`, `si`.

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

open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesForms in
/-- **The spinor curvature of the Podleś sphere.** Let `q` be a unit of a commutative ring and `w (q² + q⁻²) = 1`.
1. `D² = Δ + c(R)` on spinors `(x, y)`, `x` of weight `1` and `y` of weight `-1`;
2. the curvature term is `w q⁻²` on `x` and `w q²` on `y`;
3. the scalar curvature is the constant `w [2] (q⁶ + q⁻⁶)`;
4. the comparison of the two, `podles_spinor_curvature_trace`. -/
theorem podles_spinor_curvature {R : Type*} [CommRing R] (q : Rˣ) (w : R)
    (hw : w * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) = 1) :
    (∀ x ∈ F q 1, ∀ y ∈ F q (-1), dirac q (dirac q (x, y)) =
      (lapl q w 1 x + cliff q 1 (braid q (curvS q w 1 x)), lapl q w 0 y + cliff q 0 (braid q (curvS q w 0 y)))) ∧
    (∀ x ∈ F q 1, cliff q 1 (braid q (curvS q w 1 x)) = (w * ((q⁻¹ : Rˣ) : R) ^ 2) • x) ∧
    (∀ y ∈ F q (-1), cliff q 0 (braid q (curvS q w 0 y)) = (w * (q : R) ^ 2) • y) ∧
    scal (R := R) q w = (w * (((q : R) + ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ 6 + ((q⁻¹ : Rˣ) : R) ^ 6))) • 1 ∧
    w * (q : R) ^ 2 + w * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 ∧
    (q : R) ^ 7 * ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) *
      (((q : R) + ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ 6 + ((q⁻¹ : Rˣ) : R) ^ 6) * w - 4 * (w * (q : R) ^ 2))
      = (discrepancy.map (Int.castRingHom R)).eval (q : R) ∧
    (discrepancy ≠ 0 ∧ discrepancy.eval 1 = 0) ∧
    ((q : R) = 1 → ((q⁻¹ : Rˣ) : R) = 1 → w * (q : R) ^ 2 = w * ((q⁻¹ : Rˣ) : R) ^ 2 ∧
      4 * (w * (q : R) ^ 2) = ((q : R) + ((q⁻¹ : Rˣ) : R)) * ((q : R) ^ 6 + ((q⁻¹ : Rˣ) : R) ^ 6) * w) ∧
    (w * (q : R) ^ 2 = w * ((q⁻¹ : Rˣ) : R) ^ 2 → (q : R) ^ 4 = 1) :=
  ⟨fun _ hx _ hy => weitzenbock q hw hx hy, fun x hx => (curvature_term q hw x).2 hx,
    fun y hy => (curvature_term q hw y).1 hy, scal_eq q,
    podles_spinor_curvature_trace (q : R) ((q⁻¹ : Rˣ) : R) _ w (Units.mul_inv q) rfl ((mul_comm _ _).trans hw)⟩

end QOU.PodlesSpinorCurvature
