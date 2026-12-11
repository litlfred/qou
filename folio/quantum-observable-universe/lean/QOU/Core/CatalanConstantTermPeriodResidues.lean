/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.StagedSurrealLawvereCut
import MathlibExt.FormalLaurentResidue
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Choose.Central

/-!
# Algebraic Constant-Term (`CT_z`) Catalan Period Residues & Exponential `4^{-N}` `StagedCut` Tightening

This module formalizes over arbitrary commutative rings `[CommRing R]`, `ℕ`, and `ℚ` (`0 sorry`,
standard axioms only, `0` `Real.*`, `0` `Coev`, `0` `field_simp`) the algebraic constant-term /
residue presentation of QOU's Temperley–Lieb Catalan numbers and the resulting exponential `4^{-N}`
constructive `StagedCut` tightening for both `π` and the figure-eight hyperbolic volume `Vol(4_1)`.

## Mathematical Overview

1. **§1 Algebraic Residue, Constant Term, Formal Derivative, and Euler Operator (`[CommRing R]`):**
   On `LaurentPolynomial R` (`R[z, z⁻¹]` with `T k = z^k`), we define the `R`-linear functionals
   `constantTerm f = coeff_0(f)` and `algebraicResidue f = coeff_{-1}(f)` (bridging directly to
   `FormalLaurentResidue.fresidue`), together with the formal Laurent derivative
   `laurentDeriv` (`d/dz`) and homogeneous Euler derivation `eulerTheta` (`ϑ_z = z d/dz`).
   We prove the exactness laws `algebraicResidue (laurentDeriv f) = 0` (`Res_{z=0}(df) = 0`) and
   `constantTerm (eulerTheta f) = 0` (`CT_z(ϑ_z f) = 0`), plus the Leibniz rule `eulerTheta_mul`.

2. **§2 Combinatorial Catalan Walk Constant Terms & Weyl-Algebra (`Zeilberger`) Telescoping:**
   For the balanced walk Laurent polynomial `F_n(z) = z^{-n}(1 + z)^{2n}` and Catalan ballot walk
   `K_n(z) = z^{-n}(1 - z)(1 + z)^{2n}` over `[CommRing R]`:
   - `constantTerm_balancedWalk`: `CT_z(z^{-n}(1 + z)^{2n}) = (Nat.centralBinom n : R)`.
   - `eulerTheta_catalan_ballot_reduction`: applying `CT_z(ϑ_z(z^{-n}(1 + z)^{2n+1})) = 0` proves
     `((n : R) + 1) * CT_z(K_n) = CT_z(F_n)` purely by residue exactness, identifying
     `CT_z(z^{-n}(1 - z)(1 + z)^{2n}) = (catalan n : R)` (`C_n`, the Temperley–Lieb dimension
     `dim TL_n` from `BraidKnotOctonion/TemperleyLiebDimCatalan.lean`).
   - `zeilberger_centralBinom_coboundary`: proves the exact `LaurentPolynomial R` identity
     `C(n + 1) F_{n+1}(z) - C(2(2n + 1)) F_n(z) = ϑ_z(z^{-(n+1)}(z - 1)(1 + z)^{2n+1})`
     (and its formal-derivative twin `d/dz(...)` after multiplying by `z⁻¹`), deriving the
     hypergeometric recurrence `(n + 1) binom(2n+2, n+1) = 2(2n + 1) binom(2n, n)` purely from
     `Res_{z=0}(dG_n) = 0` over any `[CommRing R]`.

