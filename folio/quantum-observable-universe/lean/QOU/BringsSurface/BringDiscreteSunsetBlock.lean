import QOU.BringsSurface.BringFosterSunsetOperator
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Data.Matrix.Basic

/-!
# The discrete sunset on the Bring map graph: the whole block

Owner ruling 2026-12-11 ("Formalise now"), block `prop:bring-discrete-sunset`. Parts (i), (ii),
(iv) are in `BringDiscreteSunset.lean` and parts (v), (vi) in `BringFosterSunsetOperator.lean`,
all by `decide +kernel` on the integer matrices of the graph. This module adds what those files
leave out, and states the block as one theorem.

* `allowed_triples_nonzero` — part (iii): among the unordered triples of **nontrivial** types,
  exactly `26` are allowed by the selection rule, and the partial sunset is nonzero on all of
  them except `std⁺ ⊗ std⁺ ⊗ [3,2]⁺` (`25` nonzero).
* `sunset_not_polynomial_in_laplacian`, `bubble_not_polynomial_in_laplacian` — part (v): the
  sunset operator `G ∘ G ∘ G` and the bubble `G ∘ G` are `S₅ × C₂`-invariant
  (`sunset_equivariant`) but are **not** polynomials in `Δ`: any `p(Δ)` is the same scalar
  `p(2)` on `[3,2]⁺` and on `[3,1,1]⁻`, while the sunset and the bubble take different values
  there. This is the precise content of "polynomials in `Δ` cannot separate the two types".
* `discrete_sunset_block` — the conjunction of (i)–(vi).

Not formalised: the dimension counts `7` (commutant) and `6` (span of the powers of `Δ`) that
the statement quotes to explain (v); they are read off the seven multiplicity-one types and the
six distinct eigenvalues, and are not needed for the non-membership above.
-/

namespace QOU.Brings.DiscreteSunsetBlock

open QOU.Brings.DiscreteSunset QOU.Brings.FosterSunset QOU.Brings.TripleSelection Polynomial

set_option maxRecDepth 100000

/-! ## Part (iii) -/

/-- Unordered triples `a ≤ b ≤ c` of the six nontrivial types (indices `1, …, 6` of `qOf`). -/
def nontrivTriples : List (Fin 7 × Fin 7 × Fin 7) :=
  ((List.finRange 7).filter (· ≠ 0)).flatMap fun a =>
    ((List.finRange 7).filter fun b => a ≤ b).flatMap fun b =>
      ((List.finRange 7).filter fun c => b ≤ c).map fun c => (a, b, c)

/-- Whether a typed triple is allowed by the selection rule. -/
def allowedT (t : Fin 7 × Fin 7 × Fin 7) : Bool :=
  allowedParity (ty t.1) (ty t.2.1) (ty t.2.2) (par t.1) (par t.2.1) (par t.2.2)

/-- **Part (iii).** `26` unordered allowed triples of nontrivial types; the partial sunset is `0`
on `std⁺ ⊗ std⁺ ⊗ [3,2]⁺` only, and nonzero on the other `25`. -/
theorem allowed_triples_nonzero :
    (nontrivTriples.filter allowedT).length = 26 ∧
      (nontrivTriples.filter fun t => allowedT t && cube t.1 t.2.1 t.2.2 == 0) = [(1, 1, 3)] ∧
      (nontrivTriples.filter fun t => allowedT t && cube t.1 t.2.1 t.2.2 != 0).length = 25 := by
  decide +kernel

/-! ## Part (v): not a polynomial in the Laplacian -/

/-- A list-of-rows integer matrix as a rational `30 × 30` matrix. -/
def toMat (M : List (List ℤ)) : Matrix (Fin 30) (Fin 30) ℤ := Matrix.of fun i j => entry M i j

/-- The sunset and bubble operators commute with the generators `S`, `A` and the reflection
`c`: they are `S₅ × C₂`-invariant kernels. -/
theorem sunset_equivariant :
    ofFn (fun i j => entry sunsetOpInt (aS i) (aS j)) = sunsetOpInt ∧
      ofFn (fun i j => entry sunsetOpInt (aA i) (aA j)) = sunsetOpInt ∧
      ofFn (fun i j => entry sunsetOpInt (aC i) (aC j)) = sunsetOpInt ∧
      ofFn (fun i j => entry bubbleOpInt (aS i) (aS j)) = bubbleOpInt ∧
      ofFn (fun i j => entry bubbleOpInt (aA i) (aA j)) = bubbleOpInt ∧
      ofFn (fun i j => entry bubbleOpInt (aC i) (aC j)) = bubbleOpInt := by
  decide +kernel

