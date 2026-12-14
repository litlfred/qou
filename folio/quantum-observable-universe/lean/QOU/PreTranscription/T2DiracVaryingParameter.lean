import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.CategoryTheory.Linear.Basic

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
6. `twist_comp_contraction_central`: in an `R`-linear category, if the contraction `ι` kills
   horizontal forms (`(𝟙 − π_V) ≫ ι = 0`) and is `A`-linear (it commutes with multiplication by
   `q̂⁻¹`), then the twist `T_q = q̂⁻¹ π_H + π_V` is invisible to it: `T_q ≫ ι = ι`, for a varying
   central `q̂`. `twist_comp_contraction` is the scalar case, where `A`-linearity is automatic. So `q` cannot enter the degree-zero operator through the
   twist; it enters only through the weights `q⁻¹`, `1 − q⁻¹` of `N` and `P`. No idempotence of
   `π_V` is needed.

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

section Twist

open CategoryTheory

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]

/-- **The twist is invisible to an `A`-linear contraction that kills horizontal forms**, for a
varying central parameter. `LY : Y ⟶ Y` and `LZ : Z ⟶ Z` are multiplication by `q̂⁻¹` on the forms
and on the algebra; `T_q = q̂⁻¹ π_H + π_V` is `(𝟙 − π_V) ≫ LY + π_V` in diagrammatic order. The
hypotheses are `ι ∘ π_H = 0` and `A`-linearity of `ι`, `LY ≫ ι = ι ≫ LZ` (multiplying then
contracting equals contracting then multiplying). No idempotence of `π_V` is used. -/
theorem twist_comp_contraction_central {Y Z : C} (πV LY : Y ⟶ Y) (LZ : Z ⟶ Z) (ι : Y ⟶ Z)
    (hH : (𝟙 Y - πV) ≫ ι = 0) (hlin : LY ≫ ι = ι ≫ LZ) :
    ((𝟙 Y - πV) ≫ LY + πV) ≫ ι = ι := by
  have hV : πV ≫ ι = ι := by
    have h := hH
    rw [Preadditive.sub_comp, Category.id_comp, sub_eq_zero] at h
    exact h.symm
  rw [Preadditive.add_comp, Category.assoc, hlin, ← Category.assoc, hH, Limits.zero_comp,
    zero_add, hV]

/-- **Scalar parameter** (the case `q̂⁻¹ = q⁻¹ · 1`): `A`-linearity is automatic. -/
theorem twist_comp_contraction {Y Z : C} (qinv : R) (πV : Y ⟶ Y) (ι : Y ⟶ Z)
    (hH : (𝟙 Y - πV) ≫ ι = 0) :
    (qinv • (𝟙 Y - πV) + πV) ≫ ι = ι := by
  have h := twist_comp_contraction_central πV (qinv • 𝟙 Y) (qinv • 𝟙 Z) ι hH
    (by rw [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id])
  rwa [Linear.comp_smul, Category.comp_id] at h

end Twist

end QOU.PreTranscription.T2DiracVaryingParameter