3. **§3 Honest `x = 1` vs `x = 1/2` Dichotomy & Exponential `4^{-N}` `StagedCut` Tightening (`ℚ`):**
   - Proves the two-sided central binomial sandwich `4^n ≤ (2n + 1) * binom(2n, n)` and
     `binom(2n, n) ≤ 4^n` directly from the recurrence.
   - Formalizes why the `x = 1` Catalan series `2 ∑ ((n+1) C_n) / (4^n (2n+1))` has slow algebraic
     decay (`piNewtonX1Term n ≥ 2 / (2n + 1)^2`), whereas evaluating on the **shared sixth-root
     Eisenstein chord `x = 1/2`** (`2 sin(π/6) = 1`, where `ln(2 sin(π/6)) = 0` kills the
     logarithmic boundary term in `∫_0^{1/2} (arcsin x / x) dx = (1/2) Cl_2(π/3)`) places **both**
     periods onto the **identical `16^{-n} (n + 1) C_n` Catalan constant-term kernel** at weights
     `1` and `2`:
       `π       = 3 ∑_{n ≥ 0} ((n + 1) C_n) / (16^n (2n + 1)^1)`,
       `Vol(4_1) = 2 ∑_{n ≥ 0} ((n + 1) C_n) / (16^n (2n + 1)^2)`.
   - Constructs `piCatalanStagedCut : StagedCut` and `vol41CatalanStagedCut : StagedCut` over `ℚ`
     (`0 Real.*`, `0 Coev`, rational field degree `algDegree N = 1` at every stage!) with certified
     monotone lower sums, antitone geometric-tail upper brackets, exponential `O(4^{-N})` width
     decay, `IsW2HyperbolicClass` membership for `vol41CatalanStagedCut`, and certified `< 10^{-80}`
     width at stage `N = 133` (`134` Catalan terms, vs `N ~ 10^{80}` for Kashaev's `O(ln N / N)`).
-/

namespace QOU.Core.CatalanConstantTermPeriodResidues

open scoped BigOperators
open LaurentPolynomial
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut
open FormalLaurentResidue

/-! ## §1 Algebraic Residue, Constant Term, Formal Derivative, and Euler Operator (`[CommRing R]`) -/

section AlgebraicResidueCalculus

variable {R : Type*} [CommRing R]

/-- Constant-term functional `CT_z(f) = coeff_0(f)` on `LaurentPolynomial R`. -/
def constantTerm (f : LaurentPolynomial R) : R :=
  laurentCoeff f 0

/-- Algebraic residue functional `Res_{z=0}(f dz) = coeff_{-1}(f)` on `LaurentPolynomial R`. -/
def algebraicResidue (f : LaurentPolynomial R) : R :=
  laurentCoeff f (-1)

/-- `constantTerm` packaged as an `R`-linear map `LaurentPolynomial R →ₗ[R] R`. -/
def constantTermLM : LaurentPolynomial R →ₗ[R] R where
  toFun := constantTerm
  map_add' f g := laurentCoeff_add f g 0
  map_smul' r f := by
    change (r • f).coeff 0 = r * f.coeff 0
    simp [smul_eq_mul]

/-- `algebraicResidue` packaged as an `R`-linear map `LaurentPolynomial R →ₗ[R] R`. -/
def algebraicResidueLM : LaurentPolynomial R →ₗ[R] R where
  toFun := algebraicResidue
  map_add' f g := laurentCoeff_add f g (-1)
  map_smul' r f := by
    change (r • f).coeff (-1) = r * f.coeff (-1)
    simp [smul_eq_mul]

/-- Exact agreement between `algebraicResidue` and `FormalLaurentResidue.fresidue`. -/
theorem algebraicResidue_eq_fresidue (f : LaurentPolynomial R) :
    algebraicResidue f = fresidue (laurentCoeff f) := rfl

@[simp]
theorem constantTerm_zero : constantTerm (0 : LaurentPolynomial R) = 0 := rfl

@[simp]
theorem constantTerm_add (f g : LaurentPolynomial R) :
    constantTerm (f + g) = constantTerm f + constantTerm g :=
  laurentCoeff_add f g 0

@[simp]
theorem constantTerm_sub (f g : LaurentPolynomial R) :
    constantTerm (f - g) = constantTerm f - constantTerm g :=
  laurentCoeff_sub f g 0

@[simp]
theorem constantTerm_C_mul (r : R) (f : LaurentPolynomial R) :
    constantTerm (C r * f) = r * constantTerm f :=
  laurentCoeff_C_mul r f 0

@[simp]
theorem constantTerm_C (r : R) : constantTerm (C r) = r := by
  simp [constantTerm, laurentCoeff_C]

@[simp]
theorem constantTerm_one : constantTerm (1 : LaurentPolynomial R) = 1 := by
  change constantTerm (C (1 : R)) = 1
  exact constantTerm_C 1

theorem constantTerm_T (d : ℤ) :
    constantTerm (T d : LaurentPolynomial R) = if d = 0 then 1 else 0 := by
  simp [constantTerm, laurentCoeff_T]

theorem constantTerm_sum {ι : Type*} (s : Finset ι) (f : ι → LaurentPolynomial R) :
    constantTerm (∑ i ∈ s, f i) = ∑ i ∈ s, constantTerm (f i) :=
  laurentCoeff_sum s f 0

@[simp]
theorem algebraicResidue_add (f g : LaurentPolynomial R) :
    algebraicResidue (f + g) = algebraicResidue f + algebraicResidue g :=
  laurentCoeff_add f g (-1)

@[simp]
theorem algebraicResidue_sub (f g : LaurentPolynomial R) :
    algebraicResidue (f - g) = algebraicResidue f - algebraicResidue g :=
  laurentCoeff_sub f g (-1)

@[simp]
theorem algebraicResidue_C_mul (r : R) (f : LaurentPolynomial R) :
    algebraicResidue (C r * f) = r * algebraicResidue f :=
  laurentCoeff_C_mul r f (-1)

/-- Residue-to-constant-term shift bridge: `Res_{z=0}(f) = CT_z(z f)`. -/
theorem algebraicResidue_eq_constantTerm_mul_T (f : LaurentPolynomial R) :
    algebraicResidue f = constantTerm (f * T 1) := by
  simp [algebraicResidue, constantTerm, laurentCoeff_mul_T]

/-- Constant-term-to-residue logarithmic-form bridge: `CT_z(f) = Res_{z=0}(z⁻¹ f)`. -/
theorem constantTerm_eq_algebraicResidue_mul_T_neg_one (f : LaurentPolynomial R) :
    constantTerm f = algebraicResidue (f * T (-1)) := by
  simp [algebraicResidue, constantTerm, laurentCoeff_mul_T]

/-- Homogeneous Euler operator `ϑ_z = z d/dz` on `LaurentPolynomial R`, acting by `z^k ↦ k z^k`. -/
noncomputable def eulerTheta (f : LaurentPolynomial R) : LaurentPolynomial R :=
  f.coeff.sum fun k c => C ((k : R) * c) * T k

/-- Formal Laurent derivative `d/dz` on `LaurentPolynomial R`, acting by `z^k ↦ k z^{k-1}`. -/
noncomputable def laurentDeriv (f : LaurentPolynomial R) : LaurentPolynomial R :=
  f.coeff.sum fun k c => C ((k : R) * c) * T (k - 1)

@[simp]
theorem eulerTheta_zero : eulerTheta (0 : LaurentPolynomial R) = 0 :=
  Finsupp.sum_zero_index

@[simp]
theorem laurentDeriv_zero : laurentDeriv (0 : LaurentPolynomial R) = 0 :=
  Finsupp.sum_zero_index

@[simp]
theorem eulerTheta_add (f g : LaurentPolynomial R) :
    eulerTheta (f + g) = eulerTheta f + eulerTheta g :=
  Finsupp.sum_add_index' (fun _ => by simp) (fun k c₁ c₂ => by rw [mul_add, map_add, add_mul])

@[simp]
theorem laurentDeriv_add (f g : LaurentPolynomial R) :
    laurentDeriv (f + g) = laurentDeriv f + laurentDeriv g :=
  Finsupp.sum_add_index' (fun _ => by simp) (fun k c₁ c₂ => by rw [mul_add, map_add, add_mul])

theorem eulerTheta_C_mul_T (r : R) (k : ℤ) :
    eulerTheta (C r * T k) = C ((k : R) * r) * T k := by
  rw [← single_eq_C_mul_T]
  exact Finsupp.sum_single_index (by simp)

theorem laurentDeriv_C_mul_T (r : R) (k : ℤ) :
    laurentDeriv (C r * T k) = C ((k : R) * r) * T (k - 1) := by
  rw [← single_eq_C_mul_T]
  exact Finsupp.sum_single_index (by simp)

@[simp]
theorem eulerTheta_T (k : ℤ) :
    eulerTheta (T k : LaurentPolynomial R) = C (k : R) * T k := by
  have h := eulerTheta_C_mul_T (1 : R) k
  rwa [map_one, one_mul, mul_one] at h

@[simp]
theorem eulerTheta_C (r : R) : eulerTheta (C r) = 0 := by
  have h := eulerTheta_C_mul_T r 0
  simpa using h

@[simp]
theorem eulerTheta_one : eulerTheta (1 : LaurentPolynomial R) = 0 := by
  change eulerTheta (C (1 : R)) = 0
  exact eulerTheta_C 1

@[simp]
theorem eulerTheta_C_mul (r : R) (f : LaurentPolynomial R) :
    eulerTheta (C r * f) = C r * eulerTheta f := by
  classical
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add g h ihg ihh => rw [mul_add, eulerTheta_add, eulerTheta_add, ihg, ihh, mul_add]
  | single k s =>
    rw [single_eq_C_mul_T, ← mul_assoc, ← C.map_mul, eulerTheta_C_mul_T, eulerTheta_C_mul_T,
      ← mul_assoc (C r), ← C.map_mul]
    congr 2
    ring

@[simp]
theorem eulerTheta_neg (f : LaurentPolynomial R) :
    eulerTheta (-f) = -eulerTheta f := by
  have h : -f = C (-1 : R) * f := by simp
  rw [h, eulerTheta_C_mul]
  simp

@[simp]
theorem eulerTheta_sub (f g : LaurentPolynomial R) :
    eulerTheta (f - g) = eulerTheta f - eulerTheta g := by
  rw [sub_eq_add_neg, eulerTheta_add, eulerTheta_neg, ← sub_eq_add_neg]

/-- Operator relation `ϑ_z(f) = (df/dz) · z` and `(df/dz) = ϑ_z(f) · z⁻¹`. -/
theorem eulerTheta_eq_laurentDeriv_mul_T (f : LaurentPolynomial R) :
    eulerTheta f = laurentDeriv f * T 1 := by
  classical
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add g h ihg ihh => rw [eulerTheta_add, laurentDeriv_add, add_mul, ihg, ihh]
  | single k s =>
    rw [single_eq_C_mul_T, eulerTheta_C_mul_T, laurentDeriv_C_mul_T, mul_assoc, ← T_add,
      sub_add_cancel]

theorem laurentDeriv_eq_eulerTheta_mul_T_neg_one (f : LaurentPolynomial R) :
    laurentDeriv f = eulerTheta f * T (-1) := by
  rw [eulerTheta_eq_laurentDeriv_mul_T, mul_assoc, ← T_add]
  simp

/-- Coefficient formula for `eulerTheta`: `coeff_m(ϑ_z f) = m * coeff_m(f)`. -/
theorem laurentCoeff_eulerTheta (f : LaurentPolynomial R) (m : ℤ) :
    laurentCoeff (eulerTheta f) m = (m : R) * laurentCoeff f m := by
  classical
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add g h ihg ihh =>
    rw [eulerTheta_add, laurentCoeff_add, laurentCoeff_add, ihg, ihh, mul_add]
  | single k s =>
    rw [single_eq_C_mul_T, eulerTheta_C_mul_T, laurentCoeff_C_mul_T, laurentCoeff_C_mul_T]
    split_ifs with hkm
    · subst hkm; rfl
    · simp

/-- Exact compatibility between `laurentDeriv` and `FormalLaurentResidue.fderiv`. -/
theorem laurentCoeff_laurentDeriv_eq_fderiv (f : LaurentPolynomial R) :
    laurentCoeff (laurentDeriv f) = FormalLaurentResidue.fderiv (laurentCoeff f) := by
  funext m
  rw [laurentDeriv_eq_eulerTheta_mul_T_neg_one, laurentCoeff_mul_T, sub_neg_eq_add,
    laurentCoeff_eulerTheta]
  simp only [FormalLaurentResidue.fderiv]
  rw [zsmul_eq_mul]

/-- **Vanishing Constant Term of an Euler Derivative (`CT_z(ϑ_z f) = 0`):**
Over any commutative ring `R`, `ϑ_z f` has zero constant term. -/
@[simp]
theorem constantTerm_eulerTheta_eq_zero (f : LaurentPolynomial R) :
    constantTerm (eulerTheta f) = 0 := by
  simp [constantTerm, laurentCoeff_eulerTheta]

/-- **Vanishing Algebraic Residue of an Exact Laurent Derivative (`Res_{z=0}(df) = 0`):**
Direct `LaurentPolynomial R` realization of `FormalLaurentResidue.fresidue_fderiv`. -/
@[simp]
theorem algebraicResidue_laurentDeriv_eq_zero (f : LaurentPolynomial R) :
    algebraicResidue (laurentDeriv f) = 0 := by
  rw [algebraicResidue_eq_fresidue, laurentCoeff_laurentDeriv_eq_fderiv]
  exact fresidue_fderiv (laurentCoeff f)

/-- **Leibniz Derivation Law for `eulerTheta` (`ϑ_z(f g) = (ϑ_z f) g + f (ϑ_z g)`):** -/
theorem eulerTheta_mul (f g : LaurentPolynomial R) :
    eulerTheta (f * g) = eulerTheta f * g + f * eulerTheta g := by
  classical
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add f₁ f₂ ih₁ ih₂ =>
    rw [add_mul, eulerTheta_add, eulerTheta_add, ih₁, ih₂]
    ring
  | single a r =>
    induction g using AddMonoidAlgebra.induction_linear with
    | zero => simp
    | add g₁ g₂ jh₁ jh₂ =>
      rw [mul_add, eulerTheta_add, eulerTheta_add, jh₁, jh₂]
      ring
    | single b s =>
      simp only [single_eq_C_mul_T]
      have hmul : C r * T a * (C s * T b) = C (r * s) * T (a + b) := by
        calc C r * T a * (C s * T b)
            = C r * (T a * C s) * T b := by ring
          _ = C r * (C s * T a) * T b := by rw [mul_comm (T a) (C s)]
          _ = (C r * C s) * (T a * T b) := by ring
          _ = C (r * s) * T (a + b) := by rw [← C.map_mul, ← T_add]
      have hl : C ((a : R) * r) * T a * (C s * T b) = C ((a : R) * r * s) * T (a + b) := by
        calc C ((a : R) * r) * T a * (C s * T b)
            = (C ((a : R) * r) * C s) * (T a * T b) := by ring
          _ = C ((a : R) * r * s) * T (a + b) := by rw [← C.map_mul, ← T_add]
      have hr : C r * T a * (C ((b : R) * s) * T b) = C (r * ((b : R) * s)) * T (a + b) := by
        calc C r * T a * (C ((b : R) * s) * T b)
            = (C r * C ((b : R) * s)) * (T a * T b) := by ring
          _ = C (r * ((b : R) * s)) * T (a + b) := by rw [← C.map_mul, ← T_add]
      rw [hmul, eulerTheta_C_mul_T, eulerTheta_C_mul_T, eulerTheta_C_mul_T, hl, hr,
        ← add_mul, ← C.map_add]
      congr 2
      push_cast
      ring

/-- Power chain rule for `eulerTheta`: `ϑ_z(f^{m+1}) = (m + 1) f^m ϑ_z(f)`. -/
theorem eulerTheta_pow_succ (f : LaurentPolynomial R) (m : ℕ) :
    eulerTheta (f ^ (m + 1)) = C ((m + 1 : ℕ) : R) * f ^ m * eulerTheta f := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ f (m + 1), eulerTheta_mul, ih]
    have hcast : C ((m + 2 : ℕ) : R) = C ((m + 1 : ℕ) : R) + 1 := by
      rw [← C.map_one, ← C.map_add]
      congr 1
      push_cast
      ring
    rw [hcast]
    ring

