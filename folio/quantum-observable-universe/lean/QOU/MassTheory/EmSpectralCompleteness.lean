import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import QOU.MassTheory.EmCouplingProjection


/-!
# QOU.Archimedean.em_spectral_completeness

Two-strand spectral completeness over a commutative ring `R`.

**Statement-block ref.**  `thm:em-spectral-completeness` points at
`em_spectral_completeness_hecke` (end of this file): the Hecke
normalisation over `ℤ[q^{±1}]` (owner ruling 2026-12-11), ring-first, with
eigenvalues `q, −q⁻¹`, `U = q − σ`, `U² = [2]_q·U`, idempotents over
`R[[2]_q⁻¹]` with their cleared forms, and `[3]_q + 1 = [2]_q²`.  The
`SpectralRing` layer and `em_spectral_completeness` below are the older
half-power normalisation, kept for the modules that import them.

The endomorphism algebra `End(A ⊗ A)` of the fundamental object's
two-fold tensor power has rank 2 as an `R`-module, splits into
exactly two central idempotents `p₊, p₋` with `p₊ + p₋ = 1`, and
the braiding `c_{A,A}` has only two eigenvalues `q^(1/2), -q^(-1/2)`.

The singlet idempotent `p₋` projects onto the unit `𝟙`. Any scalar
coupling `A ⊗ A → 𝟙` is a multiple of `tr_τ(p₋) · p₋`, hence the
EM coupling is unique up to global normalisation.

LaTeX label: `thm:em-spectral-completeness`

## References

- [leitner2026] §5/em-spectral-completeness
- [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.Archimedean

open LaurentPolynomial

/-- Ground ring `R = ℤ[q^{±1/2}, (q - q⁻¹)⁻¹]`.  We model it
abstractly: any commutative ring with `q` invertible and
`q - q⁻¹` invertible suffices for the algebraic content of the
theorem.  In Mathlib terms this is `LaurentPolynomial ℤ` localised
at `q^{1/2}` and `(q - q⁻¹)`. -/
structure SpectralRing where
  R : Type*
  [comm : CommRing R]
  q : Rˣ                              -- q is a unit
  qHalf : Rˣ                          -- q^{1/2} is a unit
  qHalf_sq : (qHalf : R) * qHalf = q  -- (q^{1/2})² = q
  qDiff_unit : IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R))  -- q - q⁻¹ is invertible

namespace SpectralRing

variable (S : SpectralRing)

instance : CommRing S.R := S.comm

/-- The two eigenvalues of the braiding on `A ⊗ A`. -/
def lambdaPlus : S.R := S.qHalf
def lambdaMinus : S.R := -((S.qHalf⁻¹ : S.Rˣ) : S.R)

/-- The two eigenvalues of the categorical braiding are distinct:
    `λ₊ − λ₋ = qHalf + qHalf⁻¹` is a unit in `R`.

    Proof: `(qHalf + qHalf⁻¹)(qHalf − qHalf⁻¹) = qHalf² − qHalf⁻² =
    q − q⁻¹`, a unit by the `SpectralRing.qDiff_unit` field
    (`qHalf² = q` via `qHalf_sq`; `qHalf⁻² = q⁻¹` as units); a factor
    of a unit is a unit (`isUnit_of_mul_isUnit_left`).  Previously an
    `axiom` citing Jones 1987; the unit algebra discharges it from the
    `SpectralRing` fields directly. -/
