/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.AlgebraicComplexity.StraightLine
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Matrix.Permanent

/-!
# τ-complexity, constant-free circuits, the permanent and Valiant's classes

Algebraic-complexity infrastructure on top of `StraightLine`. Definitions follow
P. Bürgisser, *Completeness and Reduction in Algebraic Complexity Theory*
(Springer 2000) and *On defining integers and proving arithmetic circuit lower
bounds*, Comput. Complexity 18 (2009) 81–103; M. Shub and S. Smale, Duke Math. J.
81 (1995) 47–54; L. G. Valiant, *Completeness classes in algebra*, STOC 1979.

## Human-readable statements

* `TauLE f s`: the τ-complexity of `f ∈ ℤ[X]` is at most `s` (programs start
  from `1, X`).
* `TauConjecture` (Shub–Smale): there is `c` with: every nonzero `f ∈ ℤ[X]`
  has at most `(1 + τ(f))^c` distinct integer roots.
* `L0LE f s`: the constant-free division-free circuit size of
  `f ∈ ℤ[X_i : i ∈ σ]` (σ finite) is at most `s` (programs start from
  `1, X_i`).
* `perm n = Σ_{π ∈ S_n} Π_i X_{π(i), i}`, the generic `n × n` permanent
  (Mathlib `Matrix.permanent` of the matrix of variables).