end AlgebraicResidueCalculus

/-! ## §2 Combinatorial Catalan Walk Constant Terms & Zeilberger Creative Telescoping -/

section CatalanWalkResidues

variable {R : Type*} [CommRing R]

/-- Balanced `2n`-step random-walk Laurent polynomial `F_n(z) = z^{-n}(1 + z)^{2n}`. -/
noncomputable def balancedWalk (n : ℕ) : LaurentPolynomial R :=
  T (-(n : ℤ)) * (1 + T 1) ^ (2 * n)

/-- Catalan ballot-walk Laurent polynomial `K_n(z) = z^{-n}(1 - z)(1 + z)^{2n}`. -/
noncomputable def catalanWalk (n : ℕ) : LaurentPolynomial R :=
  T (-(n : ℤ)) * (1 - T 1) * (1 + T 1) ^ (2 * n)

/-- Odd-step companion `U_n(z) = z^{-n}(1 + z)^{2n+1}` used for Euler creative telescoping. -/
noncomputable def oddWalkUpper (n : ℕ) : LaurentPolynomial R :=
  T (-(n : ℤ)) * (1 + T 1) ^ (2 * n + 1)

/-- Shifted odd-step companion `V_n(z) = z^{-(n+1)}(1 + z)^{2n+1}`. -/
noncomputable def oddWalkLower (n : ℕ) : LaurentPolynomial R :=
  T (-((n + 1 : ℕ) : ℤ)) * (1 + T 1) ^ (2 * n + 1)

/-- **Zeilberger Creative-Telescoping Certificate (`zeilbergerCert`):**
`G_n(z) = U_n(z) - V_n(z) = z^{-(n+1)}(z - 1)(1 + z)^{2n+1} ∈ R[z, z⁻¹]`. -/
noncomputable def zeilbergerCert (n : ℕ) : LaurentPolynomial R :=
  oddWalkUpper n - oddWalkLower n

theorem zeilbergerCert_factored (n : ℕ) :
    (zeilbergerCert n : LaurentPolynomial R) =
      T (-((n + 1 : ℕ) : ℤ)) * (T 1 - 1) * (1 + T 1) ^ (2 * n + 1) := by
  unfold zeilbergerCert oddWalkUpper oddWalkLower
  have hT : (T (-((n + 1 : ℕ) : ℤ)) : LaurentPolynomial R) * T 1 = T (-(n : ℤ)) := by
    rw [← T_add]
    congr 1
    omega
  rw [← hT]
  ring

/-- Exact binomial expansion of `(1 + T 1)^m` in `LaurentPolynomial R`. -/
theorem one_add_T_pow_eq_sum (m : ℕ) :
    ((1 + T 1 : LaurentPolynomial R) ^ m) =
      ∑ k ∈ Finset.range (m + 1), C (m.choose k : R) * T (k : ℤ) := by
  have hTpow : ∀ k : ℕ, (T 1 : LaurentPolynomial R) ^ k = T (k : ℤ) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ih, ← T_add]
      push_cast
      rfl
  rw [add_comm, add_pow]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [one_pow, mul_one, hTpow k]
  change T (k : ℤ) * C (m.choose k : R) = C (m.choose k : R) * T (k : ℤ)
  exact mul_comm _ _

/-- **Balanced Walk Constant-Term Theorem (`constantTerm_balancedWalk`):**
Over any commutative ring `R`, `CT_z(z^{-n}(1 + z)^{2n}) = binom(2n, n)`. -/
theorem constantTerm_balancedWalk (n : ℕ) :
    constantTerm (balancedWalk n : LaurentPolynomial R) = (Nat.centralBinom n : R) := by
  unfold balancedWalk
  rw [one_add_T_pow_eq_sum (2 * n), Finset.mul_sum, constantTerm_sum]
  have hterm : ∀ k ∈ Finset.range (2 * n + 1),
      constantTerm ((T (-(n : ℤ)) : LaurentPolynomial R) * (C ((2 * n).choose k : R) * T (k : ℤ))) =
        if k = n then ((2 * n).choose n : R) else 0 := by
    intro k _
    have hmul : (T (-(n : ℤ)) : LaurentPolynomial R) * (C ((2 * n).choose k : R) * T (k : ℤ)) =
        C ((2 * n).choose k : R) * T (-(n : ℤ) + (k : ℤ)) := by
      calc T (-(n : ℤ)) * (C ((2 * n).choose k : R) * T (k : ℤ))
          = C ((2 * n).choose k : R) * (T (-(n : ℤ)) * T (k : ℤ)) := by ring
        _ = C ((2 * n).choose k : R) * T (-(n : ℤ) + (k : ℤ)) := by rw [← T_add]
    rw [hmul, constantTerm_C_mul, constantTerm_T]
    split_ifs with h1 h2 h2
    · subst h2; simp
    · omega
    · omega
    · simp
  rw [Finset.sum_congr rfl hterm]
  have hn_mem : n ∈ Finset.range (2 * n + 1) := Finset.mem_range.mpr (by omega)
  rw [Finset.sum_ite_eq' (Finset.range (2 * n + 1)) n (fun _ => ((2 * n).choose n : R)),
    if_pos hn_mem, Nat.centralBinom_eq_two_mul_choose]