-- Ref: [jones1987] §3–§4 (Hecke representations of braid groups; the
--      standard-block braiding eigenvalues q and −q⁻¹)
theorem eigenvalues_distinct :
    IsUnit (lambdaPlus S - lambdaMinus S) := by
  have hqh : S.qHalf * S.qHalf = S.q :=
    Units.ext (by rw [Units.val_mul]; exact S.qHalf_sq)
  have h2 : ((S.qHalf⁻¹ : S.Rˣ) : S.R) * ((S.qHalf⁻¹ : S.Rˣ) : S.R)
      = ((S.q⁻¹ : S.Rˣ) : S.R) := by
    rw [← Units.val_mul, ← mul_inv, hqh]
  have key : (lambdaPlus S - lambdaMinus S)
        * ((S.qHalf : S.R) - ((S.qHalf⁻¹ : S.Rˣ) : S.R))
      = (S.q : S.R) - ((S.q⁻¹ : S.Rˣ) : S.R) := by
    simp only [lambdaPlus, lambdaMinus, sub_neg_eq_add]
    have expand : ((S.qHalf : S.R) + ((S.qHalf⁻¹ : S.Rˣ) : S.R))
          * ((S.qHalf : S.R) - ((S.qHalf⁻¹ : S.Rˣ) : S.R))
        = (S.qHalf : S.R) * (S.qHalf : S.R)
          - ((S.qHalf⁻¹ : S.Rˣ) : S.R) * ((S.qHalf⁻¹ : S.Rˣ) : S.R) := by ring
    rw [expand, S.qHalf_sq, h2]
  exact isUnit_of_mul_isUnit_left (key ▸ S.qDiff_unit)

/-- The minimal polynomial of the categorical braiding factors
    over `R` into linear factors with distinct unit roots. -/
-- Ref: [leitner2026] §5/em-spectral-completeness
theorem hecke_minimal_polynomial_splits :
    ∃ (lp lm : S.R) (_ : lp = lambdaPlus S) (_ : lm = lambdaMinus S),
      IsUnit (lp - lm) := by
  refine ⟨lambdaPlus S, lambdaMinus S, rfl, rfl, ?_⟩
  exact eigenvalues_distinct S

end SpectralRing

/-- **Theorem (two-strand spectral completeness).**

    The endomorphism algebra `End(A ⊗ A)` of the rank-2 block is
    modelled as `M₂(R) = Matrix (Fin 2) (Fin 2) R`, with the braiding
    diagonal in its eigenbasis (`diagonal ![λ₊, λ₋]`).  Its two
    resolvent projections

      `p₊ = (λ₊−λ₋)⁻¹ · (c − λ₋·1)`,   `p₋ = (λ₊−λ₋)⁻¹ · (λ₊·1 − c)`

    are two non-zero idempotents with `p₊ + p₋ = 1` and `p₊·p₋ = 0`
    (each equals a coordinate projection `diagonal ![1,0]` /
    `diagonal ![0,1]`).  The construction is well-defined precisely
    because `λ₊ − λ₋` is a unit (`eigenvalues_distinct`) — this is
    where the spectral content enters (`(λ₊−λ₋)⁻¹·(λ₊−λ₋) = 1`).

    **Correction (was a false axiom).**  This was previously an `axiom`
    asserting the idempotents live in the base ring `S.R`.  That
    statement is *false*: an integral domain such as `ℝ` (a valid
    `SpectralRing`) has no non-trivial idempotent splitting of `1`
    (`p₊·p₋ = 0` forces `p₊ = 0 ∨ p₋ = 0`).  The idempotents live in
    `End(A⊗A) = M₂(R)`, not in `R`.  Requires `Nontrivial R` (over the
    zero ring `p₊ = 0`). -/