* `PermanentPolyCircuits`: `L⁰(perm n)` is polynomially bounded in `n`.
* `VP0 f`: a family `f n ∈ ℤ[X_0, …, X_{v n − 1}]` with polynomially bounded
  number of variables, degree and constant-free circuit size (Valiant's VP⁰).
* `VNP0 f`: `f n (X) = Σ_{e ∈ {0,1}^{m n}} g n (X, e)` for some `g ∈ VP0` and
  polynomially bounded `m` (Valiant's VNP⁰, defined by exponential sums).
* **Cited theorems, carried as named statements (never axioms):**
  - `BurgisserTauPermanent`: τ-conjecture ⇒ the permanent has no polynomial-size
    constant-free circuits (Bürgisser 2009, Thm 1.1(2)).
  - `ValiantPermanentInVNP0`: the permanent family is in VNP⁰ (Valiant 1979).
* `vp0_ne_vnp0_of_tau` (proved here from the two cited statements and
  `perm_not_VP0_of_noPolyCircuits`): **τ-conjecture ⇒ VP⁰ ≠ VNP⁰.**
-/

namespace MathlibExt.AlgebraicComplexity

open Polynomial

/-! ## τ-complexity of univariate integer polynomials -/

/-- `τ(f) ≤ s`. -/
def TauLE (f : ℤ[X]) (s : ℕ) : Prop := Computes [1, X] f s

/-- **The Shub–Smale τ-conjecture** (named, not an axiom). -/
def TauConjecture : Prop :=
  ∃ c : ℕ, ∀ f : ℤ[X], f ≠ 0 → ∀ s : ℕ, TauLE f s → f.roots.toFinset.card ≤ (1 + s) ^ c

/-! ## Constant-free circuits in several variables -/

/-- Initial values `1, X_i` for variables indexed by `Fin n`. -/
noncomputable def varInit (n : ℕ) : List (MvPolynomial (Fin n) ℤ) :=
  1 :: List.ofFn (fun i : Fin n => (MvPolynomial.X i : MvPolynomial (Fin n) ℤ))

/-- `L⁰(f) ≤ s`, constant-free division-free circuit size in `n` variables. -/
def L0LE {n : ℕ} (f : MvPolynomial (Fin n) ℤ) (s : ℕ) : Prop := Computes (varInit n) f s

/-- Polynomially bounded. -/
def PolyBounded (a : ℕ → ℕ) : Prop := ∃ C k : ℕ, ∀ n, a n ≤ C * n ^ k + C

/-! ## The permanent -/

/-- Index the `n²` variables of an `n × n` matrix. -/
def matIdx (n : ℕ) : Fin n × Fin n ≃ Fin (n * n) := finProdFinEquiv

/-- The generic `n × n` permanent, in `n²` variables. -/
noncomputable def perm (n : ℕ) : MvPolynomial (Fin (n * n)) ℤ :=
  Matrix.permanent (Matrix.of fun i j => MvPolynomial.X (matIdx n (i, j)))

/-- The permanent has polynomial-size constant-free circuits. -/
def PermanentPolyCircuits : Prop :=
  ∃ s : ℕ → ℕ, PolyBounded s ∧ ∀ n, L0LE (perm n) (s n)

/-! ## Valiant's classes VP⁰ and VNP⁰ -/

/-- A p-family: polynomials `f n` in `v n` variables. -/
structure PFamily where
  v : ℕ → ℕ
  f : ∀ n, MvPolynomial (Fin (v n)) ℤ

/-- **VP⁰**: polynomially bounded variables, degree and constant-free size. -/
def VP0 (F : PFamily) : Prop :=
  PolyBounded F.v ∧ PolyBounded (fun n => (F.f n).totalDegree) ∧
    ∃ s : ℕ → ℕ, PolyBounded s ∧ ∀ n, L0LE (F.f n) (s n)

/-- Substitute a Boolean vector into the last `m` of `v + m` variables. -/
noncomputable def boolSubst (v m : ℕ) (e : Fin m → Bool) :
    MvPolynomial (Fin (v + m)) ℤ →ₐ[ℤ] MvPolynomial (Fin v) ℤ :=
  MvPolynomial.aeval fun i =>
    Fin.addCases (fun j => MvPolynomial.X j) (fun j => if e j then 1 else 0) i

/-- **VNP⁰**: exponential sums `f n = Σ_{e ∈ {0,1}^{m n}} g n (X, e)` of a VP⁰
family `g` with `g n` in `v n + m n` variables. -/
def VNP0 (F : PFamily) : Prop :=
  ∃ (m : ℕ → ℕ) (G : PFamily) (h : ∀ n, G.v n = F.v n + m n),
    PolyBounded m ∧ VP0 G ∧
      ∀ n, F.f n = ∑ e : Fin (m n) → Bool,
        boolSubst (F.v n) (m n) e (MvPolynomial.rename (Fin.cast (h n)) (G.f n))

/-- The permanent family. -/
noncomputable def permFamily : PFamily := ⟨fun n => n * n, perm⟩

/-- VP⁰ = VNP⁰ as classes of p-families. -/
def VP0EqVNP0 : Prop := ∀ F : PFamily, VNP0 F → VP0 F

/-- If the permanent has no polynomial-size constant-free circuits, it is not
in VP⁰. -/
theorem perm_not_VP0_of_noPolyCircuits (h : ¬ PermanentPolyCircuits) : ¬ VP0 permFamily := by
  rintro ⟨-, -, s, hs, hc⟩
  exact h ⟨s, hs, hc⟩

/-! ## Cited theorems (named statements, never axioms) -/

/-- **Bürgisser (2009), Thm 1.1(2)**: the τ-conjecture implies the permanent has no
polynomial-size constant-free circuits. -/
def BurgisserTauPermanent : Prop := TauConjecture → ¬ PermanentPolyCircuits

/-- **Valiant (1979)**: the permanent family is in VNP⁰. -/
def ValiantPermanentInVNP0 : Prop := VNP0 permFamily

/-- **τ-conjecture ⇒ VP⁰ ≠ VNP⁰**, from the two cited statements. -/
theorem vp0_ne_vnp0_of_tau (hB : BurgisserTauPermanent) (hV : ValiantPermanentInVNP0)
    (hτ : TauConjecture) : ¬ VP0EqVNP0 := fun h =>
  perm_not_VP0_of_noPolyCircuits (hB hτ) (h _ hV)

end MathlibExt.AlgebraicComplexity