/-- **Euler Ballot Reduction (`eulerTheta_oddWalkUpper_ballot`):**
`ϑ_z(z^{-n}(1 + z)^{2n+1}) = (n + 1) z F_n(z) - n F_n(z)`. -/
theorem eulerTheta_oddWalkUpper_ballot (n : ℕ) :
    eulerTheta (oddWalkUpper n : LaurentPolynomial R) =
      C ((n : R) + 1) * (balancedWalk n * T 1) - C (n : R) * balancedWalk n := by
  unfold oddWalkUpper balancedWalk
  rw [eulerTheta_mul, eulerTheta_T, eulerTheta_pow_succ (1 + T 1) (2 * n)]
  have h1 : eulerTheta (1 + T 1 : LaurentPolynomial R) = T 1 := by simp
  rw [h1]
  have hCneg : (C ((-(n : ℤ) : ℤ) : R) : LaurentPolynomial R) = -C (n : R) := by
    rw [Int.cast_neg, Int.cast_natCast, map_neg]
  have hC2n1 : (C ((2 * n + 1 : ℕ) : R) : LaurentPolynomial R) =
      C (n : R) + C ((n : R) + 1) := by
    rw [← C.map_add]
    congr 1
    push_cast
    ring
  rw [hCneg, hC2n1, pow_succ (1 + T 1 : LaurentPolynomial R) (2 * n)]
  ring

/-- **Residue Proof of Ballot Constant-Term Identity (`succ_mul_constantTerm_catalanWalk`):**
Purely from `CT_z(ϑ_z U_n) = 0`, `(n + 1) · CT_z(K_n) = CT_z(F_n)` over any `[CommRing R]`. -/
theorem succ_mul_constantTerm_catalanWalk (n : ℕ) :
    ((n : R) + 1) * constantTerm (catalanWalk n : LaurentPolynomial R) =
      constantTerm (balancedWalk n : LaurentPolynomial R) := by
  have hzero : constantTerm (eulerTheta (oddWalkUpper n : LaurentPolynomial R)) = 0 :=
    constantTerm_eulerTheta_eq_zero _
  rw [eulerTheta_oddWalkUpper_ballot, constantTerm_sub, constantTerm_C_mul,
    constantTerm_C_mul] at hzero
  have hK : (catalanWalk n : LaurentPolynomial R) = balancedWalk n - balancedWalk n * T 1 := by
    unfold catalanWalk balancedWalk
    ring
  rw [hK, constantTerm_sub]
  linear_combination -hzero

/-- **Residue Proof of Integrality `(n + 1) ∣ binom(2n, n)` & `(n + 1) * catalan n = binom(2n, n)`:**
Because `constantTerm (catalanWalk n : LaurentPolynomial ℤ)` is an integer satisfying
`(n + 1) * CT_z(K_n) = binom(2n, n)`, `(n + 1)` divides `binom(2n, n)` in `ℕ`, hence
`(n + 1) * catalan n = n.centralBinom`. -/
theorem succ_mul_catalan_eq_centralBinom_via_residue (n : ℕ) :
    (n + 1) * catalan n = Nat.centralBinom n := by
  have hZ : ((n + 1 : ℕ) : ℤ) * constantTerm (catalanWalk n : LaurentPolynomial ℤ) =
      (Nat.centralBinom n : ℤ) := by
    simpa [Nat.cast_add, Nat.cast_one] using
      (succ_mul_constantTerm_catalanWalk (R := ℤ) n).trans (constantTerm_balancedWalk (R := ℤ) n)
  have hdvdZ : ((n + 1 : ℕ) : ℤ) ∣ (Nat.centralBinom n : ℤ) :=
    ⟨constantTerm (catalanWalk n : LaurentPolynomial ℤ), hZ.symm⟩
  have hdvd : (n + 1) ∣ Nat.centralBinom n := Int.ofNat_dvd.mp hdvdZ
  rw [catalan_eq_centralBinom_div]
  exact Nat.mul_div_cancel' hdvd

/-- **Catalan Walk Constant-Term Theorem (`constantTerm_catalanWalk`):**
Over any `[CommRing R]`, `CT_z(z^{-n}(1 - z)(1 + z)^{2n}) = (catalan n : R)`, identifying the
period numerator directly with QOU's Temperley–Lieb algebra dimension `catalan n`. -/
theorem constantTerm_catalanWalk (n : ℕ) :
    constantTerm (catalanWalk n : LaurentPolynomial R) = (catalan n : R) := by
  have hZ : ((n : ℤ) + 1) * constantTerm (catalanWalk n : LaurentPolynomial ℤ) =
      ((n : ℤ) + 1) * (catalan n : ℤ) := by
    rw [succ_mul_constantTerm_catalanWalk n, constantTerm_balancedWalk n]
    exact_mod_cast (succ_mul_catalan_eq_centralBinom_via_residue n).symm
  have hZ_eq : constantTerm (catalanWalk n : LaurentPolynomial ℤ) = (catalan n : ℤ) :=
    mul_left_cancel₀ (by positivity : ((n : ℤ) + 1) ≠ 0) hZ
  -- Expand `catalanWalk n` as integer-cast constant term via `constantTerm_balancedWalk` at `R`:
  have hR_shift : constantTerm ((balancedWalk n : LaurentPolynomial R) * T 1) =
      if n = 0 then 0 else ((2 * n).choose (n - 1) : R) := by
    unfold balancedWalk
    rw [one_add_T_pow_eq_sum (2 * n), Finset.mul_sum, Finset.sum_mul, constantTerm_sum]
    by_cases hn : n = 0
    · subst hn
      simp [constantTerm_T]
    · rw [if_neg hn]
      have hterm : ∀ k ∈ Finset.range (2 * n + 1),
          constantTerm (((T (-(n : ℤ)) : LaurentPolynomial R) *
              (C ((2 * n).choose k : R) * T (k : ℤ))) * T 1) =
            if k = n - 1 then ((2 * n).choose (n - 1) : R) else 0 := by
        intro k _
        have hmul : ((T (-(n : ℤ)) : LaurentPolynomial R) *
              (C ((2 * n).choose k : R) * T (k : ℤ))) * T 1 =
            C ((2 * n).choose k : R) * T (-(n : ℤ) + (k : ℤ) + 1) := by
          calc ((T (-(n : ℤ)) * (C ((2 * n).choose k : R) * T (k : ℤ))) * T 1)
              = C ((2 * n).choose k : R) * ((T (-(n : ℤ)) * T (k : ℤ)) * T 1) := by ring
            _ = C ((2 * n).choose k : R) * T (-(n : ℤ) + (k : ℤ) + 1) := by
              rw [← T_add, ← T_add]
        rw [hmul, constantTerm_C_mul, constantTerm_T]
        split_ifs with h1 h2 h2
        · subst h2; simp
        · omega
        · omega
        · simp
      rw [Finset.sum_congr rfl hterm]
      have hmem : n - 1 ∈ Finset.range (2 * n + 1) := Finset.mem_range.mpr (by omega)
      rw [Finset.sum_ite_eq' (Finset.range (2 * n + 1)) (n - 1)
        (fun _ => ((2 * n).choose (n - 1) : R)), if_pos hmem]
  have hK : (catalanWalk n : LaurentPolynomial R) = balancedWalk n - balancedWalk n * T 1 := by
    unfold catalanWalk balancedWalk; ring
  have hKZ : (catalanWalk n : LaurentPolynomial ℤ) = balancedWalk n - balancedWalk n * T 1 := by
    unfold catalanWalk balancedWalk; ring
  -- Notice the R-expression is the canonical `Int.cast` image of the `ℤ` constant term!
  rw [hK, constantTerm_sub, constantTerm_balancedWalk, hR_shift]
  have hZ_eval : constantTerm (catalanWalk n : LaurentPolynomial ℤ) =
      (Nat.centralBinom n : ℤ) - (if n = 0 then 0 else ((2 * n).choose (n - 1) : ℤ)) := by
    rw [hKZ, constantTerm_sub, constantTerm_balancedWalk]
    congr 1
    -- Repeat shift evaluation at `R = ℤ`:
    unfold balancedWalk
    rw [one_add_T_pow_eq_sum (2 * n), Finset.mul_sum, Finset.sum_mul, constantTerm_sum]
    by_cases hn : n = 0
    · subst hn; simp [constantTerm_T]
    · rw [if_neg hn]
      have hterm : ∀ k ∈ Finset.range (2 * n + 1),
          constantTerm (((T (-(n : ℤ)) : LaurentPolynomial ℤ) *
              (C ((2 * n).choose k : ℤ) * T (k : ℤ))) * T 1) =
            if k = n - 1 then ((2 * n).choose (n - 1) : ℤ) else 0 := by
        intro k _
        have hmul : ((T (-(n : ℤ)) : LaurentPolynomial ℤ) *
              (C ((2 * n).choose k : ℤ) * T (k : ℤ))) * T 1 =
            C ((2 * n).choose k : ℤ) * T (-(n : ℤ) + (k : ℤ) + 1) := by
          calc ((T (-(n : ℤ)) * (C ((2 * n).choose k : ℤ) * T (k : ℤ))) * T 1)
              = C ((2 * n).choose k : ℤ) * ((T (-(n : ℤ)) * T (k : ℤ)) * T 1) := by ring
            _ = C ((2 * n).choose k : ℤ) * T (-(n : ℤ) + (k : ℤ) + 1) := by
              rw [← T_add, ← T_add]
        rw [hmul, constantTerm_C_mul, constantTerm_T]
        split_ifs with h1 h2 h2
        · subst h2; simp
        · omega
        · omega
        · simp
      rw [Finset.sum_congr rfl hterm]
      have hmem : n - 1 ∈ Finset.range (2 * n + 1) := Finset.mem_range.mpr (by omega)
      rw [Finset.sum_ite_eq' (Finset.range (2 * n + 1)) (n - 1)
        (fun _ => ((2 * n).choose (n - 1) : ℤ)), if_pos hmem]
  have hcast_eq : (catalan n : R) = ((catalan n : ℤ) : R) := by simp
  rw [hcast_eq, ← hZ_eq, hZ_eval]
  split_ifs <;> push_cast <;> rfl