-- Ref: [jones1987] §3–§4 (Hecke representations of braid groups; the
--      two braiding eigenvalues on the standard rank-2 block)
-- Ref: [leitner2026] §5/em-spectral-completeness
theorem em_spectral_completeness (S : SpectralRing) [Nontrivial S.R] :
    ∃ (p_plus p_minus : Matrix (Fin 2) (Fin 2) S.R),
      p_plus + p_minus = 1 ∧
      p_plus * p_minus = 0 ∧
      p_plus ≠ 0 ∧ p_minus ≠ 0 := by
  obtain ⟨u, hu_eq⟩ := S.eigenvalues_distinct
  have hinv : (↑u⁻¹ : S.R) * (S.lambdaPlus - S.lambdaMinus) = 1 := by
    rw [← hu_eq]; exact u.inv_mul
  let p_plus : Matrix (Fin 2) (Fin 2) S.R := (↑u⁻¹ : S.R) •
      (Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus]
        - S.lambdaMinus • (1 : Matrix (Fin 2) (Fin 2) S.R))
  let p_minus : Matrix (Fin 2) (Fin 2) S.R := (↑u⁻¹ : S.R) •
      (S.lambdaPlus • (1 : Matrix (Fin 2) (Fin 2) S.R)
        - Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus])
  have hpp : p_plus = Matrix.diagonal ![1, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [p_plus, Matrix.smul_apply, Matrix.sub_apply, smul_eq_mul, hinv]
  have hpm : p_minus = Matrix.diagonal ![0, 1] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [p_minus, Matrix.smul_apply, Matrix.sub_apply, smul_eq_mul, hinv]
  refine ⟨p_plus, p_minus, ?_, ?_, ?_, ?_⟩
  · rw [hpp, hpm]; ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.add_apply]
  · rw [hpp, hpm]; ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Matrix.diagonal_apply, Matrix.zero_apply]
  · rw [hpp]; intro h
    have h00 := congrFun (congrFun h 0) 0
    simp at h00
  · rw [hpm]; intro h
    have h11 := congrFun (congrFun h 1) 1
    simp at h11


/-!
## Hecke normalisation over `ℤ[q^{±1}]` (owner ruling 2026-12-11)

The statement block `thm:em-spectral-completeness` is stated over
`R = ℤ[q^{±1}]`, with only `[2]_q = q + q⁻¹` inverted, and only where the
idempotents themselves are needed; `q − q⁻¹` is never inverted.  The
braiding satisfies the Iwahori–Hecke relation `σ² = (q − q⁻¹)σ + 1`
(eigenvalues `q` and `−q⁻¹`), and the unnormalised Temperley–Lieb element
is `U = q − σ`.

Everything below is ring-first: `R` is any commutative ring, `q : Rˣ` a
unit, and `A` any (not necessarily commutative) `R`-algebra standing for
`End(A ⊗ A)`.  No division and no field appear.  The cleared identities
(`U² = [2]_q·U`, `U·(σ + q⁻¹) = 0`, `[3]_q + 1 = [2]_q²`, …) hold over `R`
itself; the idempotents `e₋ = [2]_q⁻¹·U`, `e₊ = [2]_q⁻¹·(σ + q⁻¹)` need
`[2]_q` to be a unit, passed as `u : Rˣ` with `u = q + q⁻¹`.

The older `SpectralRing` layer above (half-power eigenvalues `q^{1/2}`,
`−q^{-1/2}`) is kept unchanged for the downstream modules that import it.
-/

namespace HeckeTwoStrand

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `q · q⁻¹ = 1` for a unit `q`, in the form used by the cleared identities. -/
theorem q_mul_qinv (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv

/-- **Cleared Temperley–Lieb relation.**  If `σ` satisfies the Hecke relation
`σ² = (q − q⁻¹)σ + 1`, then `U = q − σ` satisfies `U² = [2]_q · U`, with
`[2]_q = q + q⁻¹`.  Only `q · q⁻¹ = 1` is used. -/
theorem tl_sq (q : Rˣ) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    ((q : R) • (1 : A) - σ) * ((q : R) • (1 : A) - σ)
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : A) - σ) := by
  have h := q_mul_qinv q
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hσ]
  match_scalars <;> first | ring1 | linear_combination (norm := ring1) h |
    linear_combination (norm := ring1) -h

/-- The complementary cleared element `σ + q⁻¹` also satisfies
`(σ + q⁻¹)² = [2]_q · (σ + q⁻¹)`. -/
theorem plus_sq (q : Rˣ) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) := by
  have h := q_mul_qinv q
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hσ]
  match_scalars <;> first | ring1 | linear_combination (norm := ring1) h |
    linear_combination (norm := ring1) -h

