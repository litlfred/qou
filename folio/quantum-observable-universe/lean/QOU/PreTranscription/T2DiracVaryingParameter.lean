import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Stage `T2`: the square of the categorical Dirac operator with a varying parameter

Serves `prop:dirac-square-varying-parameter`. Everything happens in an arbitrary (not necessarily
commutative) ring `E`, read as `E = End_C(A)` for the aether `A` of an `R`-linear category:

* `N, P : E` are the connection term and the Reeb term `P = μ ∘ (1 ⊗ ι) ∘ ∇` of the categorical
  Dirac operator;
* `q, qi : E` are multiplication by a central unit section of `A` and by its inverse
  (`q * qi = 1 = qi * q`). They need not commute with `N` or `P`: that failure is exactly the
  derivative of the parameter.

The operator is `D = qi * N + (1 − qi) * P = P + qi * (N − P)`, the corpus formula with the scalar
`q⁻¹` replaced by the element `qi`. Results (`[X, Y] := X * Y − Y * X`):

1. `dirac_sq_varying`: `D² = P² + qi (P M + M P) + qi² M² + [D, qi] M` with `M = N − P`. The first
   three terms are the constant-parameter square; the last is the whole correction.
2. `comm_dirac_qi`: `[D, qi] = (1 − qi) [P, qi] + qi [N, qi]`, the same affine mixture applied to
   the two commutators.
3. `comm_inv`: `[X, qi] = − qi [X, q] qi` for every `X` (no division).
4. `dirac_sq_varying_dq`: if `[P, q] = βV` (the Reeb derivative of `q`) and `[N − P, q] = βH` (its
   horizontal derivative), then `D² = P² + qi (P M + M P) + qi² M² − qi (βV + qi βH) qi M`.
5. `dirac_sq_const`: if `qi` commutes with `N` and `P`, the correction vanishes.

Ring-first: no field, no fraction, no commutativity of `E`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2DiracVaryingParameter

variable {E : Type*} [Ring E]

/-- The categorical Dirac operator with the parameter as an element: `q⁻¹ N + (1 − q⁻¹) P`. -/
def dirac (qi N P : E) : E := qi * N + (1 - qi) * P

theorem dirac_eq (qi N P : E) : dirac qi N P = P + qi * (N - P) := by
  unfold dirac; noncomm_ring

/-- **The square with a varying parameter.** -/
theorem dirac_sq_varying (qi N P : E) :
    dirac qi N P * dirac qi N P =
      P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P)) +
        (dirac qi N P * qi - qi * dirac qi N P) * (N - P) := by
  unfold dirac; noncomm_ring

/-- **The commutator with the parameter is the same mixture of the two commutators.** -/
theorem comm_dirac_qi (qi N P : E) :
    dirac qi N P * qi - qi * dirac qi N P =
      (1 - qi) * (P * qi - qi * P) + qi * (N * qi - qi * N) := by
  unfold dirac; noncomm_ring

/-- **Commutator with the inverse**, without division: `[X, q⁻¹] = − q⁻¹ [X, q] q⁻¹`. -/
theorem comm_inv {q qi : E} (h1 : q * qi = 1) (h2 : qi * q = 1) (X : E) :
    X * qi - qi * X = -(qi * (X * q - q * X) * qi) := by
  have e1 : qi * X * q * qi = qi * X := by rw [mul_assoc (qi * X), h1, mul_one]
  have e2 : qi * q * X * qi = X * qi := by rw [h2, one_mul]
  calc X * qi - qi * X = qi * q * X * qi - qi * X * q * qi := by rw [e1, e2]
    _ = -(qi * (X * q - q * X) * qi) := by noncomm_ring

/-- **The square in terms of the derivatives of `q`.** With `[P, q] = βV` and `[N − P, q] = βH`,
`D² = P² + q⁻¹(PM + MP) + q⁻²M² − q⁻¹ (βV + q⁻¹ βH) q⁻¹ M`. -/
theorem dirac_sq_varying_dq {q qi : E} (h1 : q * qi = 1) (h2 : qi * q = 1) (N P βV βH : E)
    (hV : P * q - q * P = βV) (hH : (N - P) * q - q * (N - P) = βH) :
    dirac qi N P * dirac qi N P =
      P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P)) -
        qi * (βV + qi * βH) * qi * (N - P) := by
  rw [dirac_sq_varying, comm_inv h1 h2]
  have hD : dirac qi N P * q - q * dirac qi N P = βV + qi * βH := by
    have hq : qi * (q * (N - P)) = N - P := by rw [← mul_assoc, h2, one_mul]
    rw [← hV, ← hH, dirac_eq]
    calc (P + qi * (N - P)) * q - q * (P + qi * (N - P))
        = (P * q - q * P) + (qi * ((N - P) * q) - q * qi * (N - P)) := by noncomm_ring
      _ = (P * q - q * P) + qi * ((N - P) * q - q * (N - P)) := by
          rw [h1, one_mul, mul_sub, hq]
  rw [hD]; noncomm_ring

/-- **Constant parameter**: if `q⁻¹` commutes with `N` and `P`, the correction term vanishes. -/
theorem dirac_sq_const (qi N P : E) (hN : N * qi = qi * N) (hP : P * qi = qi * P) :
    dirac qi N P * dirac qi N P =
      P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P)) := by
  rw [dirac_sq_varying, comm_dirac_qi, hN, hP]; noncomm_ring

/-- **Bundled** (`prop:dirac-square-varying-parameter`). -/
theorem dirac_square_varying_parameter {q qi : E} (h1 : q * qi = 1) (h2 : qi * q = 1)
    (N P βV βH : E) (hV : P * q - q * P = βV) (hH : (N - P) * q - q * (N - P) = βH) :
    (dirac qi N P * dirac qi N P =
        P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P)) +
          (dirac qi N P * qi - qi * dirac qi N P) * (N - P)) ∧
      (dirac qi N P * qi - qi * dirac qi N P =
        (1 - qi) * (P * qi - qi * P) + qi * (N * qi - qi * N)) ∧
      (dirac qi N P * dirac qi N P =
        P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P)) -
          qi * (βV + qi * βH) * qi * (N - P)) ∧
      ((N * qi = qi * N) → (P * qi = qi * P) →
        dirac qi N P * dirac qi N P =
          P * P + qi * (P * (N - P) + (N - P) * P) + qi * qi * ((N - P) * (N - P))) :=
  ⟨dirac_sq_varying qi N P, comm_dirac_qi qi N P, dirac_sq_varying_dq h1 h2 N P βV βH hV hH,
    dirac_sq_const qi N P⟩

end QOU.PreTranscription.T2DiracVaryingParameter