/-- **Weyl-Algebra / Zeilberger Creative-Telescoping Coboundary (`zeilberger_centralBinom_coboundary`):**
Exact polynomial identity in `LaurentPolynomial R` over **any `[CommRing R]`** (`0` division):
`(n + 1) F_{n+1}(z) - 2(2n + 1) F_n(z) = ϑ_z(z^{-(n+1)}(z - 1)(1 + z)^{2n+1})`. -/
theorem zeilberger_centralBinom_coboundary (n : ℕ) :
    C ((n : R) + 1) * (balancedWalk (n + 1) : LaurentPolynomial R) -
        C (2 * (2 * (n : R) + 1)) * (balancedWalk n : LaurentPolynomial R) =
      eulerTheta (zeilbergerCert n : LaurentPolynomial R) := by
  unfold zeilbergerCert
  rw [eulerTheta_sub, eulerTheta_oddWalkUpper_ballot]
  -- Compute `eulerTheta (oddWalkLower n)`
  have hlow : eulerTheta (oddWalkLower n : LaurentPolynomial R) =
      -C ((n : R) + 1) * oddWalkLower n + C (2 * (n : R) + 1) * balancedWalk n := by
    unfold oddWalkLower balancedWalk
    rw [eulerTheta_mul, eulerTheta_T, eulerTheta_pow_succ (1 + T 1) (2 * n)]
    have h1 : eulerTheta (1 + T 1 : LaurentPolynomial R) = T 1 := by simp
    rw [h1]
    have hCneg : (C (@Int.cast R _ (-((n + 1 : ℕ) : ℤ))) : LaurentPolynomial R) =
        -C ((n : R) + 1) := by
      rw [Int.cast_neg, Int.cast_natCast, map_neg]
      congr 1
      push_cast
      rfl
    have hC2n1 : (C ((2 * n + 1 : ℕ) : R) : LaurentPolynomial R) = C (2 * (n : R) + 1) := by
      congr 1
      push_cast
      ring
    have hTshift : (T (-((n + 1 : ℕ) : ℤ)) : LaurentPolynomial R) * T 1 = T (-(n : ℤ)) := by
      rw [← T_add]
      congr 1
      omega
    rw [hCneg, hC2n1]
    calc -C ((n : R) + 1) * T (-((n + 1 : ℕ) : ℤ)) * (1 + T 1) ^ (2 * n + 1) +
          T (-((n + 1 : ℕ) : ℤ)) * (C (2 * (n : R) + 1) * (1 + T 1) ^ (2 * n) * T 1)
        = -C ((n : R) + 1) * (T (-((n + 1 : ℕ) : ℤ)) * (1 + T 1) ^ (2 * n + 1)) +
            C (2 * (n : R) + 1) * ((T (-((n + 1 : ℕ) : ℤ)) * T 1) * (1 + T 1) ^ (2 * n)) := by
          ring
      _ = -C ((n : R) + 1) * (T (-((n + 1 : ℕ) : ℤ)) * (1 + T 1) ^ (2 * n + 1)) +
            C (2 * (n : R) + 1) * (T (-(n : ℤ)) * (1 + T 1) ^ (2 * n)) := by rw [hTshift]
  rw [hlow]
  -- Relate `balancedWalk n * T 1 = oddWalkUpper n - balancedWalk n` and `oddWalkUpper n + oddWalkLower n = balancedWalk (n + 1)`
  have hU_rel : (balancedWalk n : LaurentPolynomial R) * T 1 = oddWalkUpper n - balancedWalk n := by
    unfold oddWalkUpper balancedWalk
    rw [pow_succ]
    ring
  have hUV_sum : (oddWalkUpper n : LaurentPolynomial R) + oddWalkLower n = balancedWalk (n + 1) := by
    unfold oddWalkUpper oddWalkLower balancedWalk
    have hTshift : (T (-((n + 1 : ℕ) : ℤ)) : LaurentPolynomial R) * T 1 = T (-(n : ℤ)) := by
      rw [← T_add]
      congr 1
      omega
    have hexp : 2 * (n + 1) = (2 * n + 1) + 1 := by omega
    rw [hexp, pow_succ, ← hTshift]
    ring
  have hC1 : (C (2 * (2 * (n : R) + 1)) : LaurentPolynomial R) =
      C ((n : R) + 1) + C (n : R) + C (2 * (n : R) + 1) := by
    rw [← C.map_add, ← C.map_add]
    congr 1
    ring
  rw [hU_rel, ← hUV_sum, hC1]
  ring

/-- **Exact Laurent-Derivative Residue Form of the Zeilberger Certificate:**
`(n + 1) z⁻¹ F_{n+1}(z) - 2(2n + 1) z⁻¹ F_n(z) = d/dz(zeilbergerCert n)`. -/
theorem zeilberger_centralBinom_laurentDeriv (n : ℕ) :
    C ((n : R) + 1) * ((balancedWalk (n + 1) : LaurentPolynomial R) * T (-1)) -
        C (2 * (2 * (n : R) + 1)) * ((balancedWalk n : LaurentPolynomial R) * T (-1)) =
      laurentDeriv (zeilbergerCert n : LaurentPolynomial R) := by
  rw [laurentDeriv_eq_eulerTheta_mul_T_neg_one, ← zeilberger_centralBinom_coboundary n]
  ring