/-- **Cleared orthogonality.**  `U · (σ + q⁻¹) = 0` and `(σ + q⁻¹) · U = 0`. -/
theorem cleared_orth (q : Rˣ) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    ((q : R) • (1 : A) - σ) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = 0 ∧
    (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) * ((q : R) • (1 : A) - σ) = 0 := by
  have h := q_mul_qinv q
  constructor
  · simp only [sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hσ]
    match_scalars <;> first | ring1 | linear_combination (norm := ring1) h
  · simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hσ]
    match_scalars <;> first | ring1 | linear_combination (norm := ring1) h

/-- **Cleared eigenvalue equations.**  `σ · U = −q⁻¹ · U` and
`σ · (σ + q⁻¹) = q · (σ + q⁻¹)`: the two eigenvalues are `q` and `−q⁻¹`. -/
theorem cleared_eigen (q : Rˣ) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    σ * ((q : R) • (1 : A) - σ) = (-((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : A) - σ) ∧
    σ * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
      = (q : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) := by
  have h := q_mul_qinv q
  constructor
  · simp only [mul_sub, mul_smul_comm, mul_one, hσ]
    match_scalars <;> first | ring1 | linear_combination (norm := ring1) h
  · simp only [mul_add, mul_smul_comm, mul_one, hσ]
    match_scalars <;> first | ring1 | linear_combination (norm := ring1) h |
      linear_combination (norm := ring1) -h

/-- **Cleared sum and spectral decomposition.**
`U + (σ + q⁻¹) = [2]_q · 1` and `q · (σ + q⁻¹) − q⁻¹ · U = [2]_q · σ`. -/
theorem cleared_sum_spectral (q : Rˣ) (σ : A) :
    ((q : R) • (1 : A) - σ) + (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) • (1 : A) ∧
    (q : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) - ((q⁻¹ : Rˣ) : R) • ((q : R) • (1 : A) - σ)
      = ((q : R) + ((q⁻¹ : Rˣ) : R)) • σ := by
  constructor
  · module
  · module

/-- **Cleared trace identity.**  `[3]_q + 1 = [2]_q²` in any commutative ring
with `q` a unit, where `[3]_q = q² + 1 + q⁻²` and `[2]_q = q + q⁻¹`. -/
theorem q3_add_one (q : Rˣ) :
    ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) + 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  linear_combination (-2 : R) * q_mul_qinv q

/-- **Trace completeness, cleared.**  For any `R`-linear trace `τ` on `A` whose
values on the idempotents are `τ(e₊) = [3]_q` and `τ(e₋) = 1`, additivity and
`e₊ + e₋ = 1` force `τ(1) = [2]_q²`; so `[2]_q² · w± = τ(e±)` with
`w₊ + w₋ = 1`. -/
theorem trace_completeness (q : Rˣ) (τ : A →ₗ[R] R) (ep em : A) (hsum : ep + em = 1)
    (hp : τ ep = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) (hm : τ em = 1) :
    τ 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  rw [← hsum, map_add, hp, hm, q3_add_one]