theorem lap_P3 : toMat lapM * toMat qS32 = (2 : ℤ) • toMat qS32 := by decide +kernel
theorem lap_P6 : toMat lapM * toMat qS311 = (2 : ℤ) • toMat qS311 := by decide +kernel
theorem sun_P3 : toMat sunsetOpInt * toMat qS32 = muS 3 • toMat qS32 := by decide +kernel
theorem sun_P6 : toMat sunsetOpInt * toMat qS311 = muS 6 • toMat qS311 := by decide +kernel
theorem bub_P3 : toMat bubbleOpInt * toMat qS32 = muB 3 • toMat qS32 := by decide +kernel
theorem bub_P6 : toMat bubbleOpInt * toMat qS311 = muB 6 • toMat qS311 := by decide +kernel
theorem P3_ne : toMat qS32 ≠ 0 := by decide +kernel
theorem P6_ne : toMat qS311 ≠ 0 := by decide +kernel

/-- Rational version of a matrix. -/
def qMat (M : List (List ℤ)) : Matrix (Fin 30) (Fin 30) ℚ := (toMat M).map (Int.castRingHom ℚ)

theorem qMat_mul_eigen {M P : List (List ℤ)} {c : ℤ} (h : toMat M * toMat P = c • toMat P) :
    qMat M * qMat P = (c : ℚ) • qMat P := by
  have := congrArg (fun X => X.map (Int.castRingHom ℚ)) h
  simp only [Matrix.map_mul] at this
  rw [qMat, qMat, this]
  ext i j
  simp only [Matrix.map_apply, Matrix.smul_apply, smul_eq_mul, eq_intCast, Int.cast_mul]

theorem qMat_ne {P : List (List ℤ)} (h : toMat P ≠ 0) : qMat P ≠ 0 := by
  intro h0; apply h; ext i j
  have := congrFun (congrFun h0 i) j
  simpa [qMat, Matrix.map_apply] using this

/-- If `L P = c P` then `p(L) P = p(c) P` for every polynomial `p`. -/
theorem aeval_mul_eigen {n : Type*} [Fintype n] [DecidableEq n] (L P : Matrix n n ℚ) (c : ℚ)
    (h : L * P = c • P) (p : ℚ[X]) : aeval L p * P = p.eval c • P := by
  have hpow : ∀ m : ℕ, L ^ m * P = c ^ m • P := by
    intro m; induction m with
    | zero => simp
    | succ m ih => rw [pow_succ', mul_assoc, ih, Matrix.mul_smul, h, smul_smul, pow_succ', mul_comm]
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, add_mul, hp, hq, eval_add, add_smul]
  | monomial m a =>
    rw [aeval_monomial, eval_monomial, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
      Matrix.smul_mul, hpow, smul_smul]

/-- Two types with the same Laplace eigenvalue `2` cannot be told apart by any polynomial in
`Δ`; an operator with different scalars on them is not such a polynomial. -/
theorem not_poly_of_split {M : List (List ℤ)} {μ₃ μ₆ : ℤ} (h3 : toMat M * toMat qS32 = μ₃ • toMat qS32)
    (h6 : toMat M * toMat qS311 = μ₆ • toMat qS311) (hne : μ₃ ≠ μ₆) :
    ¬ ∃ p : ℚ[X], aeval (qMat lapM) p = qMat M := by
  rintro ⟨p, hp⟩
  have e3 := aeval_mul_eigen _ _ _ (qMat_mul_eigen lap_P3) p
  have e6 := aeval_mul_eigen _ _ _ (qMat_mul_eigen lap_P6) p
  rw [hp, qMat_mul_eigen h3] at e3
  rw [hp, qMat_mul_eigen h6] at e6
  have s3 : ((μ₃ : ℚ) - p.eval ((2 : ℤ) : ℚ)) • qMat qS32 = 0 := by rw [sub_smul, e3, sub_self]
  have s6 : ((μ₆ : ℚ) - p.eval ((2 : ℤ) : ℚ)) • qMat qS311 = 0 := by rw [sub_smul, e6, sub_self]
  rcases smul_eq_zero.mp s3 with a3 | a3
  · rcases smul_eq_zero.mp s6 with a6 | a6
    · apply hne; exact_mod_cast (sub_eq_zero.mp a3).trans (sub_eq_zero.mp a6).symm
    · exact qMat_ne P6_ne a6
  · exact qMat_ne P3_ne a3