/-- **Residue Proof of the Hypergeometric Central-Binomial Recurrence:**
Applying `algebraicResidue` (`Res_{z=0}(df) = 0`) to `zeilberger_centralBinom_laurentDeriv` derives
`((n : R) + 1) * binom(2n + 2, n + 1) = 2(2n + 1) * binom(2n, n)` over any `[CommRing R]`. -/
theorem centralBinom_recurrence_via_algebraicResidue (n : ℕ) :
    ((n : R) + 1) * (Nat.centralBinom (n + 1) : R) =
      2 * (2 * (n : R) + 1) * (Nat.centralBinom n : R) := by
  have hres := congrArg algebraicResidue
    (zeilberger_centralBinom_laurentDeriv (R := R) n)
  rw [algebraicResidue_laurentDeriv_eq_zero, algebraicResidue_sub,
    algebraicResidue_C_mul, algebraicResidue_C_mul,
    ← constantTerm_eq_algebraicResidue_mul_T_neg_one,
    ← constantTerm_eq_algebraicResidue_mul_T_neg_one,
    constantTerm_balancedWalk, constantTerm_balancedWalk] at hres
  linear_combination hres

end CatalanWalkResidues

/-! ## §3 Exponential `4^{-N}` `StagedCut` Tightening for `π` and `Vol(4_1)` over `ℚ` (`0 Real.*`, `0 Coev`) -/

section CatalanPeriodStagedCuts

/-- **Recurrence-Driven Upper Bound (`centralBinom_le_four_pow_via_residue`):**
`binom(2n, n) ≤ 4^n` for every `n : ℕ`, proved directly from the Zeilberger residue recurrence. -/
theorem centralBinom_le_four_pow_via_residue (n : ℕ) : Nat.centralBinom n ≤ 4 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hrec : (n + 1) * Nat.centralBinom (n + 1) = 2 * (2 * n + 1) * Nat.centralBinom n := by
      have hZ := centralBinom_recurrence_via_algebraicResidue (R := ℤ) n
      exact_mod_cast hZ
    have hstep : (n + 1) * Nat.centralBinom (n + 1) ≤ (n + 1) * 4 ^ (n + 1) := by
      rw [hrec]
      calc 2 * (2 * n + 1) * Nat.centralBinom n
          ≤ (4 * n + 4) * 4 ^ n := Nat.mul_le_mul (by omega) ih
        _ = (n + 1) * 4 ^ (n + 1) := by ring
    exact Nat.le_of_mul_le_mul_left hstep (Nat.succ_pos n)

/-- Recurrence-driven upper bound `(n + 1) * catalan n = centralBinom n ≤ 4 ^ n` in `ℕ`. -/
theorem succ_mul_catalan_le_four_pow (n : ℕ) : (n + 1) * catalan n ≤ 4 ^ n := by
  rw [succ_mul_catalan_eq_centralBinom_via_residue]
  exact centralBinom_le_four_pow_via_residue n

/-- **Recurrence-Driven Lower Sandwich (`four_pow_le_odd_mul_centralBinom`):**
`4^n ≤ (2n + 1) * binom(2n, n)` for every `n : ℕ`, proved directly from the Zeilberger recurrence. -/
theorem four_pow_le_odd_mul_centralBinom (n : ℕ) :
    4 ^ n ≤ (2 * n + 1) * Nat.centralBinom n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hrec : (n + 1) * Nat.centralBinom (n + 1) = 2 * (2 * n + 1) * Nat.centralBinom n := by
      have hZ := centralBinom_recurrence_via_algebraicResidue (R := ℤ) n
      exact_mod_cast hZ
    have hstep : (n + 1) * 4 ^ (n + 1) ≤ (n + 1) * ((2 * (n + 1) + 1) * Nat.centralBinom (n + 1)) := by
      have hrhs : (n + 1) * ((2 * (n + 1) + 1) * Nat.centralBinom (n + 1)) =
          2 * (2 * n + 3) * ((2 * n + 1) * Nat.centralBinom n) := by
        calc (n + 1) * ((2 * (n + 1) + 1) * Nat.centralBinom (n + 1))
            = (2 * n + 3) * ((n + 1) * Nat.centralBinom (n + 1)) := by ring
          _ = (2 * n + 3) * (2 * (2 * n + 1) * Nat.centralBinom n) := by rw [hrec]
          _ = 2 * (2 * n + 3) * ((2 * n + 1) * Nat.centralBinom n) := by ring
      rw [hrhs]
      calc (n + 1) * 4 ^ (n + 1)
          = (4 * n + 4) * 4 ^ n := by ring
        _ ≤ (4 * n + 6) * ((2 * n + 1) * Nat.centralBinom n) :=
            Nat.mul_le_mul (by omega) ih
        _ = 2 * (2 * n + 3) * ((2 * n + 1) * Nat.centralBinom n) := by ring
    exact Nat.le_of_mul_le_mul_left hstep (Nat.succ_pos n)

/-- Term of Newton's `x = 1` Catalan series `2 * ((n + 1) * C_n) / (4^n * (2n + 1))`. -/
def piNewtonX1Term (n : ℕ) : ℚ :=
  2 * (((n + 1) * catalan n : ℕ) : ℚ) / ((4 : ℚ) ^ n * (2 * (n : ℚ) + 1))

/-- **Slow Algebraic-Decay Lower Bound at `x = 1` (`piNewtonX1Term_ge_two_div_odd_sq`):**
At `x = 1`, each Catalan term satisfies `piNewtonX1Term n ≥ 2 / (2n + 1)^2` (so the `x = 1` series
for `π` decays only algebraically, NEVER exponentially at `4^{-n}`). -/
theorem piNewtonX1Term_ge_two_div_odd_sq (n : ℕ) :
    2 / (2 * (n : ℚ) + 1) ^ 2 ≤ piNewtonX1Term n := by
  unfold piNewtonX1Term
  rw [succ_mul_catalan_eq_centralBinom_via_residue]
  have hodd : (0 : ℚ) < 2 * (n : ℚ) + 1 := by positivity
  have hd1 : (0 : ℚ) < (2 * (n : ℚ) + 1) ^ 2 := by positivity
  have hd2 : (0 : ℚ) < (4 : ℚ) ^ n * (2 * (n : ℚ) + 1) := by positivity
  rw [div_le_div_iff₀ hd1 hd2]
  have hlow : (4 : ℚ) ^ n ≤ (2 * (n : ℚ) + 1) * (Nat.centralBinom n : ℚ) := by
    exact_mod_cast four_pow_le_odd_mul_centralBinom n
  nlinarith

/-- **Shared Eisenstein-Chord (`x = 1/2`) Catalan Constant-Term Kernel:**
`catalanChordKernel n = ((n + 1) * catalan n) / 16^n = CT_z(z^{-n}(1+z)^{2n}) / 16^n`. -/
def catalanChordKernel (n : ℕ) : ℚ :=
  (((n + 1) * catalan n : ℕ) : ℚ) / (16 : ℚ) ^ n

theorem catalanChordKernel_eq_centralBinom (n : ℕ) :
    catalanChordKernel n = (Nat.centralBinom n : ℚ) / (16 : ℚ) ^ n := by
  simp [catalanChordKernel, succ_mul_catalan_eq_centralBinom_via_residue]

theorem catalanChordKernel_nonneg (n : ℕ) : 0 ≤ catalanChordKernel n := by
  unfold catalanChordKernel
  positivity

/-- **Exponential `4^{-n}` Majorization of the Shared Catalan Kernel:**
`catalanChordKernel n ≤ 1 / 4^n` for every `n : ℕ`. -/
theorem catalanChordKernel_le_inv_four_pow (n : ℕ) :
    catalanChordKernel n ≤ 1 / (4 : ℚ) ^ n := by
  rw [catalanChordKernel_eq_centralBinom]
  have hd1 : (0 : ℚ) < (16 : ℚ) ^ n := by positivity
  have hd2 : (0 : ℚ) < (4 : ℚ) ^ n := by positivity
  rw [div_le_div_iff₀ hd1 hd2]
  have hcb : (Nat.centralBinom n : ℚ) ≤ (4 : ℚ) ^ n := by
    exact_mod_cast centralBinom_le_four_pow_via_residue n
  have h16 : (16 : ℚ) ^ n = (4 : ℚ) ^ n * (4 : ℚ) ^ n := by
    have : (16 : ℚ) = 4 * 4 := by norm_num
    rw [this, mul_pow]
  rw [one_mul, h16]
  exact mul_le_mul_of_nonneg_right hcb (by positivity)