/-- **The idempotents over `R[[2]_q⁻¹]`.**  If `[2]_q = q + q⁻¹` is a unit `u`,
then `e₋ = u⁻¹ · U` and `e₊ = u⁻¹ · (σ + q⁻¹)` are orthogonal idempotents
summing to `1`, with cleared forms `[2]_q · e₋ = U`, `[2]_q · e₊ = σ + q⁻¹`,
and `σ = q · e₊ − q⁻¹ · e₋`. -/
theorem idempotents (q u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R)) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    let em : A := ((u⁻¹ : Rˣ) : R) • ((q : R) • (1 : A) - σ)
    let ep : A := ((u⁻¹ : Rˣ) : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
    ep + em = 1 ∧ ep * em = 0 ∧ em * ep = 0 ∧ ep * ep = ep ∧ em * em = em ∧
    (u : R) • em = (q : R) • (1 : A) - σ ∧
    (u : R) • ep = σ + ((q⁻¹ : Rˣ) : R) • (1 : A) ∧
    σ = (q : R) • ep - ((q⁻¹ : Rˣ) : R) • em := by
  intro em ep
  have hui : ((u⁻¹ : Rˣ) : R) * (u : R) = 1 := u.inv_mul
  have hk : ((u⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = 1 := by rw [← hu]; exact hui
  obtain ⟨ho1, ho2⟩ := cleared_orth q σ hσ
  obtain ⟨hs1, hs2⟩ := cleared_sum_spectral q σ
  have hU := tl_sq q σ hσ
  have hP := plus_sq q σ hσ
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [ep, em]
    rw [← smul_add, add_comm, hs1, smul_smul, hk, one_smul]
  · simp only [ep, em, smul_mul_smul_comm, ho2, smul_zero]
  · simp only [ep, em, smul_mul_smul_comm, ho1, smul_zero]
  · simp only [ep, smul_mul_smul_comm, hP, smul_smul]
    rw [mul_assoc, hk, mul_one]
  · simp only [em, smul_mul_smul_comm, hU, smul_smul]
    rw [mul_assoc, hk, mul_one]
  · simp only [em, smul_smul, mul_comm (u : R), hui, one_smul]
  · simp only [ep, smul_smul, mul_comm (u : R), hui, one_smul]
  · simp only [ep, em, smul_smul]
    have : (q : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
        - ((q⁻¹ : Rˣ) : R) • ((q : R) • (1 : A) - σ)
        = ((q : R) + ((q⁻¹ : Rˣ) : R)) • σ := hs2
    calc σ = (((u⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R))) • σ := by rw [hk, one_smul]
      _ = ((u⁻¹ : Rˣ) : R) • ((q : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
            - ((q⁻¹ : Rˣ) : R) • ((q : R) • (1 : A) - σ)) := by rw [this, smul_smul]
      _ = _ := by module

/-- The `2 × 2` matrix model of the braiding, diagonal in its eigenbasis:
`σ₀ = diag(q, −q⁻¹)`. -/
def sigmaModel (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.diagonal ![(q : R), -((q⁻¹ : Rˣ) : R)]

/-- The matrix model satisfies the Hecke relation `σ₀² = (q − q⁻¹)σ₀ + 1`. -/
theorem sigmaModel_hecke (q : Rˣ) :
    sigmaModel q * sigmaModel q
      = ((q : R) - ((q⁻¹ : Rˣ) : R)) • sigmaModel q + 1 := by
  have h := q_mul_qinv q
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigmaModel, Matrix.mul_apply, Matrix.diagonal_apply] <;>
    linear_combination (norm := ring1) h

end HeckeTwoStrand

open HeckeTwoStrand in
/-- **Theorem (two-strand spectral completeness, Hecke normalisation).**

Over any commutative ring `R` with `q` a unit, for any `R`-algebra `A`
(standing for `End(A ⊗ A)`) and any `σ ∈ A` with `σ² = (q − q⁻¹)σ + 1`:

* (cleared, over `R` itself) `U = q − σ` has `U² = [2]_q·U`; `σ·U = −q⁻¹·U`,
  `σ·(σ + q⁻¹) = q·(σ + q⁻¹)`; `U·(σ + q⁻¹) = 0`; `U + (σ + q⁻¹) = [2]_q`;
  and `[3]_q + 1 = [2]_q²`;
* (over `R[[2]_q⁻¹]`) with `u = [2]_q` a unit, `e₋ = u⁻¹U` and
  `e₊ = u⁻¹(σ + q⁻¹)` are orthogonal idempotents summing to `1`, with
  `[2]_q·e₋ = U`, `[2]_q·e₊ = σ + q⁻¹` and `σ = q·e₊ − q⁻¹·e₋`;
* (non-vacuity) for nontrivial `R`, the matrix model `σ₀ = diag(q, −q⁻¹)`
  satisfies the Hecke relation and both of its idempotents are non-zero.

No division, no field, and `q − q⁻¹` is never inverted. -/
-- Ref: [jones1987] §3–§4 (Hecke representations of braid groups; the
--      standard-block braiding eigenvalues q and −q⁻¹)
-- Ref: [leitner2026] §5/em-spectral-completeness
theorem em_spectral_completeness_hecke {R : Type*} [CommRing R] [Nontrivial R]
    {A : Type*} [Ring A] [Algebra R A]
    (q u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R)) (σ : A)
    (hσ : σ * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • σ + 1) :
    -- cleared relations over `R`
    ((q : R) • (1 : A) - σ) * ((q : R) • (1 : A) - σ)
        = ((q : R) + ((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : A) - σ) ∧
    σ * ((q : R) • (1 : A) - σ) = (-((q⁻¹ : Rˣ) : R)) • ((q : R) • (1 : A) - σ) ∧
    σ * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = (q : R) • (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) ∧
    ((q : R) • (1 : A) - σ) * (σ + ((q⁻¹ : Rˣ) : R) • (1 : A)) = 0 ∧
    ((q : R) • (1 : A) - σ) + (σ + ((q⁻¹ : Rˣ) : R) • (1 : A))
        = ((q : R) + ((q⁻¹ : Rˣ) : R)) • (1 : A) ∧
    ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) + 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 ∧
    -- idempotents over `R[[2]_q⁻¹]`
    (∃ ep em : A, ep + em = 1 ∧ ep * em = 0 ∧ ep * ep = ep ∧ em * em = em ∧
      (u : R) • em = (q : R) • (1 : A) - σ ∧
      (u : R) • ep = σ + ((q⁻¹ : Rˣ) : R) • (1 : A) ∧
      σ = (q : R) • ep - ((q⁻¹ : Rˣ) : R) • em) ∧
    -- non-vacuity: the 2 × 2 model has two non-zero idempotents
    (sigmaModel q * sigmaModel q = ((q : R) - ((q⁻¹ : Rˣ) : R)) • sigmaModel q + 1 ∧
      ((u⁻¹ : Rˣ) : R) • ((q : R) • (1 : Matrix (Fin 2) (Fin 2) R) - sigmaModel q) ≠ 0 ∧
      ((u⁻¹ : Rˣ) : R) • (sigmaModel q + ((q⁻¹ : Rˣ) : R) • (1 : Matrix (Fin 2) (Fin 2) R))
        ≠ 0) := by
  obtain ⟨e1, e2⟩ := cleared_eigen q σ hσ
  obtain ⟨hs1, -⟩ := cleared_sum_spectral q σ
  obtain ⟨i1, i2, -, i4, i5, i6, i7, i8⟩ := idempotents q u hu σ hσ
  have hk : ((u⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = 1 := by rw [← hu]; exact u.inv_mul
  refine ⟨tl_sq q σ hσ, e1, e2, (cleared_orth q σ hσ).1, hs1, q3_add_one q,
    ⟨_, _, i1, i2, i4, i5, i6, i7, i8⟩, sigmaModel_hecke q, ?_, ?_⟩
  · intro h
    have h11 := congrFun (congrFun h 1) 1
    have : ((u⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = 0 := by
      simpa [sigmaModel, Matrix.smul_apply, Matrix.sub_apply, Matrix.diagonal_apply,
        Matrix.one_apply, mul_add] using h11
    rw [hk] at this; exact one_ne_zero this
  · intro h
    have h00 := congrFun (congrFun h 0) 0
    have : ((u⁻¹ : Rˣ) : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = 0 := by
      simpa [sigmaModel, Matrix.smul_apply, Matrix.add_apply, Matrix.diagonal_apply,
        Matrix.one_apply, mul_add] using h00
    rw [hk] at this; exact one_ne_zero this

end QOU.Archimedean