/-- **The sunset operator is not a polynomial in the Laplacian.** -/
theorem sunset_not_polynomial_in_laplacian : ¬ ∃ p : ℚ[X], aeval (qMat lapM) p = qMat sunsetOpInt :=
  not_poly_of_split sun_P3 sun_P6 (by decide)

/-- **Nor is the bubble.** -/
theorem bubble_not_polynomial_in_laplacian : ¬ ∃ p : ℚ[X], aeval (qMat lapM) p = qMat bubbleOpInt :=
  not_poly_of_split bub_P3 bub_P6 (by decide)

/-- The sunset and bubble eigenvalues on the two types of the eigenvalue `2`, as rationals. -/
theorem split_values :
    (muS 3 : ℚ) / 50400 ^ 3 = 3816763 / 141120000 ∧ (muS 6 : ℚ) / 50400 ^ 3 = 160197851 / 5927040000 ∧
      (muB 3 : ℚ) / 50400 ^ 2 = 65501 / 705600 ∧ (muB 6 : ℚ) / 50400 ^ 2 = 2347 / 25200 := by
  rw [show muS 3 = 3462567393600 from rfl, show muS 6 = 3460273581600 from rfl,
    show muB 3 = 235803600 from rfl, show muB 6 = 236577600 from rfl]
  norm_num

/-! ## The block -/

/-- **`prop:bring-discrete-sunset`, parts (i)–(vi).** -/
theorem discrete_sunset_block :
    -- (i) typed decomposition and spectrum
    (∀ k : Fin 7, mulM lapM (qOf k) = smulM (lam k) (qOf k)) ∧
    (∀ k : Fin 7, traceM (qOf k) = 120 * QOU.Brings.HarmonicTypes.irr (ty k) 0) ∧
    -- Green function
    mulM lapM gInt = addM (eyeM 50400) (ofFn fun _ _ => -1680) ∧
    -- (ii) selection rule
    (∀ a b c : Fin 7, allowedParity (ty a) (ty b) (ty c) (par a) (par b) (par c) = false →
      cube a b c = 0) ∧
    -- (iii) necessary, not sufficient
    (allowedParity 2 2 4 false false false = true ∧ cube 1 1 3 = 0) ∧
    (nontrivTriples.filter fun t => allowedT t && cube t.1 t.2.1 t.2.2 != 0).length = 25 ∧
    -- (iv) the sunset
    (sunsetInt : ℚ) / 50400 ^ 3 = 18364201 / 22680000 ∧
    -- (v) sunset and bubble operators: scalars on types, split the eigenvalue 2, not in ℚ[Δ]
    (∀ k : Fin 7, mulM sunsetOpInt (qOf k) = smulM (muS k) (qOf k)) ∧
    (∀ k : Fin 7, mulM bubbleOpInt (qOf k) = smulM (muB k) (qOf k)) ∧
    (lam 3 = lam 6 ∧ par 3 ≠ par 6 ∧ muS 3 ≠ muS 6 ∧ muB 3 ≠ muB 6) ∧
    ((muS 3 : ℚ) / 50400 ^ 3 = 3816763 / 141120000 ∧
      (muS 6 : ℚ) / 50400 ^ 3 = 160197851 / 5927040000 ∧
      (muB 3 : ℚ) / 50400 ^ 2 = 65501 / 705600 ∧ (muB 6 : ℚ) / 50400 ^ 2 = 2347 / 25200) ∧
    (¬ ∃ p : ℚ[X], aeval (qMat lapM) p = qMat sunsetOpInt) ∧
    (¬ ∃ p : ℚ[X], aeval (qMat lapM) p = qMat bubbleOpInt) ∧
    -- (vi) Foster and Kirchhoff
    (∀ (i : Fin 30) (k : Fin 4), (resInt i (nbr i k) : ℚ) / 50400 = 29 / 60) ∧
    (fosterDartSumInt : ℚ) / (2 * 50400) = 29 ∧
    (kirchhoffInt : ℚ) / (2 * 50400) = 3761 / 14 :=
  ⟨laplacian_on_types, graph_spectrum, green_function, sunset_selection, allowed_but_zero,
    allowed_triples_nonzero.2.2, discrete_sunset, sunset_on_types, bubble_on_types,
    ⟨sunset_splits_two.1, sunset_splits_two.2.1, sunset_splits_two.2.2, bubble_splits_two.2⟩,
    split_values, sunset_not_polynomial_in_laplacian, bubble_not_polynomial_in_laplacian, foster_edge,
    foster_sum, kirchhoff_index⟩

end QOU.Brings.DiscreteSunsetBlock