/-! ### Weight-1 Eisenstein-Chord Catalan `StagedCut` for `π = 3 ∑ ((n+1) C_n) / (16^n (2n+1))` -/

/-- Weight-1 term `3 * ((n + 1) * C_n) / (16^n * (2n + 1))` on the `x = 1/2` chord (`arcsin(1/2) = π/6`). -/
def piCatalanTerm (n : ℕ) : ℚ :=
  3 * catalanChordKernel n / (2 * (n : ℚ) + 1)

/-- Certified rational lower sum `S_N^{(π)}` summing Catalan residues `0 ≤ n ≤ N`. -/
def piCatalanLo (N : ℕ) : ℚ :=
  ∑ n ∈ Finset.range (N + 1), piCatalanTerm n

/-- Certified rational geometric-tail bound `4 / (4^{N+1} (2N + 3))` for `π` at stage `N`. -/
def piCatalanTail (N : ℕ) : ℚ :=
  4 / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3))

/-- Certified rational upper bracket `S_N^{(π)} + 4 / (4^{N+1} (2N + 3))` for `π`. -/
def piCatalanHi (N : ℕ) : ℚ :=
  piCatalanLo N + piCatalanTail N

theorem piCatalanTerm_nonneg (n : ℕ) : 0 ≤ piCatalanTerm n := by
  unfold piCatalanTerm
  have hk := catalanChordKernel_nonneg n
  positivity

theorem piCatalanTail_nonneg (N : ℕ) : 0 ≤ piCatalanTail N := by
  unfold piCatalanTail
  positivity

theorem piCatalanLo_le_Hi (N : ℕ) : piCatalanLo N ≤ piCatalanHi N := by
  unfold piCatalanHi
  linarith [piCatalanTail_nonneg N]

theorem piCatalanTerm_le_majorant (n : ℕ) :
    piCatalanTerm n ≤ 3 / ((4 : ℚ) ^ n * (2 * (n : ℚ) + 1)) := by
  unfold piCatalanTerm
  have hk := catalanChordKernel_le_inv_four_pow n
  have hd1 : (0 : ℚ) < 2 * (n : ℚ) + 1 := by positivity
  have hd2 : (0 : ℚ) < (4 : ℚ) ^ n * (2 * (n : ℚ) + 1) := by positivity
  rw [div_le_div_iff₀ hd1 hd2]
  have h4 : (0 : ℚ) < (4 : ℚ) ^ n := by positivity
  have hk' : catalanChordKernel n * (4 : ℚ) ^ n ≤ 1 := by
    have := mul_le_mul_of_nonneg_right hk (le_of_lt h4)
    rwa [one_div_mul_cancel (ne_of_gt h4)] at this
  nlinarith

theorem piCatalanLo_mono : Monotone piCatalanLo := by
  refine monotone_nat_of_le_succ fun N => ?_
  have hlo_succ : piCatalanLo (N + 1) = piCatalanLo N + piCatalanTerm (N + 1) :=
    Finset.sum_range_succ piCatalanTerm (N + 1)
  linarith [piCatalanTerm_nonneg (N + 1)]

theorem piCatalanHi_anti : Antitone piCatalanHi := by
  refine antitone_nat_of_succ_le fun N => ?_
  have hlo_succ : piCatalanLo (N + 1) = piCatalanLo N + piCatalanTerm (N + 1) :=
    Finset.sum_range_succ piCatalanTerm (N + 1)
  unfold piCatalanHi
  rw [hlo_succ]
  have hterm : piCatalanTerm (N + 1) ≤ 3 / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3)) := by
    have h := piCatalanTerm_le_majorant (N + 1)
    have hodd : 2 * ((N + 1 : ℕ) : ℚ) + 1 = 2 * (N : ℚ) + 3 := by push_cast; ring
    rwa [hodd] at h
  have htail_next : piCatalanTail (N + 1) ≤ 1 / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3)) := by
    unfold piCatalanTail
    have hd1 : (0 : ℚ) < (4 : ℚ) ^ (N + 2) * (2 * ((N + 1 : ℕ) : ℚ) + 3) := by positivity
    have hd2 : (0 : ℚ) < (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) := by positivity
    rw [div_le_div_iff₀ hd1 hd2]
    have hpow : (4 : ℚ) ^ (N + 2) = 4 * (4 : ℚ) ^ (N + 1) := by ring
    have hodd_le : 2 * (N : ℚ) + 3 ≤ 2 * ((N + 1 : ℕ) : ℚ) + 3 := by push_cast; linarith
    have hpos4 : (0 : ℚ) ≤ (4 : ℚ) ^ (N + 1) := by positivity
    nlinarith
  have hsum : 3 / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3)) +
      1 / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3)) = piCatalanTail N := by
    unfold piCatalanTail
    ring
  linarith

/-- **Constructive Exponential `4^{-N}` `StagedCut` for `π` (`0 Real.*`, `0 Coev`, `algDegree = 1`):** -/
def piCatalanStagedCut : StagedCut where
  cut N := Cut.ofInterval (piCatalanLo N) (piCatalanHi N) (piCatalanLo_le_Hi N)
  lo := piCatalanLo
  hi := piCatalanHi
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono := piCatalanLo_mono
  hi_anti := piCatalanHi_anti
  birthday N := N + 1
  algDegree _ := 1
  stageHeight N := 4 * N + 2

@[simp]
theorem piCatalanStagedCut_width (N : ℕ) :
    piCatalanStagedCut.width N = piCatalanTail N := by
  simp [StagedCut.width, piCatalanStagedCut, piCatalanHi]

/-! ### Weight-2 Eisenstein-Chord Catalan `StagedCut` for `Vol(4_1) = 2 ∑ ((n+1) C_n) / (16^n (2n+1)^2)` -/

/-- Weight-2 term `2 * ((n + 1) * C_n) / (16^n * (2n + 1)^2)` for `Vol(4_1) = 2 Cl_2(π/3)`. -/
def vol41CatalanTerm (n : ℕ) : ℚ :=
  2 * catalanChordKernel n / (2 * (n : ℚ) + 1) ^ 2

/-- Certified rational lower sum `S_N^{(4_1)}` summing Catalan residues `0 ≤ n ≤ N`. -/
def vol41CatalanLo (N : ℕ) : ℚ :=
  ∑ n ∈ Finset.range (N + 1), vol41CatalanTerm n

/-- Certified rational geometric-tail bound `8 / (3 * 4^{N+1} * (2N + 3)^2)` for `Vol(4_1)`. -/
def vol41CatalanTail (N : ℕ) : ℚ :=
  8 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2)

/-- Certified rational upper bracket `S_N^{(4_1)} + 8 / (3 * 4^{N+1} * (2N + 3)^2)` for `Vol(4_1)`. -/
def vol41CatalanHi (N : ℕ) : ℚ :=
  vol41CatalanLo N + vol41CatalanTail N

theorem vol41CatalanTerm_nonneg (n : ℕ) : 0 ≤ vol41CatalanTerm n := by
  unfold vol41CatalanTerm
  have hk := catalanChordKernel_nonneg n
  positivity

theorem vol41CatalanTail_nonneg (N : ℕ) : 0 ≤ vol41CatalanTail N := by
  unfold vol41CatalanTail
  positivity

theorem vol41CatalanLo_le_Hi (N : ℕ) : vol41CatalanLo N ≤ vol41CatalanHi N := by
  unfold vol41CatalanHi
  linarith [vol41CatalanTail_nonneg N]

theorem vol41CatalanTerm_le_majorant (n : ℕ) :
    vol41CatalanTerm n ≤ 2 / ((4 : ℚ) ^ n * (2 * (n : ℚ) + 1) ^ 2) := by
  unfold vol41CatalanTerm
  have hk := catalanChordKernel_le_inv_four_pow n
  have hd1 : (0 : ℚ) < (2 * (n : ℚ) + 1) ^ 2 := by positivity
  have hd2 : (0 : ℚ) < (4 : ℚ) ^ n * (2 * (n : ℚ) + 1) ^ 2 := by positivity
  rw [div_le_div_iff₀ hd1 hd2]
  have h4 : (0 : ℚ) < (4 : ℚ) ^ n := by positivity
  have hk' : catalanChordKernel n * (4 : ℚ) ^ n ≤ 1 := by
    have := mul_le_mul_of_nonneg_right hk (le_of_lt h4)
    rwa [one_div_mul_cancel (ne_of_gt h4)] at this
  nlinarith

theorem vol41CatalanLo_mono : Monotone vol41CatalanLo := by
  refine monotone_nat_of_le_succ fun N => ?_
  have hlo_succ : vol41CatalanLo (N + 1) = vol41CatalanLo N + vol41CatalanTerm (N + 1) :=
    Finset.sum_range_succ vol41CatalanTerm (N + 1)
  linarith [vol41CatalanTerm_nonneg (N + 1)]

theorem vol41CatalanHi_anti : Antitone vol41CatalanHi := by
  refine antitone_nat_of_succ_le fun N => ?_
  have hlo_succ : vol41CatalanLo (N + 1) = vol41CatalanLo N + vol41CatalanTerm (N + 1) :=
    Finset.sum_range_succ vol41CatalanTerm (N + 1)
  unfold vol41CatalanHi
  rw [hlo_succ]
  have hterm : vol41CatalanTerm (N + 1) ≤
      6 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) := by
    have h := vol41CatalanTerm_le_majorant (N + 1)
    have hodd : 2 * ((N + 1 : ℕ) : ℚ) + 1 = 2 * (N : ℚ) + 3 := by push_cast; ring
    have heq : (2 : ℚ) / ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) =
        6 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) := by
      have hd1 : ((4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) ≠ 0 := by positivity
      have hd2 : (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) ≠ 0 := by positivity
      rw [div_eq_div_iff hd1 hd2]
      ring
    rw [hodd, heq] at h
    exact h
  have htail_next : vol41CatalanTail (N + 1) ≤
      2 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) := by
    unfold vol41CatalanTail
    have hd1 : (0 : ℚ) < 3 * (4 : ℚ) ^ (N + 2) * (2 * ((N + 1 : ℕ) : ℚ) + 3) ^ 2 := by positivity
    have hd2 : (0 : ℚ) < 3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2 := by positivity
    rw [div_le_div_iff₀ hd1 hd2]
    have hpow : (4 : ℚ) ^ (N + 2) = 4 * (4 : ℚ) ^ (N + 1) := by ring
    have hsq_le : (2 * (N : ℚ) + 3) ^ 2 ≤ (2 * ((N + 1 : ℕ) : ℚ) + 3) ^ 2 := by
      have hlin : (0 : ℚ) ≤ 2 * (N : ℚ) + 3 := by positivity
      have hstep : 2 * (N : ℚ) + 3 ≤ 2 * ((N + 1 : ℕ) : ℚ) + 3 := by push_cast; linarith
      nlinarith
    have hpos4 : (0 : ℚ) ≤ (4 : ℚ) ^ (N + 1) := by positivity
    nlinarith
  have hsum : 6 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) +
      2 / (3 * (4 : ℚ) ^ (N + 1) * (2 * (N : ℚ) + 3) ^ 2) = vol41CatalanTail N := by
    unfold vol41CatalanTail
    ring
  linarith

/-- **Constructive Exponential `4^{-N}` `StagedCut` for `Vol(4_1)` (`0 Real.*`, `0 Coev`, `algDegree = 1`):** -/
def vol41CatalanStagedCut : StagedCut where
  cut N := Cut.ofInterval (vol41CatalanLo N) (vol41CatalanHi N) (vol41CatalanLo_le_Hi N)
  lo := vol41CatalanLo
  hi := vol41CatalanHi
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono := vol41CatalanLo_mono
  hi_anti := vol41CatalanHi_anti
  birthday N := N + 1
  algDegree _ := 1
  stageHeight N := 4 * N + 2

@[simp]
theorem vol41CatalanStagedCut_width (N : ℕ) :
    vol41CatalanStagedCut.width N = vol41CatalanTail N := by
  simp [StagedCut.width, vol41CatalanStagedCut, vol41CatalanHi]

/-- **Finite-Tail Majorization Across Arbitrary Stages (`vol41Catalan_tail_bound`):**
For all `N ≤ M`, `vol41CatalanLo M - vol41CatalanLo N ≤ 8 / (3 * 4^{N+1} * (2N + 3)^2)`. -/
theorem vol41Catalan_tail_bound {N M : ℕ} (hNM : N ≤ M) :
    vol41CatalanLo M - vol41CatalanLo N ≤ vol41CatalanTail N := by
  have hcross : vol41CatalanLo M ≤ vol41CatalanHi N :=
    vol41CatalanStagedCut.cross_stage_ev M N
  unfold vol41CatalanHi at hcross
  have _ := hNM
  linarith

/-- **Finite-Tail Majorization Across Arbitrary Stages for `π` (`piCatalan_tail_bound`):**
For all `N ≤ M`, `piCatalanLo M - piCatalanLo N ≤ 4 / (4^{N+1} * (2N + 3))`. -/
theorem piCatalan_tail_bound {N M : ℕ} (hNM : N ≤ M) :
    piCatalanLo M - piCatalanLo N ≤ piCatalanTail N := by
  have hcross : piCatalanLo M ≤ piCatalanHi N :=
    piCatalanStagedCut.cross_stage_ev M N
  unfold piCatalanHi at hcross
  have _ := hNM
  linarith

/-- **`W_2` Hyperbolic Complexity Class Preservation (`vol41CatalanStagedCut_isW2`):**
`vol41CatalanStagedCut` sits inside `StagedCut.IsW2HyperbolicClass`, so by `no_hom_w0_to_w2`
no `W_0` torus-knot cut admits a resource-graded morphism to it, while achieving pure-`ℚ`
(`algDegree = 1`) exponential `4^{-N}` width compression. -/
theorem vol41CatalanStagedCut_isW2 : StagedCut.IsW2HyperbolicClass vol41CatalanStagedCut := by
  refine ⟨1, 0, le_rfl, fun N _ => ?_⟩
  simp only [vol41CatalanStagedCut, one_mul]
  omega

/-- Concrete stage-0 and stage-2 rational brackets + 80-digit (`10^{-80}`) certification at `N = 133`. -/
theorem catalan_staged_cut_certified_precision :
    piCatalanLo 0 = 3 ∧
      piCatalanHi 0 = 10 / 3 ∧
      vol41CatalanLo 0 = 2 ∧
      vol41CatalanHi 0 = 56 / 27 ∧
      piCatalanStagedCut.width 133 < (1 / 10 : ℚ) ^ 80 ∧
      vol41CatalanStagedCut.width 133 < (1 / 10 : ℚ) ^ 80 := by
  have hc0 : catalan 0 = 1 := by simp [catalan_eq_centralBinom_div]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [piCatalanLo, piCatalanTerm, catalanChordKernel, hc0]
  · simp [piCatalanHi, piCatalanLo, piCatalanTail, piCatalanTerm, catalanChordKernel, hc0]
    norm_num
  · simp [vol41CatalanLo, vol41CatalanTerm, catalanChordKernel, hc0]
  · simp [vol41CatalanHi, vol41CatalanLo, vol41CatalanTail, vol41CatalanTerm, catalanChordKernel, hc0]
    norm_num
  · rw [piCatalanStagedCut_width]
    unfold piCatalanTail
    norm_num
  · rw [vol41CatalanStagedCut_width]
    unfold vol41CatalanTail
    norm_num

end CatalanPeriodStagedCuts

end QOU.Core.CatalanConstantTermPeriodResidues
