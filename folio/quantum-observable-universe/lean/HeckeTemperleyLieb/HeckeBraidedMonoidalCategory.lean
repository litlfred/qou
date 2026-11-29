/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeInclusion
import HeckeTemperleyLieb.HeckeH2AlgebraInstance
import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Graded Iwahori–Hecke Braided Monoidal Category (`H_n(q)`, `n ≥ 3`) & Jimbo `τ`-Functor (`qou-pbjv`)

Constructs the `R`-linear braided monoidal category (PROB / Joyal–Street–Turaev braided category;
Joyal & Street, *Adv. Math.* 102 (1993), 20–78) of the type-`A` Iwahori–Hecke algebras `H_n(q)`
for **all** strand counts `n : ℕ` (with genuine non-abelian Yang–Baxter / braid action for every
`n ≥ 3`) over an **arbitrary commutative ring** `[CommRing R]` and invertible parameter `q : Rˣ`,
together with its concrete `U_q(𝔤𝔩_d)` Jimbo `R`-matrix braided monoidal functor `τ` (`F1` strong
monoidal + `F2` `R`-matrix braiding preservation) and Ocneanu / Reshetikhin–Turaev Markov trace
bridges onto the rank-2 and rank-3 normal-form algebras `H2A` and `H3A`:

1. **`StrandHecke R q n` & Horizontal Tensor Shift Homomorphisms (§1):**
   Models the `n`-strand Iwahori–Hecke `R`-algebra (`n - 1` adjacent crossing generators
   `T_0, …, T_{n-2}`) with quadratic `(T_i - q)(T_i + q⁻¹) = 0`, explicit generator inverses
   `T_i⁻¹ = T_i - (q - q⁻¹) • 1`, adjacent braid relation `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}`
   (`n ≥ 3`), and far commutation `T_i T_j = T_j T_i` (`|i - j| ≥ 2`). Constructs the left-block
   inclusion `shiftRightAlg m k : H_m(q) →ₐ[R] H_{m+k}(q)` (`T_i ↦ T_i`) and right-block shift
   `shiftLeftAlg m k : H_k(q) →ₐ[R] H_{m+k}(q)` (`T_j ↦ T_{m+j}`), proving the general-rank
   **monoidal interchange law** `shiftRightAlg m k x * shiftLeftAlg m k y =
   shiftLeftAlg m k y * shiftRightAlg m k x`.

2. **`HeckeCat R q` Monoidal & `R`-Linear Category (§2):**
   Object type wrapping strand counts `n : ℕ`, with morphism `R`-modules `Hom(m, n)` canonically
   isomorphic to `H_n(q)` when `m = n` and `0` (`Subsingleton`) when `m ≠ n`. Instantiates
   `Category`, `Preadditive`, `Linear R`, `MonoidalCategory`, `MonoidalPreadditive`, and
   `MonoidalLinear R`.

3. **Block-Crossing Shuffle Braiding `β_{m, n}` & `BraidedCategory (HeckeCat R q)` (§3):**
   Constructs the shuffle word `blockBraid R q N m n` crossing `m` left strands over `n` right
   strands with explicit two-sided inverse `blockBraidInv R q N m n`, proves both hexagon axioms
   (`hexagon_forward`, `hexagon_reverse`) and naturality (`braiding_naturality_left`,
   `braiding_naturality_right`), and instantiates `CategoryTheory.BraidedCategory (HeckeCat R q)`
   with genuine `n ≥ 3` Yang–Baxter and non-symmetry theorems.

4. **Concrete Braided Monoidal `τ`-Functor (`tauJimboFunctor R q d`, `F1` + `F2`) (§4):**
   Constructs the `U_q(𝔤𝔩_d)` Jimbo `R`-matrix action on the `d^n`-dimensional tensor space
   `((Fin n → Fin d) → R)` over arbitrary `[CommRing R]`, proves the quadratic, Yang–Baxter, and
   far-commutation laws for every `d, n : ℕ`, builds the target braided monoidal category
   `JimboSchurWeylCat R q d`, and instantiates `Functor.Additive`, `Functor.Linear R`,
   `Functor.Monoidal` (`F1`), and `Functor.Braided` (`F2`) on `tauJimboFunctor R q d`, together
   with `n = 3` non-commutativity (`jimboAdj_three_noncomm`).

5. **`H_2(q)` & `H_3(q)` Algebra Equivalences & Markov Trace Compatibility (§5):**
   Establishes explicit `R`-algebra equivalences `StrandHecke R q 2 ≃ₐ[R] H2A R (q - q⁻¹)` and
   `StrandHecke R q 3 ≃ₐ[R] H3A R (q - q⁻¹)` intertwining categorical whiskering `f ▷ ⟨1⟩` with
   `H2A.iotaAlg`, proves categorical Ocneanu Markov trace stabilization and crossing reduction, and
   proves exact polynomial agreement of the Reshetikhin–Turaev quantum trace `jimboQuantumTrace` on
   `tauJimboFunctor R q 2` with `H2A.trace₂` (`n = 2`) and `H3A.trace` (`n = 3`) over `[CommRing R]`.

-- Ref: [kassel1995] Kassel, *Quantum Groups*, Ch. XII–XIII (braided categories & Hecke algebras)
-- Ref: [turaev1988] Turaev, *Invent. Math.* 92 (1988), 527–553 (Yang–Baxter operators & Markov traces)
-- Ref: [jones1987] Jones, *Ann. of Math.* 126 (1987), 335–388 (Hecke braid representations & Ocneanu trace)
-- Ref: [jimbo1986] Jimbo, *Lett. Math. Phys.* 11 (1986), 247–252 (`U_q(𝔤𝔩_d)` `R`-matrix Schur–Weyl duality)
-- Ref: [wenzl1988] Wenzl, *Invent. Math.* 92 (1988), 349–383 (Hecke tower inclusions)
-- Ref: [maclane1971] Mac Lane, *Categories for the Working Mathematician*, Ch. XI (monoidal coherence)
-/

set_option autoImplicit false

noncomputable section

namespace HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

open scoped BigOperators
open CategoryTheory MonoidalCategory
open QOU.SchurWeyl
open QOU.Machinery.H3

universe u

/-! ## §1. `n`-Strand Iwahori–Hecke Algebras over `[CommRing R]` (`q : Rˣ`) & Horizontal Shifts -/

section StrandAlgebra

variable (R : Type u) [CommRing R] (q : Rˣ)

/-- Skein difference parameter `h = q - q⁻¹ ∈ R` associated to `q : Rˣ`. -/
def heckeParam : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- Unit cancellation `(q : R) * ((q⁻¹ : Rˣ) : R) = 1` in any commutative ring `R`. -/
lemma q_mul_qinv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q

/-- The `n`-strand type-`A` Iwahori–Hecke `R`-algebra `H_n(q)`, presented on `n - 1` adjacent
crossing generators (`0` generators for `n = 0` and `n = 1`, `1` generator for `n = 2`, `2`
non-commuting generators for `n = 3`, and `n - 1` generators for general `n`). -/
abbrev StrandHecke (n : ℕ) : Type u :=
  Hecke R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1)

/-- The `i`-th Artin–Hecke crossing generator `T_i ∈ H_n(q)` (`i : Fin (n - 1)`). -/
noncomputable def gen (n : ℕ) (i : Fin (n - 1)) : StrandHecke R q n :=
  Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) i

/-- Explicit inverse `T_i⁻¹ = T_i - (q - q⁻¹) • 1 ∈ H_n(q)` of the `i`-th generator. -/
noncomputable def genInv (n : ℕ) (i : Fin (n - 1)) : StrandHecke R q n :=
  Hecke.σInv R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) i

/-- Canonical Hecke quadratic relation `T_i² = (q - q⁻¹) • T_i + 1` in `H_n(q)` over `[CommRing R]`. -/
theorem gen_quadratic (n : ℕ) (i : Fin (n - 1)) :
    gen R q n i * gen R q n i = heckeParam R q • gen R q n i + 1 :=
  Hecke.σ_quadratic_qou R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) (q_mul_qinv R q) i

/-- Factored Hecke skein quadratic `(T_i - q • 1)(T_i + q⁻¹ • 1) = 0` in `H_n(q)`. -/
theorem gen_quadratic_factored (n : ℕ) (i : Fin (n - 1)) :
    (gen R q n i - (q : R) • 1) * (gen R q n i + ((q⁻¹ : Rˣ) : R) • 1) = 0 :=
  Hecke.σ_quadratic_factored R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) i

/-- Right inverse identity `T_i * T_i⁻¹ = 1` in `H_n(q)`. -/
@[simp]
theorem gen_mul_genInv (n : ℕ) (i : Fin (n - 1)) :
    gen R q n i * genInv R q n i = 1 :=
  Hecke.σ_mul_σInv R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) (q_mul_qinv R q) i

/-- Left inverse identity `T_i⁻¹ * T_i = 1` in `H_n(q)`. -/
@[simp]
theorem genInv_mul_gen (n : ℕ) (i : Fin (n - 1)) :
    genInv R q n i * gen R q n i = 1 :=
  Hecke.σInv_mul_σ R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) (q_mul_qinv R q) i

/-- Adjacent braid / Yang–Baxter relation `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}` for all `n ≥ 3`. -/
theorem gen_braid (n : ℕ) (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
    gen R q n i * gen R q n ⟨i.val + 1, hi⟩ * gen R q n i =
      gen R q n ⟨i.val + 1, hi⟩ * gen R q n i * gen R q n ⟨i.val + 1, hi⟩ :=
  Hecke.σ_braid R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) i hi

/-- Far commutation `T_i T_j = T_j T_i` whenever `j + 2 ≤ i`. -/
theorem gen_commute (n : ℕ) (i j : Fin (n - 1)) (hij : j.val + 2 ≤ i.val) :
    gen R q n i * gen R q n j = gen R q n j * gen R q n i :=
  Hecke.σ_commute R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) i j hij

/-- Symmetric far commutation `T_i T_j = T_j T_i` whenever `i + 2 ≤ j ∨ j + 2 ≤ i`. -/
theorem gen_commute_symm (n : ℕ) (i j : Fin (n - 1))
    (h : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    gen R q n i * gen R q n j = gen R q n j * gen R q n i := by
  rcases h with hij | hji
  · exact (gen_commute R q n j i hij).symm
  · exact gen_commute R q n i j hji

/-- Universal lift out of `StrandHecke R q n` into any `R`-algebra `A` over `[CommRing R]`. -/
noncomputable def strandLift {n : ℕ} {A : Type*} [Ring A] [Algebra R A]
    (g : Fin (n - 1) → A)
    (hquad : ∀ i, g i * g i = heckeParam R q • g i + 1)
    (hbraid : ∀ (i : Fin (n - 1)) (hi : i.val + 1 < n - 1),
      g i * g ⟨i.val + 1, hi⟩ * g i = g ⟨i.val + 1, hi⟩ * g i * g ⟨i.val + 1, hi⟩)
    (hcomm : ∀ (i j : Fin (n - 1)), j.val + 2 ≤ i.val → g i * g j = g j * g i) :
    StrandHecke R q n →ₐ[R] A :=
  Hecke.lift R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) g
    (fun i => by rw [q_mul_qinv R q, one_smul]; exact hquad i)
    hbraid hcomm

/-- Computation rule for `strandLift` on generators `gen R q n i`. -/
@[simp]
theorem strandLift_gen {n : ℕ} {A : Type*} [Ring A] [Algebra R A]
    (g : Fin (n - 1) → A)
    (hquad : ∀ i, g i * g i = heckeParam R q • g i + 1)
    (hbraid : ∀ (i : Fin (n - 1)) (hi : i.val + 1 < n - 1),
      g i * g ⟨i.val + 1, hi⟩ * g i = g ⟨i.val + 1, hi⟩ * g i * g ⟨i.val + 1, hi⟩)
    (hcomm : ∀ (i j : Fin (n - 1)), j.val + 2 ≤ i.val → g i * g j = g j * g i)
    (i : Fin (n - 1)) :
    strandLift R q g hquad hbraid hcomm (gen R q n i) = g i :=
  Hecke.lift_σ R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) g _ hbraid hcomm i

/-- Two `R`-algebra homomorphisms out of `StrandHecke R q n` agreeing on all generators are equal. -/
theorem strandHom_ext {n : ℕ} {A : Type*} [Ring A] [Algebra R A]
    {φ ψ : StrandHecke R q n →ₐ[R] A}
    (h : ∀ i : Fin (n - 1), φ (gen R q n i) = ψ (gen R q n i)) : φ = ψ :=
  Hecke.hom_ext R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1) h

/-- The crossing generators `gen R q n` generate `StrandHecke R q n` as an `R`-algebra. -/
theorem adjoin_gen_eq_top (n : ℕ) :
    Algebra.adjoin R (Set.range (gen R q n)) = ⊤ :=
  HeckeInclusion.adjoin_range_σ_eq_top R (q : R) ((q⁻¹ : Rˣ) : R) (n - 1)

/-- Transport `R`-algebra homomorphism along a propositional strand-count equality `a = b`, built
by universal lift so generator images compute by `simp` without `Eq.rec`. -/
noncomputable def castStrandAlg {a b : ℕ} (h : a = b) :
    StrandHecke R q a →ₐ[R] StrandHecke R q b :=
  strandLift R q (fun i => gen R q b ⟨i.val, by omega⟩)
    (fun i => gen_quadratic R q b ⟨i.val, by omega⟩)
    (fun i hi => by
      have hb := gen_braid R q b ⟨i.val, by omega⟩ (by dsimp; omega)
      simpa using hb)
    (fun i j hij => gen_commute R q b ⟨i.val, by omega⟩ ⟨j.val, by omega⟩ hij)

/-- `castStrandAlg` preserves generator indices. -/
@[simp]
theorem castStrandAlg_gen {a b : ℕ} (h : a = b) (i : Fin (a - 1)) :
    castStrandAlg R q h (gen R q a i) = gen R q b ⟨i.val, by omega⟩ :=
  strandLift_gen R q _ _ _ _ i

/-- `castStrandAlg rfl` is the identity `R`-algebra homomorphism. -/
@[simp]
theorem castStrandAlg_rfl (a : ℕ) :
    castStrandAlg R q (rfl : a = a) = AlgHom.id R (StrandHecke R q a) := by
  apply strandHom_ext R q
  intro i
  simp

/-- Pointwise evaluation of `castStrandAlg rfl`. -/
@[simp]
theorem castStrandAlg_apply_rfl {a : ℕ} (x : StrandHecke R q a) :
    castStrandAlg R q (rfl : a = a) x = x := by
  rw [castStrandAlg_rfl, AlgHom.id_apply]

/-- Functoriality of `castStrandAlg` under composition of strand-count equalities. -/
theorem castStrandAlg_comp {a b c : ℕ} (h₁ : a = b) (h₂ : b = c) :
    (castStrandAlg R q h₂).comp (castStrandAlg R q h₁) = castStrandAlg R q (h₁.trans h₂) := by
  apply strandHom_ext R q
  intro i
  simp

/-- Pointwise composition rule for `castStrandAlg`. -/
@[simp]
theorem castStrandAlg_castStrandAlg {a b c : ℕ} (h₁ : a = b) (h₂ : b = c)
    (x : StrandHecke R q a) :
    castStrandAlg R q h₂ (castStrandAlg R q h₁ x) = castStrandAlg R q (h₁.trans h₂) x :=
  AlgHom.congr_fun (castStrandAlg_comp R q h₁ h₂) x

/-- Right-whiskering `R`-algebra homomorphism `H_m(q) →ₐ[R] H_{m+k}(q)` (`f ↦ f ⊗ id_k`),
sending generator `T_i` (`i < m - 1`) to `T_i` on the left `m` strands. -/
noncomputable def shiftRightAlg (m k : ℕ) :
    StrandHecke R q m →ₐ[R] StrandHecke R q (m + k) :=
  strandLift R q (fun i => gen R q (m + k) ⟨i.val, by omega⟩)
    (fun i => gen_quadratic R q (m + k) ⟨i.val, by omega⟩)
    (fun i hi => by
      have hb := gen_braid R q (m + k) ⟨i.val, by omega⟩ (by dsimp; omega)
      simpa using hb)
    (fun i j hij => gen_commute R q (m + k) ⟨i.val, by omega⟩ ⟨j.val, by omega⟩ hij)

/-- `shiftRightAlg` preserves generator indices (`T_i ⊗ id_k ↦ T_i`). -/
@[simp]
theorem shiftRightAlg_gen (m k : ℕ) (i : Fin (m - 1)) :
    shiftRightAlg R q m k (gen R q m i) = gen R q (m + k) ⟨i.val, by omega⟩ :=
  strandLift_gen R q _ _ _ _ i

/-- Left-whiskering `R`-algebra homomorphism `H_k(q) →ₐ[R] H_{m+k}(q)` (`g ↦ id_m ⊗ g`),
shifting generator `T_j` (`j < k - 1`) by `+m` onto `T_{m+j}` on the right `k` strands. -/
noncomputable def shiftLeftAlg (m k : ℕ) :
    StrandHecke R q k →ₐ[R] StrandHecke R q (m + k) :=
  strandLift R q (fun j => gen R q (m + k) ⟨m + j.val, by omega⟩)
    (fun j => gen_quadratic R q (m + k) ⟨m + j.val, by omega⟩)
    (fun j hj => by
      have hb := gen_braid R q (m + k) ⟨m + j.val, by omega⟩ (by dsimp; omega)
      have hidx : (⟨m + j.val + 1, by omega⟩ : Fin ((m + k) - 1)) =
          ⟨m + (j.val + 1), by omega⟩ := by
        apply Fin.ext; dsimp; omega
      simpa [hidx] using hb)
    (fun i j hij => gen_commute R q (m + k)
      ⟨m + i.val, by omega⟩ ⟨m + j.val, by omega⟩ (by dsimp; omega))

/-- `shiftLeftAlg` shifts generator indices by `+m` (`id_m ⊗ T_j ↦ T_{m+j}`). -/
@[simp]
theorem shiftLeftAlg_gen (m k : ℕ) (j : Fin (k - 1)) :
    shiftLeftAlg R q m k (gen R q k j) = gen R q (m + k) ⟨m + j.val, by omega⟩ :=
  strandLift_gen R q _ _ _ _ j

/-- **General-Rank Hecke Interchange Law (`shiftRightAlg_commute_shiftLeftAlg`):**
For every `m, k : ℕ`, `x ∈ H_m(q)`, and `y ∈ H_k(q)`, `(x ⊗ id_k)` and `(id_m ⊗ y)` commute in
`H_{m+k}(q)`, because every left generator `i < m - 1` and shifted right generator `m + j` satisfy
`i + 2 ≤ m ≤ m + j` (bridge crossing `m - 1` separates the two strand blocks). -/
theorem shiftRightAlg_commute_shiftLeftAlg (m k : ℕ)
    (x : StrandHecke R q m) (y : StrandHecke R q k) :
    shiftRightAlg R q m k x * shiftLeftAlg R q m k y =
      shiftLeftAlg R q m k y * shiftRightAlg R q m k x := by
  have hx : x ∈ Algebra.adjoin R (Set.range (gen R q m)) := by
    rw [adjoin_gen_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem a ha =>
    obtain ⟨i, rfl⟩ := ha
    have hy : y ∈ Algebra.adjoin R (Set.range (gen R q k)) := by
      rw [adjoin_gen_eq_top]; trivial
    induction hy using Algebra.adjoin_induction with
    | mem b hb =>
      obtain ⟨j, rfl⟩ := hb
      rw [shiftRightAlg_gen, shiftLeftAlg_gen]
      exact gen_commute_symm R q (m + k) ⟨i.val, by omega⟩ ⟨m + j.val, by omega⟩
        (Or.inl (by dsimp; omega))
    | algebraMap r =>
      rw [AlgHom.commutes]
      exact (Algebra.commutes r _).symm
    | add u v _ _ ihu ihv =>
      rw [map_add, mul_add, add_mul, ihu, ihv]
    | mul u v _ _ ihu ihv =>
      rw [map_mul, ← mul_assoc, ihu, mul_assoc, ihv, ← mul_assoc]
  | algebraMap r =>
    rw [AlgHom.commutes]
    exact Algebra.commutes r _
  | add u v _ _ ihu ihv =>
    rw [map_add, add_mul, mul_add, ihu, ihv]
  | mul u v _ _ ihu ihv =>
    rw [map_mul, mul_assoc, ihv, ← mul_assoc, ihu, mul_assoc]

private lemma cast_shiftRight_assoc (m n k : ℕ) (x : StrandHecke R q m) :
    castStrandAlg R q (Nat.add_assoc m n k)
      (shiftRightAlg R q (m + n) k (shiftRightAlg R q m n x)) =
      shiftRightAlg R q m (n + k) x := by
  have h : (castStrandAlg R q (Nat.add_assoc m n k)).comp
      ((shiftRightAlg R q (m + n) k).comp (shiftRightAlg R q m n)) =
      shiftRightAlg R q m (n + k) := by
    apply strandHom_ext R q; intro i; simp
  exact AlgHom.congr_fun h x

private lemma cast_shiftMid_assoc (m n k : ℕ) (y : StrandHecke R q n) :
    castStrandAlg R q (Nat.add_assoc m n k)
      (shiftRightAlg R q (m + n) k (shiftLeftAlg R q m n y)) =
      shiftLeftAlg R q m (n + k) (shiftRightAlg R q n k y) := by
  have h : (castStrandAlg R q (Nat.add_assoc m n k)).comp
      ((shiftRightAlg R q (m + n) k).comp (shiftLeftAlg R q m n)) =
      (shiftLeftAlg R q m (n + k)).comp (shiftRightAlg R q n k) := by
    apply strandHom_ext R q; intro j; simp
  exact AlgHom.congr_fun h y

private lemma cast_shiftLeft_assoc (m n k : ℕ) (z : StrandHecke R q k) :
    castStrandAlg R q (Nat.add_assoc m n k)
      (shiftLeftAlg R q (m + n) k z) =
      shiftLeftAlg R q m (n + k) (shiftLeftAlg R q n k z) := by
  have h : (castStrandAlg R q (Nat.add_assoc m n k)).comp (shiftLeftAlg R q (m + n) k) =
      (shiftLeftAlg R q m (n + k)).comp (shiftLeftAlg R q n k) := by
    apply strandHom_ext R q
    intro j
    simp only [AlgHom.comp_apply, shiftLeftAlg_gen, castStrandAlg_gen]
    congr 1
    apply Fin.ext; dsimp; omega
  exact AlgHom.congr_fun h z

private lemma cast_shiftLeft_zero (m : ℕ) (x : StrandHecke R q m) :
    castStrandAlg R q (Nat.zero_add m) (shiftLeftAlg R q 0 m x) = x := by
  have h : (castStrandAlg R q (Nat.zero_add m)).comp (shiftLeftAlg R q 0 m) =
      AlgHom.id R (StrandHecke R q m) := by
    apply strandHom_ext R q
    intro i
    simp only [AlgHom.comp_apply, shiftLeftAlg_gen, castStrandAlg_gen, AlgHom.id_apply]
    congr 1
    apply Fin.ext; dsimp; omega
  exact AlgHom.congr_fun h x

private lemma cast_shiftRight_zero (m : ℕ) (x : StrandHecke R q m) :
    castStrandAlg R q (Nat.add_zero m) (shiftRightAlg R q m 0 x) = x := by
  have h : (castStrandAlg R q (Nat.add_zero m)).comp (shiftRightAlg R q m 0) =
      AlgHom.id R (StrandHecke R q m) := by
    apply strandHom_ext R q
    intro i
    simp only [AlgHom.comp_apply, shiftRightAlg_gen, castStrandAlg_gen, AlgHom.id_apply, Fin.eta]
  exact AlgHom.congr_fun h x

end StrandAlgebra

/-! ## §2. The Graded `R`-Linear Monoidal Category `HeckeCat R q` -/

section MonoidalStructure

/-- Object type of the graded Iwahori–Hecke category `𝐇_R(q)`: a single generating object `⟨1⟩`
and its `n`-strand tensor powers `⟨n⟩` (`n : ℕ`). -/
@[ext]
structure HeckeCat (R : Type u) [CommRing R] (q : Rˣ) where
  /-- Number of strands carried by the object. -/
  strands : ℕ
  deriving DecidableEq

/-- Morphism `R`-module `Hom(X, Y)` in `HeckeCat R q`: canonically isomorphic to `H_n(q)` when
`X.strands = Y.strands = n`, and the zero `R`-module (`Subsingleton`) when `X.strands ≠ Y.strands`. -/
@[ext]
structure HeckeHom (R : Type u) [CommRing R] (q : Rˣ) (X Y : HeckeCat R q) where
  /-- Underlying dependent family indexed by strand-count equality `X.strands = Y.strands`. -/
  toFun : (X.strands = Y.strands) → StrandHecke R q Y.strands

namespace HeckeHom

variable {R : Type u} [CommRing R] {q : Rˣ}

instance {X Y : HeckeCat R q} : Zero (HeckeHom R q X Y) := ⟨⟨fun _ => 0⟩⟩
instance {X Y : HeckeCat R q} : Add (HeckeHom R q X Y) := ⟨fun f g => ⟨fun h => f.toFun h + g.toFun h⟩⟩
instance {X Y : HeckeCat R q} : Neg (HeckeHom R q X Y) := ⟨fun f => ⟨fun h => -f.toFun h⟩⟩
instance {X Y : HeckeCat R q} : Sub (HeckeHom R q X Y) := ⟨fun f g => ⟨fun h => f.toFun h - g.toFun h⟩⟩
instance {X Y : HeckeCat R q} : SMul ℕ (HeckeHom R q X Y) := ⟨fun n f => ⟨fun h => n • f.toFun h⟩⟩
instance {X Y : HeckeCat R q} : SMul ℤ (HeckeHom R q X Y) := ⟨fun n f => ⟨fun h => n • f.toFun h⟩⟩
instance {X Y : HeckeCat R q} : SMul R (HeckeHom R q X Y) := ⟨fun c f => ⟨fun h => c • f.toFun h⟩⟩

@[simp] private lemma zero_toFun {X Y : HeckeCat R q} (h : X.strands = Y.strands) :
    (0 : HeckeHom R q X Y).toFun h = 0 := rfl
@[simp] private lemma add_toFun {X Y : HeckeCat R q} (f g : HeckeHom R q X Y) (h : X.strands = Y.strands) :
    (f + g).toFun h = f.toFun h + g.toFun h := rfl
@[simp] private lemma neg_toFun {X Y : HeckeCat R q} (f : HeckeHom R q X Y) (h : X.strands = Y.strands) :
    (-f).toFun h = -f.toFun h := rfl
@[simp] private lemma sub_toFun {X Y : HeckeCat R q} (f g : HeckeHom R q X Y) (h : X.strands = Y.strands) :
    (f - g).toFun h = f.toFun h - g.toFun h := rfl
@[simp] private lemma smul_toFun {X Y : HeckeCat R q} (c : R) (f : HeckeHom R q X Y) (h : X.strands = Y.strands) :
    (c • f).toFun h = c • f.toFun h := rfl

instance {X Y : HeckeCat R q} : AddCommGroup (HeckeHom R q X Y) where
  add_assoc a b c := by ext h; exact add_assoc _ _ _
  zero_add a := by ext h; exact zero_add _
  add_zero a := by ext h; exact add_zero _
  nsmul n a := n • a
  nsmul_zero a := by ext h; exact zero_nsmul _
  nsmul_succ n a := by ext h; exact succ_nsmul _ _
  neg_add_cancel a := by ext h; exact neg_add_cancel _
  zsmul n a := n • a
  zsmul_zero' a := by ext h; exact zero_zsmul _
  zsmul_succ' n a := by ext h; exact SubNegMonoid.zsmul_succ' n _
  zsmul_neg' n a := by ext h; exact SubNegMonoid.zsmul_neg' n _
  add_comm a b := by ext h; exact add_comm _ _
  sub_eq_add_neg a b := by ext h; exact sub_eq_add_neg _ _

instance {X Y : HeckeCat R q} : Module R (HeckeHom R q X Y) where
  one_smul a := by ext h; exact one_smul R _
  mul_smul c d a := by ext h; exact mul_smul c d _
  smul_zero c := by ext h; exact smul_zero c
  smul_add c a b := by ext h; exact smul_add c _ _
  add_smul c d a := by ext h; exact add_smul c d _
  zero_smul a := by ext h; exact zero_smul R _

/-- When `X.strands ≠ Y.strands`, `Hom(X, Y)` is a subsingleton (`0` module). -/
theorem subsingleton_of_ne {X Y : HeckeCat R q} (hne : X.strands ≠ Y.strands) :
    Subsingleton (HeckeHom R q X Y) :=
  ⟨fun _ _ => HeckeHom.ext (funext fun h => False.elim (hne h))⟩

/-- Embed an element `x ∈ H_n(q)` as an endomorphism of `⟨n⟩` in `HeckeCat R q`. -/
def ofEnd {X : HeckeCat R q} (x : StrandHecke R q X.strands) : HeckeHom R q X X :=
  ⟨fun _ => x⟩

/-- Extract the underlying `H_n(q)` element from an endomorphism of `⟨n⟩`. -/
def toEnd {X : HeckeCat R q} (f : HeckeHom R q X X) : StrandHecke R q X.strands :=
  f.toFun rfl

/-- Extracting the endomorphism of `ofEnd x` recovers `x`. -/
@[simp]
theorem toEnd_ofEnd {X : HeckeCat R q} (x : StrandHecke R q X.strands) :
    toEnd (ofEnd x) = x := rfl

/-- Re-embedding `toEnd f` recovers `f`. -/
@[simp]
theorem ofEnd_toEnd {X : HeckeCat R q} (f : HeckeHom R q X X) :
    ofEnd (toEnd f) = f := by
  ext h; cases h; rfl

/-- Coherence morphism `X ⟶ Y` associated to a strand-count equality `X.strands = Y.strands`. -/
noncomputable def homOfEq {X Y : HeckeCat R q} (_ : X.strands = Y.strands) : HeckeHom R q X Y :=
  ⟨fun _ => 1⟩

end HeckeHom

variable (R : Type u) [CommRing R] (q : Rˣ)

/-- `Category` instance on `HeckeCat R q`: diagrammatic composition `f ≫ g` multiplies in `H_n(q)`
when `X.strands = Y.strands = Z.strands` and vanishes across distinct strand counts. -/
noncomputable instance : Category (HeckeCat R q) where
  Hom X Y := HeckeHom R q X Y
  id _ := ⟨fun _ => 1⟩
  comp {X Y Z} f g := ⟨fun hXZ =>
    if hXY : X.strands = Y.strands then
      castStrandAlg R q (hXY.symm.trans hXZ) (f.toFun hXY) * g.toFun (hXY.symm.trans hXZ)
    else 0⟩
  id_comp {X Y} f := by
    ext hXY; dsimp
    rw [dif_pos rfl, map_one, one_mul]
  comp_id {X Y} f := by
    ext hXY; dsimp
    rw [dif_pos hXY, mul_one, castStrandAlg_apply_rfl]
  assoc {W X Y Z} f g l := by
    ext hWZ; dsimp
    by_cases hWX : W.strands = X.strands
    · by_cases hXY : X.strands = Y.strands
      · have hWY : W.strands = Y.strands := hWX.trans hXY
        rw [dif_pos hWY, dif_pos hWX, dif_pos hWX, dif_pos hXY,
          map_mul, castStrandAlg_castStrandAlg, mul_assoc]
      · have hWY : ¬ W.strands = Y.strands := fun h => hXY (hWX.symm.trans h)
        rw [dif_neg hWY, dif_pos hWX, dif_neg hXY, mul_zero]
    · rw [dif_neg hWX]
      by_cases hWY : W.strands = Y.strands
      · rw [dif_pos hWY]
        change castStrandAlg R q _ (if hWX' : W.strands = X.strands then _ else 0) * _ = 0
        rw [dif_neg hWX, map_zero, zero_mul]
      · rw [dif_neg hWY]

@[ext]
private lemma heckeCat_hom_ext {X Y : HeckeCat R q} {f g : X ⟶ Y}
    (h : ∀ p : X.strands = Y.strands, f.toFun p = g.toFun p) : f = g :=
  HeckeHom.ext (funext h)

/-- Endomorphism composition in `HeckeCat R q` matches multiplication in `StrandHecke R q`. -/
@[simp]
theorem toEnd_comp {X : HeckeCat R q} (f g : X ⟶ X) :
    HeckeHom.toEnd (f ≫ g) = HeckeHom.toEnd f * HeckeHom.toEnd g := by
  change (if h : X.strands = X.strands then
      castStrandAlg R q (h.symm.trans rfl) (f.toFun h) * g.toFun (h.symm.trans rfl) else 0) =
    f.toFun rfl * g.toFun rfl
  rw [dif_pos rfl, castStrandAlg_apply_rfl]

/-- `Preadditive` structure on `HeckeCat R q`. -/
noncomputable instance : Preadditive (HeckeCat R q) where
  homGroup X Y := inferInstanceAs (AddCommGroup (HeckeHom R q X Y))
  add_comp P Q S f f' g := by
    ext hPS
    change (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f.toFun hPQ + f'.toFun hPQ) * g.toFun _ else 0) =
      (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f.toFun hPQ) * g.toFun _ else 0) +
      (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f'.toFun hPQ) * g.toFun _ else 0)
    by_cases hPQ : P.strands = Q.strands
    · simp only [dif_pos hPQ, map_add, add_mul]
    · simp only [dif_neg hPQ, add_zero]
  comp_add P Q S f g g' := by
    ext hPS
    change (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f.toFun hPQ) * (g.toFun _ + g'.toFun _) else 0) =
      (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f.toFun hPQ) * g.toFun _ else 0) +
      (if hPQ : P.strands = Q.strands then
        castStrandAlg R q _ (f.toFun hPQ) * g'.toFun _ else 0)
    by_cases hPQ : P.strands = Q.strands
    · simp only [dif_pos hPQ, mul_add]
    · simp only [dif_neg hPQ, add_zero]

/-- `R`-linear category structure on `HeckeCat R q`. -/
noncomputable instance : Linear R (HeckeCat R q) where
  homModule X Y := inferInstanceAs (Module R (HeckeHom R q X Y))
  smul_comp X Y Z r f g := by
    ext hXZ
    change (if hXY : X.strands = Y.strands then
        castStrandAlg R q _ (r • f.toFun hXY) * g.toFun _ else 0) =
      r • (if hXY : X.strands = Y.strands then
        castStrandAlg R q _ (f.toFun hXY) * g.toFun _ else 0)
    by_cases hXY : X.strands = Y.strands
    · simp only [dif_pos hXY, map_smul, smul_mul_assoc]
    · simp only [dif_neg hXY, smul_zero]
  comp_smul X Y Z f r g := by
    ext hXZ
    change (if hXY : X.strands = Y.strands then
        castStrandAlg R q _ (f.toFun hXY) * (r • g.toFun _) else 0) =
      r • (if hXY : X.strands = Y.strands then
        castStrandAlg R q _ (f.toFun hXY) * g.toFun _ else 0)
    by_cases hXY : X.strands = Y.strands
    · simp only [dif_pos hXY, mul_smul_comm]
    · simp only [dif_neg hXY, smul_zero]

/-- Structural coherence isomorphism `X ≅ Y` induced by `X.strands = Y.strands`. -/
noncomputable def isoOfStrandsEq {X Y : HeckeCat R q} (h : X.strands = Y.strands) : X ≅ Y where
  hom := HeckeHom.homOfEq h
  inv := HeckeHom.homOfEq h.symm
  hom_inv_id := by
    ext hXX; change (if hXY : X.strands = Y.strands then _ else 0) = (1 : StrandHecke R q X.strands)
    rw [dif_pos h]; simp [HeckeHom.homOfEq]
  inv_hom_id := by
    ext hYY; change (if hYX : Y.strands = X.strands then _ else 0) = (1 : StrandHecke R q Y.strands)
    rw [dif_pos h.symm]; simp [HeckeHom.homOfEq]

/-- Monoidal structure data on `HeckeCat R q`: `⟨m⟩ ⊗ ⟨k⟩ = ⟨m + k⟩`, unit `⟨0⟩`, horizontal
whiskerings via `shiftLeftAlg` and `shiftRightAlg`. -/
noncomputable instance : MonoidalCategoryStruct (HeckeCat R q) where
  tensorObj X Y := ⟨X.strands + Y.strands⟩
  tensorUnit := ⟨0⟩
  whiskerLeft X {Y₁ Y₂} g := ⟨fun h =>
    shiftLeftAlg R q X.strands Y₂.strands (g.toFun (Nat.add_left_cancel h))⟩
  whiskerRight {X₁ X₂} f Y := ⟨fun h =>
    shiftRightAlg R q X₂.strands Y.strands (f.toFun (Nat.add_right_cancel h))⟩
  tensorHom {X₁ Y₁ X₂ Y₂} f g := ⟨fun h =>
    if h₁ : X₁.strands = Y₁.strands then
      have h₂ : X₂.strands = Y₂.strands := by dsimp at h; omega
      shiftRightAlg R q Y₁.strands Y₂.strands (f.toFun h₁) *
        shiftLeftAlg R q Y₁.strands Y₂.strands (g.toFun h₂)
    else 0⟩
  associator X Y Z := isoOfStrandsEq R q (Nat.add_assoc X.strands Y.strands Z.strands)
  leftUnitor X := isoOfStrandsEq R q (Nat.zero_add X.strands)
  rightUnitor X := isoOfStrandsEq R q (Nat.add_zero X.strands)

@[simp]
private lemma heckeCat_tensorObj_strands (X Y : HeckeCat R q) :
    (X ⊗ Y).strands = X.strands + Y.strands := rfl

@[simp]
private lemma heckeCat_tensorUnit_strands :
    (𝟙_ (HeckeCat R q)).strands = 0 := rfl

/-- Full `MonoidalCategory` instance on `HeckeCat R q`, with interchange proved from the
bridge-separated far-commutation theorem `shiftRightAlg_commute_shiftLeftAlg`. -/
noncomputable instance : MonoidalCategory (HeckeCat R q) where
  tensorHom_def {X₁ Y₁ X₂ Y₂} f g := by
    ext h; simp only [heckeCat_tensorObj_strands] at h
    change (if h₁ : X₁.strands = Y₁.strands then _ else 0) =
      if hR : X₁.strands + X₂.strands = Y₁.strands + X₂.strands then _ else 0
    by_cases h₁ : X₁.strands = Y₁.strands
    · have h₂ : X₂.strands = Y₂.strands := by omega
      cases X₁; cases Y₁; cases X₂; cases Y₂; dsimp at h₁ h₂; cases h₁; cases h₂
      rw [dif_pos rfl, dif_pos rfl, castStrandAlg_apply_rfl]; rfl
    · have hR : ¬ X₁.strands + X₂.strands = Y₁.strands + X₂.strands := by omega
      rw [dif_neg h₁, dif_neg hR]
  id_tensorHom_id X₁ X₂ := by
    ext h
    change (if h₁ : X₁.strands = X₁.strands then
        shiftRightAlg R q X₁.strands X₂.strands 1 * shiftLeftAlg R q X₁.strands X₂.strands 1
      else 0) = (1 : StrandHecke R q _)
    simp
  tensorHom_comp_tensorHom {X₁ Y₁ Z₁ X₂ Y₂ Z₂} f₁ f₂ g₁ g₂ := by
    ext h; simp only [heckeCat_tensorObj_strands] at h
    change (if hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _ else 0) =
      if hXZ₁ : X₁.strands = Z₁.strands then _ else 0
    by_cases h₁ : X₁.strands = Y₁.strands
    · by_cases h₂ : X₂.strands = Y₂.strands
      · by_cases h₃ : Y₁.strands = Z₁.strands
        · have h₄ : Y₂.strands = Z₂.strands := by omega
          cases X₁; cases Y₁; cases Z₁; cases X₂; cases Y₂; cases Z₂
          dsimp at h₁ h₂ h₃ h₄; cases h₁; cases h₂; cases h₃; cases h₄
          dsimp at h ⊢
          change (if hXY : _ = _ then _ else 0) = if hXZ₁ : _ = _ then _ else 0
          rw [dif_pos rfl, dif_pos rfl]
          change castStrandAlg R q rfl
              (if h₁' : _ = _ then _ else 0) *
              (if h₃' : _ = _ then _ else 0) =
            shiftRightAlg R q _ _ (if h₁'' : _ = _ then _ else 0) *
              shiftLeftAlg R q _ _ (if h₂'' : _ = _ then _ else 0)
          rw [dif_pos rfl, dif_pos rfl, dif_pos rfl, dif_pos rfl, castStrandAlg_apply_rfl,
            map_mul, map_mul, castStrandAlg_apply_rfl, castStrandAlg_apply_rfl]
          dsimp
          calc
            (shiftRightAlg R q _ _ (f₁.toFun rfl) *
                shiftLeftAlg R q _ _ (f₂.toFun rfl)) *
              (shiftRightAlg R q _ _ (g₁.toFun rfl) *
                shiftLeftAlg R q _ _ (g₂.toFun rfl))
              = shiftRightAlg R q _ _ (f₁.toFun rfl) *
                  (shiftLeftAlg R q _ _ (f₂.toFun rfl) *
                    shiftRightAlg R q _ _ (g₁.toFun rfl)) *
                  shiftLeftAlg R q _ _ (g₂.toFun rfl) := by
                simp only [mul_assoc]
            _ = shiftRightAlg R q _ _ (f₁.toFun rfl) *
                  (shiftRightAlg R q _ _ (g₁.toFun rfl) *
                    shiftLeftAlg R q _ _ (f₂.toFun rfl)) *
                  shiftLeftAlg R q _ _ (g₂.toFun rfl) := by
                rw [← shiftRightAlg_commute_shiftLeftAlg]
            _ = (shiftRightAlg R q _ _ (f₁.toFun rfl) *
                  shiftRightAlg R q _ _ (g₁.toFun rfl)) *
                (shiftLeftAlg R q _ _ (f₂.toFun rfl) *
                  shiftLeftAlg R q _ _ (g₂.toFun rfl)) := by
                simp only [mul_assoc]
        · have hXZ₁ : ¬ X₁.strands = Z₁.strands := by omega
          by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
          · rw [dif_pos hXY, dif_neg hXZ₁]
            have hYZ : Y₁.strands + Y₂.strands = Z₁.strands + Z₂.strands := hXY.symm.trans h
            change castStrandAlg R q hYZ _ *
              (if h₃' : Y₁.strands = Z₁.strands then _ else 0) = 0
            rw [dif_neg h₃, mul_zero]
          · rw [dif_neg hXY, dif_neg hXZ₁]
      · have hXY : ¬ X₁.strands + X₂.strands = Y₁.strands + Y₂.strands := by omega
        rw [dif_neg hXY]
        by_cases hXZ₁ : X₁.strands = Z₁.strands
        · have hXZ₂ : X₂.strands = Z₂.strands := by omega
          rw [dif_pos hXZ₁]
          have hg₂ : (f₂ ≫ g₂).toFun hXZ₂ = 0 := by
            change (if h₂' : X₂.strands = Y₂.strands then _ else 0) = 0
            rw [dif_neg h₂]
          rw [hg₂, map_zero, mul_zero]
        · rw [dif_neg hXZ₁]
    · by_cases hXZ₁ : X₁.strands = Z₁.strands
      · rw [dif_pos hXZ₁]
        have hf₁ : (f₁ ≫ g₁).toFun hXZ₁ = 0 := by
          change (if h₁' : X₁.strands = Y₁.strands then _ else 0) = 0
          rw [dif_neg h₁]
        by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
        · rw [dif_pos hXY]
          change castStrandAlg R q _
            (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _ = _
          rw [dif_neg h₁, map_zero, zero_mul, hf₁, map_zero, zero_mul]
        · rw [dif_neg hXY, hf₁, map_zero, zero_mul]
      · rw [dif_neg hXZ₁]
        by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
        · rw [dif_pos hXY]
          change castStrandAlg R q _
            (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _ = 0
          rw [dif_neg h₁, map_zero, zero_mul]
        · rw [dif_neg hXY]
  whiskerLeft_id X Y := by
    ext h; change shiftLeftAlg R q X.strands Y.strands 1 = 1; exact map_one _
  id_whiskerRight X Y := by
    ext h; change shiftRightAlg R q X.strands Y.strands 1 = 1; exact map_one _
  associator_naturality {X₁ X₂ X₃ Y₁ Y₂ Y₃} f₁ f₂ f₃ := by
    ext h; simp only [heckeCat_tensorObj_strands] at h
    change (if hL : (X₁.strands + X₂.strands) + X₃.strands =
        (Y₁.strands + Y₂.strands) + Y₃.strands then _ else 0) =
      if hA : (X₁.strands + X₂.strands) + X₃.strands =
        X₁.strands + (X₂.strands + X₃.strands) then _ else 0
    have hA : (X₁.strands + X₂.strands) + X₃.strands =
        X₁.strands + (X₂.strands + X₃.strands) := Nat.add_assoc _ _ _
    rw [dif_pos hA]
    by_cases h₁ : X₁.strands = Y₁.strands
    · by_cases h₂ : X₂.strands = Y₂.strands
      · have h₃ : X₃.strands = Y₃.strands := by omega
        cases X₁; cases Y₁; cases X₂; cases Y₂; cases X₃; cases Y₃
        dsimp at h₁ h₂ h₃; cases h₁; cases h₂; cases h₃
        dsimp at h hA ⊢
        rw [dif_pos rfl]
        change castStrandAlg R q (Nat.add_assoc _ _ _)
          (if h₁₂ : _ = _ then _ else 0) * 1 =
          castStrandAlg R q _ 1 *
          (if h₁' : _ = _ then _ else 0)
        rw [dif_pos rfl, dif_pos rfl, map_one, one_mul, mul_one]
        change castStrandAlg R q (Nat.add_assoc _ _ _)
          (shiftRightAlg R q (_ + _) _
            (if h₁'' : _ = _ then _ else 0) *
            shiftLeftAlg R q (_ + _) _ (f₃.toFun rfl)) =
          shiftRightAlg R q _ (_ + _) (f₁.toFun rfl) *
            shiftLeftAlg R q _ (_ + _)
              (if h₂'' : _ = _ then _ else 0)
        rw [dif_pos rfl, dif_pos rfl]
        dsimp
        simp only [map_mul, cast_shiftRight_assoc, cast_shiftMid_assoc,
          cast_shiftLeft_assoc, mul_assoc]
      · have h₂₃ : ¬ X₂.strands = Y₂.strands := h₂
        by_cases hL : (X₁.strands + X₂.strands) + X₃.strands =
            (Y₁.strands + Y₂.strands) + Y₃.strands
        · rw [dif_pos hL]
          have h₁₂ : ¬ X₁.strands + X₂.strands = Y₁.strands + Y₂.strands := by omega
          change castStrandAlg R q _
            (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _ else 0) * 1 =
            castStrandAlg R q _ 1 *
            (if h₁' : X₁.strands = Y₁.strands then
              shiftRightAlg R q _ _ _ *
              shiftLeftAlg R q _ _ (if h₂' : X₂.strands = Y₂.strands then _ else 0)
            else 0)
          rw [dif_neg h₁₂, dif_pos h₁, dif_neg h₂₃, map_zero, zero_mul, map_zero, mul_zero, mul_zero]
        · rw [dif_neg hL]
          change 0 = castStrandAlg R q _ 1 *
            (if h₁' : X₁.strands = Y₁.strands then
              shiftRightAlg R q _ _ _ *
              shiftLeftAlg R q _ _ (if h₂' : X₂.strands = Y₂.strands then _ else 0)
            else 0)
          rw [dif_pos h₁, dif_neg h₂₃, map_zero, mul_zero, mul_zero]
    · by_cases hL : (X₁.strands + X₂.strands) + X₃.strands =
          (Y₁.strands + Y₂.strands) + Y₃.strands
      · rw [dif_pos hL]
        by_cases h₁₂ : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
        · change castStrandAlg R q _
            (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then
              shiftRightAlg R q _ _ (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _
            else 0) * 1 =
            castStrandAlg R q _ 1 * (if h₁'' : X₁.strands = Y₁.strands then _ else 0)
          rw [dif_pos h₁₂, dif_neg h₁, dif_neg h₁, map_zero, zero_mul, map_zero, zero_mul, mul_zero]
        · change castStrandAlg R q _
            (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _ else 0) * 1 =
            castStrandAlg R q _ 1 * (if h₁'' : X₁.strands = Y₁.strands then _ else 0)
          rw [dif_neg h₁₂, dif_neg h₁, map_zero, zero_mul, mul_zero]
      · rw [dif_neg hL]
        change 0 = castStrandAlg R q _ 1 * (if h₁'' : X₁.strands = Y₁.strands then _ else 0)
        rw [dif_neg h₁, mul_zero]
  leftUnitor_naturality {X Y} f := by
    ext h; simp only [heckeCat_tensorObj_strands, heckeCat_tensorUnit_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X; cases Y; dsimp at hXY; cases hXY
    change (if h₀ : 0 + _ = 0 + _ then _ else 0) =
      if h₁ : 0 + _ = _ then _ else 0
    rw [dif_pos rfl, dif_pos (Nat.zero_add _)]
    change castStrandAlg R q (Nat.zero_add _) (shiftLeftAlg R q 0 _ (f.toFun rfl)) * 1 =
      castStrandAlg R q _ 1 * f.toFun rfl
    rw [mul_one, map_one, one_mul, cast_shiftLeft_zero]
  rightUnitor_naturality {X Y} f := by
    ext h; simp only [heckeCat_tensorObj_strands, heckeCat_tensorUnit_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X; cases Y; dsimp at hXY; cases hXY
    change (if h₀ : _ + 0 = _ + 0 then _ else 0) =
      if h₁ : _ + 0 = _ then _ else 0
    rw [dif_pos rfl, dif_pos (Nat.add_zero _)]
    change castStrandAlg R q (Nat.add_zero _) (shiftRightAlg R q _ 0 (f.toFun rfl)) * 1 =
      castStrandAlg R q _ 1 * f.toFun rfl
    rw [mul_one, map_one, one_mul, cast_shiftRight_zero]
  pentagon W X Y Z := by
    ext h
    have h₁ : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ (X ⊗ Y)) ⊗ Z).strands := by dsimp; omega
    have h₂ : ((W ⊗ (X ⊗ Y)) ⊗ Z).strands = (W ⊗ ((X ⊗ Y) ⊗ Z)).strands := by dsimp; omega
    have h₃ : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ X) ⊗ (Y ⊗ Z)).strands := by dsimp; omega
    change (if h₁' : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ (X ⊗ Y)) ⊗ Z).strands then _
        else (0 : StrandHecke R q _)) =
      if h₃' : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ X) ⊗ (Y ⊗ Z)).strands then _
        else (0 : StrandHecke R q _)
    rw [dif_pos h₁, dif_pos h₃]
    change castStrandAlg R q _ (shiftRightAlg R q _ _ 1) *
      (if h₂' : ((W ⊗ (X ⊗ Y)) ⊗ Z).strands = (W ⊗ ((X ⊗ Y) ⊗ Z)).strands then _
        else (0 : StrandHecke R q _)) = castStrandAlg R q _ 1 * 1
    rw [dif_pos h₂]
    change castStrandAlg R q _ (shiftRightAlg R q _ _ 1) *
      (castStrandAlg R q _ 1 * shiftLeftAlg R q _ _ 1) = castStrandAlg R q _ 1 * 1
    simp
  triangle X Y := by
    ext h
    have h₁ : ((X ⊗ 𝟙_ (HeckeCat R q)) ⊗ Y).strands = (X ⊗ (𝟙_ (HeckeCat R q) ⊗ Y)).strands := by
      dsimp; omega
    change (if h₁' : ((X ⊗ 𝟙_ (HeckeCat R q)) ⊗ Y).strands =
        (X ⊗ (𝟙_ (HeckeCat R q) ⊗ Y)).strands then _ else (0 : StrandHecke R q _)) =
      shiftRightAlg R q _ _ 1
    rw [dif_pos h₁]
    change castStrandAlg R q _ 1 * shiftLeftAlg R q _ _ 1 = shiftRightAlg R q _ _ 1
    simp

/-- `MonoidalPreadditive` instance on `HeckeCat R q`. -/
noncomputable instance : MonoidalPreadditive (HeckeCat R q) where
  whiskerLeft_zero := by intro X Y Z; ext h; exact map_zero _
  zero_whiskerRight := by intro X Y Z; ext h; exact map_zero _
  whiskerLeft_add _ _ := by ext h; exact map_add _ _ _
  add_whiskerRight _ _ := by ext h; exact map_add _ _ _

/-- `MonoidalLinear R` instance on `HeckeCat R q`. -/
noncomputable instance : MonoidalLinear R (HeckeCat R q) where
  whiskerLeft_smul _ {_ _} _ _ := by ext h; exact map_smul _ _ _
  smul_whiskerRight _ {_ _} _ _ := by ext h; exact map_smul _ _ _

end MonoidalStructure

/-! ## §3. Explicit Block-Crossing Shuffle Braiding `β_{m, n}` & `BraidedCategory (HeckeCat R q)` -/

section BraidedStructure

variable (R : Type u) [CommRing R] (q : Rˣ)

/-- Totalized generator lookup returning `T_{idx} ∈ H_N(q)` when `idx < N - 1` and `1` otherwise,
avoiding dependent bound-proof arguments inside recursive shuffle words. -/
noncomputable def genOrOne (N idx : ℕ) : StrandHecke R q N :=
  if h : idx < N - 1 then gen R q N ⟨idx, h⟩ else 1

/-- Totalized inverse-generator lookup returning `T_{idx}⁻¹ ∈ H_N(q)` when `idx < N - 1` and `1` otherwise. -/
noncomputable def genInvOrOne (N idx : ℕ) : StrandHecke R q N :=
  if h : idx < N - 1 then genInv R q N ⟨idx, h⟩ else 1

@[simp]
private lemma genOrOne_of_lt {N idx : ℕ} (h : idx < N - 1) :
    genOrOne R q N idx = gen R q N ⟨idx, h⟩ := dif_pos h

@[simp]
private lemma genOrOne_mul_genInvOrOne (N idx : ℕ) :
    genOrOne R q N idx * genInvOrOne R q N idx = 1 := by
  unfold genOrOne genInvOrOne
  split_ifs with h
  · exact gen_mul_genInv R q N ⟨idx, h⟩
  · exact mul_one 1

@[simp]
private lemma genInvOrOne_mul_genOrOne (N idx : ℕ) :
    genInvOrOne R q N idx * genOrOne R q N idx = 1 := by
  unfold genOrOne genInvOrOne
  split_ifs with h
  · exact genInv_mul_gen R q N ⟨idx, h⟩
  · exact mul_one 1

private lemma genOrOne_commute {N i j : ℕ} (h : i + 2 ≤ j ∨ j + 2 ≤ i) :
    genOrOne R q N i * genOrOne R q N j = genOrOne R q N j * genOrOne R q N i := by
  unfold genOrOne
  split_ifs with hi hj hj
  · exact gen_commute_symm R q N ⟨i, hi⟩ ⟨j, hj⟩ h
  · rw [mul_one, one_mul]
  · rw [one_mul, mul_one]
  · rfl

private lemma genOrOne_braid {N i : ℕ} (hi : i + 1 < N - 1) :
    genOrOne R q N i * genOrOne R q N (i + 1) * genOrOne R q N i =
      genOrOne R q N (i + 1) * genOrOne R q N i * genOrOne R q N (i + 1) := by
  have hi0 : i < N - 1 := by omega
  rw [genOrOne_of_lt R q hi0, genOrOne_of_lt R q hi]
  exact gen_braid R q N ⟨i, hi0⟩ hi

/-- Single-strand right-moving crossing row `T_s T_{s+1} ⋯ T_{s+n-1} ∈ H_N(q)`. -/
noncomputable def rowRight (N s : ℕ) : ℕ → StrandHecke R q N
  | 0 => 1
  | k + 1 => rowRight N s k * genOrOne R q N (s + k)

/-- Explicit inverse `T_{s+n-1}⁻¹ ⋯ T_s⁻¹ ∈ H_N(q)` of `rowRight`. -/
noncomputable def rowRightInv (N s : ℕ) : ℕ → StrandHecke R q N
  | 0 => 1
  | k + 1 => genInvOrOne R q N (s + k) * rowRightInv N s k

/-- Block-crossing shuffle word `c_{m, n} ∈ H_N(q)` passing `m` left strands over `n` right strands. -/
noncomputable def blockBraid (N : ℕ) : ℕ → ℕ → StrandHecke R q N
  | 0, _ => 1
  | m + 1, n => rowRight R q N m n * blockBraid N m n

/-- Explicit two-sided inverse `c_{m, n}⁻¹ ∈ H_N(q)` of `blockBraid`. -/
noncomputable def blockBraidInv (N : ℕ) : ℕ → ℕ → StrandHecke R q N
  | 0, _ => 1
  | m + 1, n => blockBraidInv N m n * rowRightInv R q N m n

/-- Offset-shifted block-crossing shuffle word at strand offset `off`. -/
noncomputable def shiftedBlockBraid (N off : ℕ) : ℕ → ℕ → StrandHecke R q N
  | 0, _ => 1
  | m + 1, n => rowRight R q N (off + m) n * shiftedBlockBraid N off m n

@[simp]
private lemma shiftedBlockBraid_zero (N m n : ℕ) :
    shiftedBlockBraid R q N 0 m n = blockBraid R q N m n := by
  induction m with
  | zero => rfl
  | succ m ih => simp [shiftedBlockBraid, blockBraid, ih]

/-- Right inverse identity `rowRight * rowRightInv = 1`. -/
@[simp]
theorem rowRight_mul_rowRightInv (N s n : ℕ) :
    rowRight R q N s n * rowRightInv R q N s n = 1 := by
  induction n with
  | zero => simp [rowRight, rowRightInv]
  | succ k ih =>
    calc rowRight R q N s k * genOrOne R q N (s + k) *
          (genInvOrOne R q N (s + k) * rowRightInv R q N s k)
        = rowRight R q N s k * (genOrOne R q N (s + k) * genInvOrOne R q N (s + k)) *
            rowRightInv R q N s k := by simp only [mul_assoc]
      _ = 1 := by rw [genOrOne_mul_genInvOrOne, mul_one, ih]

/-- Left inverse identity `rowRightInv * rowRight = 1`. -/
@[simp]
theorem rowRightInv_mul_rowRight (N s n : ℕ) :
    rowRightInv R q N s n * rowRight R q N s n = 1 := by
  induction n with
  | zero => simp [rowRight, rowRightInv]
  | succ k ih =>
    calc genInvOrOne R q N (s + k) * rowRightInv R q N s k *
          (rowRight R q N s k * genOrOne R q N (s + k))
        = genInvOrOne R q N (s + k) * (rowRightInv R q N s k * rowRight R q N s k) *
            genOrOne R q N (s + k) := by simp only [mul_assoc]
      _ = 1 := by rw [ih, mul_one, genInvOrOne_mul_genOrOne]

/-- **Explicit Right Inverse of Shuffle Braiding (`blockBraid_mul_blockBraidInv`):**
`c_{m, n} * c_{m, n}⁻¹ = 1` in `H_N(q)` for all `N, m, n : ℕ`. -/
@[simp]
theorem blockBraid_mul_blockBraidInv (N m n : ℕ) :
    blockBraid R q N m n * blockBraidInv R q N m n = 1 := by
  induction m with
  | zero => simp [blockBraid, blockBraidInv]
  | succ m ih =>
    calc rowRight R q N m n * blockBraid R q N m n *
          (blockBraidInv R q N m n * rowRightInv R q N m n)
        = rowRight R q N m n * (blockBraid R q N m n * blockBraidInv R q N m n) *
            rowRightInv R q N m n := by simp only [mul_assoc]
      _ = 1 := by rw [ih, mul_one, rowRight_mul_rowRightInv]

/-- **Explicit Left Inverse of Shuffle Braiding (`blockBraidInv_mul_blockBraid`):**
`c_{m, n}⁻¹ * c_{m, n} = 1` in `H_N(q)` for all `N, m, n : ℕ`. -/
@[simp]
theorem blockBraidInv_mul_blockBraid (N m n : ℕ) :
    blockBraidInv R q N m n * blockBraid R q N m n = 1 := by
  induction m with
  | zero => simp [blockBraid, blockBraidInv]
  | succ m ih =>
    calc blockBraidInv R q N m n * rowRightInv R q N m n *
          (rowRight R q N m n * blockBraid R q N m n)
        = blockBraidInv R q N m n * (rowRightInv R q N m n * rowRight R q N m n) *
            blockBraid R q N m n := by simp only [mul_assoc]
      _ = 1 := by rw [rowRightInv_mul_rowRight, mul_one, ih]

private lemma castStrandAlg_genOrOne {N₁ N₂ : ℕ} (h : N₁ = N₂) (idx : ℕ) :
    castStrandAlg R q h (genOrOne R q N₁ idx) = genOrOne R q N₂ idx := by
  unfold genOrOne
  split_ifs with h₁ h₂ h₂
  · exact castStrandAlg_gen R q h ⟨idx, h₁⟩
  · omega
  · omega
  · exact map_one _

private lemma castStrandAlg_rowRight {N₁ N₂ : ℕ} (h : N₁ = N₂) (s n : ℕ) :
    castStrandAlg R q h (rowRight R q N₁ s n) = rowRight R q N₂ s n := by
  induction n with
  | zero => simp [rowRight]
  | succ k ih => simp [rowRight, map_mul, ih, castStrandAlg_genOrOne]

private lemma castStrandAlg_blockBraid {N₁ N₂ : ℕ} (h : N₁ = N₂) (m n : ℕ) :
    castStrandAlg R q h (blockBraid R q N₁ m n) = blockBraid R q N₂ m n := by
  induction m with
  | zero => simp [blockBraid]
  | succ m ih => simp [blockBraid, map_mul, castStrandAlg_rowRight, ih]

private lemma shiftRightAlg_rowRight (A B s n : ℕ) (hs : s + n ≤ A - 1 ∨ n = 0) :
    shiftRightAlg R q A B (rowRight R q A s n) = rowRight R q (A + B) s n := by
  induction n with
  | zero => simp [rowRight]
  | succ k ih =>
    have hsk : s + k < A - 1 := by rcases hs with h | h <;> omega
    have hsk' : s + k < (A + B) - 1 := by omega
    rw [rowRight, map_mul, ih (Or.inl (by omega)), genOrOne_of_lt R q hsk,
      shiftRightAlg_gen, rowRight, genOrOne_of_lt R q hsk']

private lemma shiftRightAlg_blockBraid (A B m n : ℕ) (hm : m + n ≤ A) :
    shiftRightAlg R q A B (blockBraid R q A m n) = blockBraid R q (A + B) m n := by
  induction m with
  | zero => simp [blockBraid]
  | succ m ih =>
    have hs : m + n ≤ A - 1 ∨ n = 0 := by
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · exact Or.inr rfl
      · exact Or.inl (by omega)
    simp [blockBraid, map_mul, shiftRightAlg_rowRight R q A B m n hs, ih (by omega)]

private lemma shiftLeftAlg_rowRight (C A s n : ℕ) (hs : s + n ≤ A - 1 ∨ n = 0) :
    shiftLeftAlg R q C A (rowRight R q A s n) = rowRight R q (C + A) (C + s) n := by
  induction n with
  | zero => simp [rowRight]
  | succ k ih =>
    have hsk : s + k < A - 1 := by rcases hs with h | h <;> omega
    have hsk' : C + s + k < (C + A) - 1 := by omega
    have hadd : C + (s + k) = C + s + k := by omega
    rw [rowRight, map_mul, ih (Or.inl (by omega)), genOrOne_of_lt R q hsk,
      shiftLeftAlg_gen, rowRight, genOrOne_of_lt R q hsk']
    congr 2
    apply Fin.ext; dsimp; exact hadd

private lemma shiftLeftAlg_blockBraid (C A m n : ℕ) (hm : m + n ≤ A) :
    shiftLeftAlg R q C A (blockBraid R q A m n) = shiftedBlockBraid R q (C + A) C m n := by
  induction m with
  | zero => simp [blockBraid, shiftedBlockBraid]
  | succ m ih =>
    have hs : m + n ≤ A - 1 ∨ n = 0 := by
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · exact Or.inr rfl
      · exact Or.inl (by omega)
    simp [blockBraid, shiftedBlockBraid, map_mul,
      shiftLeftAlg_rowRight R q C A m n hs, ih (by omega)]

/-- **Reverse Hexagon Word Identity (`blockBraid_add_left`):**
`c_{m + k, n} = (id_m ⊗ c_{k, n}) * (c_{m, n} ⊗ id_k)` in `H_N(q)`. -/
theorem blockBraid_add_left (N m k n : ℕ) :
    blockBraid R q N (m + k) n =
      shiftedBlockBraid R q N m k n * blockBraid R q N m n := by
  induction k with
  | zero => simp [shiftedBlockBraid]
  | succ k ih =>
    rw [Nat.add_succ, blockBraid, shiftedBlockBraid, ih, mul_assoc]

/-- Concatenation of single-strand right-moving crossing rows. -/
theorem rowRight_add (N s n k : ℕ) :
    rowRight R q N s (n + k) = rowRight R q N s n * rowRight R q N (s + n) k := by
  induction k with
  | zero => simp [rowRight]
  | succ k ih =>
    have hidx : s + (n + k) = s + n + k := by omega
    rw [Nat.add_succ, rowRight, ih, rowRight, hidx, mul_assoc]

private lemma genOrOne_commute_rowRight_above {N j s k : ℕ} (h : j + 2 ≤ s) :
    rowRight R q N s k * genOrOne R q N j = genOrOne R q N j * rowRight R q N s k := by
  induction k with
  | zero => simp [rowRight]
  | succ k ih =>
    rw [rowRight, mul_assoc, genOrOne_commute R q (Or.inr (by omega)), ← mul_assoc, ih, mul_assoc]

private lemma rowRight_commute_rowRight_below {N s k t l : ℕ} (h : t + l < s) :
    rowRight R q N s k * rowRight R q N t l = rowRight R q N t l * rowRight R q N s k := by
  induction l with
  | zero => simp [rowRight]
  | succ l ih =>
    rw [rowRight, ← mul_assoc, ih (by omega), mul_assoc,
      genOrOne_commute_rowRight_above R q (by omega), ← mul_assoc]

private lemma rowRight_commute_blockBraid {N s k m n : ℕ} (h : m + n ≤ s) :
    rowRight R q N s k * blockBraid R q N m n = blockBraid R q N m n * rowRight R q N s k := by
  induction m with
  | zero => simp [blockBraid]
  | succ m ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · simp [blockBraid, rowRight, ih (by omega)]
    · rw [blockBraid, ← mul_assoc, rowRight_commute_rowRight_below R q (by omega),
        mul_assoc, ih (by omega), ← mul_assoc]

/-- **Forward Hexagon Word Identity (`blockBraid_add_right`):**
`c_{m, n + k} = (c_{m, n} ⊗ id_k) * (id_n ⊗ c_{m, k})` in `H_N(q)`. -/
theorem blockBraid_add_right (N m n k : ℕ) :
    blockBraid R q N m (n + k) =
      blockBraid R q N m n * shiftedBlockBraid R q N n m k := by
  induction m with
  | zero => simp [blockBraid, shiftedBlockBraid]
  | succ m ih =>
    rw [blockBraid, blockBraid, shiftedBlockBraid, rowRight_add, ih, Nat.add_comm n m]
    calc (rowRight R q N m n * rowRight R q N (m + n) k) *
          (blockBraid R q N m n * shiftedBlockBraid R q N n m k)
        = rowRight R q N m n * (rowRight R q N (m + n) k * blockBraid R q N m n) *
            shiftedBlockBraid R q N n m k := by simp only [mul_assoc]
      _ = rowRight R q N m n * (blockBraid R q N m n * rowRight R q N (m + n) k) *
            shiftedBlockBraid R q N n m k := by
          rw [rowRight_commute_blockBraid R q le_rfl]
      _ = (rowRight R q N m n * blockBraid R q N m n) *
            (rowRight R q N (m + n) k * shiftedBlockBraid R q N n m k) := by
          simp only [mul_assoc]

private lemma genOrOne_commute_rowRight_below {N j s k : ℕ} (h : s + k < j) :
    genOrOne R q N j * rowRight R q N s k = rowRight R q N s k * genOrOne R q N j := by
  induction k with
  | zero => simp [rowRight]
  | succ k ih =>
    rw [rowRight, ← mul_assoc, ih (by omega), mul_assoc,
      genOrOne_commute R q (Or.inr (by omega)), ← mul_assoc]

private lemma genOrOne_mul_rowRight {N s t k : ℕ} (hst : s ≤ t) (htk : t + 1 < s + k)
    (hN : s + k < N) :
    genOrOne R q N (t + 1) * rowRight R q N s k = rowRight R q N s k * genOrOne R q N t := by
  induction k with
  | zero => omega
  | succ k₁ ih =>
    rcases lt_or_ge (t + 1) (s + k₁) with hlt | hge
    · rw [rowRight, ← mul_assoc, ih hlt (by omega), mul_assoc,
        genOrOne_commute R q (Or.inl (by omega)), ← mul_assoc]
    · obtain ⟨k₂, rfl⟩ : ∃ k₂, k₁ = k₂ + 1 := ⟨k₁ - 1, by omega⟩
      obtain rfl : t = s + k₂ := by omega
      have hidx : s + (k₂ + 1) = s + k₂ + 1 := by omega
      have hbr : s + k₂ + 1 < N - 1 := by omega
      rw [rowRight, rowRight, hidx]
      calc genOrOne R q N (s + k₂ + 1) *
            (rowRight R q N s k₂ * genOrOne R q N (s + k₂) * genOrOne R q N (s + k₂ + 1))
          = (genOrOne R q N (s + k₂ + 1) * rowRight R q N s k₂) *
              genOrOne R q N (s + k₂) * genOrOne R q N (s + k₂ + 1) := by
            simp only [mul_assoc]
        _ = rowRight R q N s k₂ *
              (genOrOne R q N (s + k₂ + 1) * genOrOne R q N (s + k₂) *
                genOrOne R q N (s + k₂ + 1)) := by
            rw [genOrOne_commute_rowRight_below R q (by omega)]
            simp only [mul_assoc]
        _ = rowRight R q N s k₂ *
              (genOrOne R q N (s + k₂) * genOrOne R q N (s + k₂ + 1) *
                genOrOne R q N (s + k₂)) := by
            rw [(genOrOne_braid R q hbr).symm]
        _ = rowRight R q N s k₂ * genOrOne R q N (s + k₂) *
              genOrOne R q N (s + k₂ + 1) * genOrOne R q N (s + k₂) := by
            simp only [mul_assoc]

private lemma genOrOne_mul_blockBraid_right {N m n i : ℕ} (hi : i + 1 < n) (hN : m + n ≤ N) :
    genOrOne R q N (m + i) * blockBraid R q N m n =
      blockBraid R q N m n * genOrOne R q N i := by
  induction m with
  | zero => simp [blockBraid]
  | succ m ih =>
    have hidx : m + 1 + i = (m + i) + 1 := by omega
    rw [blockBraid, hidx, ← mul_assoc,
      genOrOne_mul_rowRight R q (by omega) (by omega) (by omega),
      mul_assoc, ih (by omega), ← mul_assoc]

private lemma shiftLeftAlg_mul_blockBraid (m n : ℕ) (y : StrandHecke R q n) :
    shiftLeftAlg R q m n y * blockBraid R q (m + n) m n =
      blockBraid R q (m + n) m n *
        castStrandAlg R q (Nat.add_comm n m) (shiftRightAlg R q n m y) := by
  have hy : y ∈ Algebra.adjoin R (Set.range (gen R q n)) := by
    rw [adjoin_gen_eq_top]; trivial
  induction hy using Algebra.adjoin_induction with
  | mem b hb =>
    obtain ⟨i, rfl⟩ := hb
    have hi : i.val + 1 < n := by omega
    have hmi : m + i.val < (m + n) - 1 := by omega
    have hiN : i.val < (m + n) - 1 := by omega
    rw [shiftLeftAlg_gen, shiftRightAlg_gen, castStrandAlg_gen,
      ← genOrOne_of_lt R q hmi, ← genOrOne_of_lt R q hiN]
    exact genOrOne_mul_blockBraid_right R q hi le_rfl
  | algebraMap r =>
    simp only [AlgHom.commutes]
    rw [Algebra.commutes r (blockBraid R q (m + n) m n)]
  | add u v _ _ ihu ihv =>
    rw [map_add, add_mul, ihu, ihv, map_add, map_add, mul_add]
  | mul u v _ _ ihu ihv =>
    rw [map_mul, mul_assoc, ihv, ← mul_assoc, ihu, mul_assoc, map_mul, map_mul]

private lemma shiftedBlockBraid_one_commute_above {N off m j : ℕ} (hj : off + m < j) :
    genOrOne R q N j * shiftedBlockBraid R q N off m 1 =
      shiftedBlockBraid R q N off m 1 * genOrOne R q N j := by
  induction m with
  | zero => simp [shiftedBlockBraid]
  | succ m₁ ih =>
    have hr : rowRight R q N (off + m₁) 1 = genOrOne R q N (off + m₁) := by
      simp [rowRight]
    rw [shiftedBlockBraid, hr, ← mul_assoc,
      genOrOne_commute R q (Or.inr (by omega)), mul_assoc, ih (by omega), ← mul_assoc]

private lemma genOrOne_mul_shiftedBlockBraid_one {N off m i : ℕ} (hi : i + 1 < m)
    (hN : off + m < N) :
    genOrOne R q N (off + i) * shiftedBlockBraid R q N off m 1 =
      shiftedBlockBraid R q N off m 1 * genOrOne R q N (off + i + 1) := by
  induction m with
  | zero => omega
  | succ m₁ ih =>
    have hr : rowRight R q N (off + m₁) 1 = genOrOne R q N (off + m₁) := by
      simp [rowRight]
    rcases lt_or_ge (i + 1) m₁ with hlt | hge
    · rw [shiftedBlockBraid, hr, ← mul_assoc,
        genOrOne_commute R q (Or.inl (by omega)), mul_assoc, ih hlt (by omega), ← mul_assoc]
    · have hm₁ : m₁ = i + 1 := by omega
      subst hm₁
      have hr' : rowRight R q N (off + i) 1 = genOrOne R q N (off + i) := by
        simp [rowRight]
      have hidx : off + (i + 1) = off + i + 1 := by omega
      have hbr : off + i + 1 < N - 1 := by omega
      rw [shiftedBlockBraid, hr, shiftedBlockBraid, hr', hidx]
      calc genOrOne R q N (off + i) *
            (genOrOne R q N (off + i + 1) *
              (genOrOne R q N (off + i) * shiftedBlockBraid R q N off i 1))
          = (genOrOne R q N (off + i) * genOrOne R q N (off + i + 1) *
              genOrOne R q N (off + i)) * shiftedBlockBraid R q N off i 1 := by
            simp only [mul_assoc]
        _ = (genOrOne R q N (off + i + 1) * genOrOne R q N (off + i) *
              genOrOne R q N (off + i + 1)) * shiftedBlockBraid R q N off i 1 := by
            rw [genOrOne_braid R q hbr]
        _ = genOrOne R q N (off + i + 1) *
              (genOrOne R q N (off + i) *
                (genOrOne R q N (off + i + 1) * shiftedBlockBraid R q N off i 1)) := by
            simp only [mul_assoc]
        _ = genOrOne R q N (off + i + 1) *
              (genOrOne R q N (off + i) *
                (shiftedBlockBraid R q N off i 1 * genOrOne R q N (off + i + 1))) := by
            rw [shiftedBlockBraid_one_commute_above R q (by omega)]
        _ = (genOrOne R q N (off + i + 1) *
              (genOrOne R q N (off + i) * shiftedBlockBraid R q N off i 1)) *
              genOrOne R q N (off + i + 1) := by
            simp only [mul_assoc]

private lemma genOrOne_mul_blockBraid_left {N m n i : ℕ} (hi : i + 1 < m) (hN : m + n ≤ N) :
    genOrOne R q N i * blockBraid R q N m n =
      blockBraid R q N m n * genOrOne R q N (n + i) := by
  induction n with
  | zero =>
    have hr0 : ∀ a, rowRight R q N a 0 = 1 := fun _ => rfl
    have hb0 : ∀ a, blockBraid R q N a 0 = 1 := by
      intro a; induction a with
      | zero => rfl
      | succ a iha => simp [blockBraid, hr0, iha]
    simp [hb0]
  | succ n ih =>
    have hidx : n + 1 + i = n + i + 1 := by omega
    rw [blockBraid_add_right R q N m n 1, ← mul_assoc, ih (by omega), mul_assoc,
      genOrOne_mul_shiftedBlockBraid_one R q hi (by omega), hidx, ← mul_assoc]

private lemma shiftRightAlg_mul_blockBraid (m n : ℕ) (x : StrandHecke R q m) :
    shiftRightAlg R q m n x * blockBraid R q (m + n) m n =
      blockBraid R q (m + n) m n *
        castStrandAlg R q (Nat.add_comm n m) (shiftLeftAlg R q n m x) := by
  have hx : x ∈ Algebra.adjoin R (Set.range (gen R q m)) := by
    rw [adjoin_gen_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem a ha =>
    obtain ⟨i, rfl⟩ := ha
    have hi : i.val + 1 < m := by omega
    have hiN : i.val < (m + n) - 1 := by omega
    have hni : n + i.val < (m + n) - 1 := by omega
    rw [shiftRightAlg_gen, shiftLeftAlg_gen, castStrandAlg_gen,
      ← genOrOne_of_lt R q hiN, ← genOrOne_of_lt R q hni]
    exact genOrOne_mul_blockBraid_left R q hi le_rfl
  | algebraMap r =>
    simp only [AlgHom.commutes]
    rw [Algebra.commutes r (blockBraid R q (m + n) m n)]
  | add u v _ _ ihu ihv =>
    rw [map_add, add_mul, ihu, ihv, map_add, map_add, mul_add]
  | mul u v _ _ ihu ihv =>
    rw [map_mul, mul_assoc, ihv, ← mul_assoc, ihu, mul_assoc, map_mul, map_mul]

/-- Explicit block-crossing braiding isomorphism `β_{X, Y} : X ⊗ Y ≅ Y ⊗ X` in `HeckeCat R q`. -/
noncomputable def heckeBraidingIso (X Y : HeckeCat R q) : X ⊗ Y ≅ Y ⊗ X where
  hom := ⟨fun _ => blockBraid R q (Y.strands + X.strands) X.strands Y.strands⟩
  inv := ⟨fun _ => blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands⟩
  hom_inv_id := by
    ext h
    have hcomm : X.strands + Y.strands = Y.strands + X.strands := Nat.add_comm _ _
    change (if h' : X.strands + Y.strands = Y.strands + X.strands then _ else 0) = 1
    rw [dif_pos hcomm]
    change castStrandAlg R q _ (blockBraid R q _ X.strands Y.strands) *
      blockBraidInv R q _ X.strands Y.strands = 1
    rw [castStrandAlg_blockBraid, blockBraid_mul_blockBraidInv]
  inv_hom_id := by
    ext h
    have hcomm : Y.strands + X.strands = X.strands + Y.strands := Nat.add_comm _ _
    change (if h' : Y.strands + X.strands = X.strands + Y.strands then _ else 0) = 1
    rw [dif_pos hcomm]
    change castStrandAlg R q hcomm.symm
        (blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands) *
      blockBraid R q (Y.strands + X.strands) X.strands Y.strands = 1
    have hcast : castStrandAlg R q hcomm.symm
        (blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands) =
        blockBraidInv R q (Y.strands + X.strands) X.strands Y.strands := by
      have hid := congrArg (castStrandAlg R q hcomm.symm)
        (blockBraid_mul_blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands)
      rw [map_mul, map_one, castStrandAlg_blockBraid] at hid
      calc castStrandAlg R q hcomm.symm
            (blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands)
          = blockBraidInv R q (Y.strands + X.strands) X.strands Y.strands *
              (blockBraid R q (Y.strands + X.strands) X.strands Y.strands *
                castStrandAlg R q hcomm.symm
                  (blockBraidInv R q (X.strands + Y.strands) X.strands Y.strands)) := by
            rw [← mul_assoc, blockBraidInv_mul_blockBraid, one_mul]
        _ = blockBraidInv R q (Y.strands + X.strands) X.strands Y.strands := by
            rw [hid, mul_one]
    rw [hcast, blockBraidInv_mul_blockBraid]

private lemma castStrandAlg_shiftedBlockBraid {N₁ N₂ : ℕ} (h : N₁ = N₂) (off m n : ℕ) :
    castStrandAlg R q h (shiftedBlockBraid R q N₁ off m n) =
      shiftedBlockBraid R q N₂ off m n := by
  cases h; exact castStrandAlg_apply_rfl R q _

/-- **Main Categorical Theorem (`BraidedCategory (HeckeCat R q)`):**
The graded Iwahori–Hecke category `HeckeCat R q` over any commutative ring `R` and unit `q : Rˣ`
is a genuine `CategoryTheory.BraidedCategory`, satisfying left/right naturality and forward/reverse
hexagon coherence for all strand counts `m, n, k : ℕ`. -/
noncomputable instance : BraidedCategory (HeckeCat R q) where
  braiding := heckeBraidingIso R q
  braiding_naturality_right X {Y Z} f := by
    ext h; simp only [heckeCat_tensorObj_strands] at h
    have hYZ : Y.strands = Z.strands := by omega
    cases Y with | mk n =>
    cases Z with | mk n' =>
    dsimp at hYZ; cases hYZ
    have hcomm : X.strands + n = n + X.strands := Nat.add_comm _ _
    change (if h₁ : X.strands + n = X.strands + n then _ else 0) =
      if h₂ : X.strands + n = n + X.strands then _ else 0
    rw [dif_pos rfl, dif_pos hcomm]
    change castStrandAlg R q hcomm (shiftLeftAlg R q X.strands n (f.toFun rfl)) *
        blockBraid R q (n + X.strands) X.strands n =
      castStrandAlg R q rfl (blockBraid R q (n + X.strands) X.strands n) *
        shiftRightAlg R q n X.strands (f.toFun rfl)
    rw [castStrandAlg_apply_rfl]
    have key := congrArg (castStrandAlg R q hcomm)
      (shiftLeftAlg_mul_blockBraid R q X.strands n (f.toFun rfl))
    simpa only [map_mul, castStrandAlg_blockBraid, castStrandAlg_castStrandAlg,
      castStrandAlg_apply_rfl] using key
  braiding_naturality_left {X Y} f Z := by
    ext h; simp only [heckeCat_tensorObj_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X with | mk m =>
    cases Y with | mk m' =>
    dsimp at hXY; cases hXY
    have hcomm : m + Z.strands = Z.strands + m := Nat.add_comm _ _
    change (if h₁ : m + Z.strands = m + Z.strands then _ else 0) =
      if h₂ : m + Z.strands = Z.strands + m then _ else 0
    rw [dif_pos rfl, dif_pos hcomm]
    change castStrandAlg R q hcomm (shiftRightAlg R q m Z.strands (f.toFun rfl)) *
        blockBraid R q (Z.strands + m) m Z.strands =
      castStrandAlg R q rfl (blockBraid R q (Z.strands + m) m Z.strands) *
        shiftLeftAlg R q Z.strands m (f.toFun rfl)
    rw [castStrandAlg_apply_rfl]
    have key := congrArg (castStrandAlg R q hcomm)
      (shiftRightAlg_mul_blockBraid R q m Z.strands (f.toFun rfl))
    simpa only [map_mul, castStrandAlg_blockBraid, castStrandAlg_castStrandAlg,
      castStrandAlg_apply_rfl] using key
  hexagon_forward X Y Z := by
    ext h
    let m := X.strands; let n := Y.strands; let k := Z.strands
    have h₁ : ((X ⊗ Y) ⊗ Z).strands = (X ⊗ (Y ⊗ Z)).strands := Nat.add_assoc m n k
    have h₂ : (X ⊗ (Y ⊗ Z)).strands = ((Y ⊗ Z) ⊗ X).strands := Nat.add_comm m (n + k)
    have h₃ : ((X ⊗ Y) ⊗ Z).strands = ((Y ⊗ X) ⊗ Z).strands := by dsimp; omega
    have h₄ : ((Y ⊗ X) ⊗ Z).strands = (Y ⊗ (X ⊗ Z)).strands := Nat.add_assoc n m k
    change (if ha : ((X ⊗ Y) ⊗ Z).strands = (X ⊗ (Y ⊗ Z)).strands then _
        else (0 : StrandHecke R q _)) =
      if hb : ((X ⊗ Y) ⊗ Z).strands = ((Y ⊗ X) ⊗ Z).strands then _
        else (0 : StrandHecke R q _)
    rw [dif_pos h₁, dif_pos h₃]
    change castStrandAlg R q _ 1 *
        (if ha' : (X ⊗ (Y ⊗ Z)).strands = ((Y ⊗ Z) ⊗ X).strands then _
          else (0 : StrandHecke R q _)) =
      castStrandAlg R q _
        (shiftRightAlg R q (n + m) k (blockBraid R q (n + m) m n)) *
        (if hb' : ((Y ⊗ X) ⊗ Z).strands = (Y ⊗ (X ⊗ Z)).strands then _
          else (0 : StrandHecke R q _))
    rw [dif_pos h₂, dif_pos h₄]
    change castStrandAlg R q _ 1 *
        (castStrandAlg R q _ (blockBraid R q ((n + k) + m) m (n + k)) * 1) =
      castStrandAlg R q _
        (shiftRightAlg R q (n + m) k (blockBraid R q (n + m) m n)) *
        (castStrandAlg R q _ 1 *
          shiftLeftAlg R q n (k + m) (blockBraid R q (k + m) m k))
    simp only [map_one, one_mul, mul_one, castStrandAlg_blockBraid]
    rw [shiftRightAlg_blockBraid R q (n + m) k m n (by omega),
      castStrandAlg_blockBraid,
      shiftLeftAlg_blockBraid R q n (k + m) m k (by omega)]
    dsimp [m, n, k]
    exact blockBraid_add_right R q (Y.strands + (Z.strands + X.strands)) X.strands Y.strands Z.strands
  hexagon_reverse X Y Z := by
    ext h
    let m := X.strands; let k := Y.strands; let n := Z.strands
    have h₁ : (X ⊗ (Y ⊗ Z)).strands = ((X ⊗ Y) ⊗ Z).strands := (Nat.add_assoc m k n).symm
    have h₂ : ((X ⊗ Y) ⊗ Z).strands = (Z ⊗ (X ⊗ Y)).strands := Nat.add_comm (m + k) n
    have h₃ : (X ⊗ (Y ⊗ Z)).strands = (X ⊗ (Z ⊗ Y)).strands := by dsimp; omega
    have h₄ : (X ⊗ (Z ⊗ Y)).strands = ((X ⊗ Z) ⊗ Y).strands := (Nat.add_assoc m n k).symm
    change (if ha : (X ⊗ (Y ⊗ Z)).strands = ((X ⊗ Y) ⊗ Z).strands then _
        else (0 : StrandHecke R q _)) =
      if hb : (X ⊗ (Y ⊗ Z)).strands = (X ⊗ (Z ⊗ Y)).strands then _
        else (0 : StrandHecke R q _)
    rw [dif_pos h₁, dif_pos h₃]
    change castStrandAlg R q _ 1 *
        (if ha' : ((X ⊗ Y) ⊗ Z).strands = (Z ⊗ (X ⊗ Y)).strands then _
          else (0 : StrandHecke R q _)) =
      castStrandAlg R q _
        (shiftLeftAlg R q m (n + k) (blockBraid R q (n + k) k n)) *
        (if hb' : (X ⊗ (Z ⊗ Y)).strands = ((X ⊗ Z) ⊗ Y).strands then _
          else (0 : StrandHecke R q _))
    rw [dif_pos h₂, dif_pos h₄]
    change castStrandAlg R q _ 1 *
        (castStrandAlg R q _ (blockBraid R q (n + (m + k)) (m + k) n) * 1) =
      castStrandAlg R q _
        (shiftLeftAlg R q m (n + k) (blockBraid R q (n + k) k n)) *
        (castStrandAlg R q _ 1 *
          shiftRightAlg R q (n + m) k (blockBraid R q (n + m) m n))
    simp only [map_one, one_mul, mul_one, castStrandAlg_blockBraid]
    rw [shiftLeftAlg_blockBraid R q m (n + k) k n (by omega),
      castStrandAlg_shiftedBlockBraid,
      shiftRightAlg_blockBraid R q (n + m) k m n (by omega)]
    dsimp [m, k, n]
    exact blockBraid_add_left R q ((Z.strands + X.strands) + Y.strands) X.strands Y.strands Z.strands

/-- Two-strand braiding `β_{⟨1⟩, ⟨1⟩}` evaluates to the fundamental crossing generator `T_0 ∈ H_2(q)`. -/
theorem braiding_one_one_toEnd :
    HeckeHom.toEnd (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom =
      gen R q 2 ⟨0, by decide⟩ := by
  change blockBraid R q 2 1 1 = gen R q 2 ⟨0, by decide⟩
  simp [blockBraid, rowRight]

/-- **Categorical Hecke Skein Quadratic (`braiding_one_one_quadratic`):**
`β_{⟨1⟩, ⟨1⟩} ≫ β_{⟨1⟩, ⟨1⟩} = (q - q⁻¹) • β_{⟨1⟩, ⟨1⟩} + 𝟙 (⟨1⟩ ⊗ ⟨1⟩)`. -/
theorem braiding_one_one_quadratic :
    (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom ≫
        (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom =
      heckeParam R q • (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom +
        𝟙 ((⟨1⟩ : HeckeCat R q) ⊗ (⟨1⟩ : HeckeCat R q)) := by
  ext h; cases h
  change HeckeHom.toEnd ((β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom ≫
      (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom) =
    heckeParam R q • HeckeHom.toEnd (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom + 1
  rw [toEnd_comp, braiding_one_one_toEnd, gen_quadratic]

/-- **Three-Strand Categorical Yang–Baxter Theorem (`yang_baxter_three_strands`):**
On `⟨1⟩ ⊗ ⟨1⟩ ⊗ ⟨1⟩` (`n = 3` strands), `HeckeCat R q` satisfies the categorical Yang–Baxter equation. -/
theorem yang_baxter_three_strands :
    let u1 : HeckeCat R q := ⟨1⟩
    (α_ u1 u1 u1).inv ≫ ((β_ u1 u1).hom ▷ u1) ≫
        (α_ u1 u1 u1).hom ≫ (u1 ◁ (β_ u1 u1).hom) ≫
        (α_ u1 u1 u1).inv ≫ ((β_ u1 u1).hom ▷ u1) ≫ (α_ u1 u1 u1).hom =
      (u1 ◁ (β_ u1 u1).hom) ≫ (α_ u1 u1 u1).inv ≫
        ((β_ u1 u1).hom ▷ u1) ≫ (α_ u1 u1 u1).hom ≫ (u1 ◁ (β_ u1 u1).hom) := by
  simpa [Category.assoc] using BraidedCategory.yang_baxter (⟨1⟩ : HeckeCat R q) ⟨1⟩ ⟨1⟩

end BraidedStructure

/-! ## §4. Concrete `U_q(𝔤𝔩_d)` Jimbo `R`-Matrix Braided Monoidal Functor `τ` (`F1` + `F2`) -/

section JimboBraidedFunctor

variable (R : Type u) [CommRing R] (q : Rˣ)

/-- Coordinate-function realization of the `n`-fold tensor power `(R^d)^{⊗ n}` over `[CommRing R]`. -/
abbrev TensorSpace (d n : ℕ) : Type u := (Fin n → Fin d) → R

/-- Coordinate swap on `Fin n → Fin d`. -/
def swapCoord {n d : ℕ} (i j : Fin n) (v : Fin n → Fin d) : Fin n → Fin d :=
  fun k => v (Equiv.swap i j k)

private lemma swapCoord_involutive {n d : ℕ} (i j : Fin n) (v : Fin n → Fin d) :
    swapCoord i j (swapCoord i j v) = v := by
  funext k; simp [swapCoord]

/-- Local 2-slot Jimbo `U_q(𝔤𝔩_d)` `R`-matrix step on ordered slot values `a, b : ℕ`. -/
def jStep (a b : ℕ) (same swapped : R) : R :=
  if a = b then (q : R) * same
  else if a < b then swapped
  else swapped + heckeParam R q * same

private lemma jStep_eq {a b : ℕ} (h : a = b) (u w : R) :
    jStep R q a b u w = (q : R) * u := by
  simp [jStep, h]

private lemma jStep_lt {a b : ℕ} (h : a < b) (u w : R) :
    jStep R q a b u w = w := by
  have hne : a ≠ b := by omega
  simp [jStep, hne, h]

private lemma jStep_gt {a b : ℕ} (h : b < a) (u w : R) :
    jStep R q a b u w = w + heckeParam R q * u := by
  have hne : a ≠ b := by omega
  have hnlt : ¬ a < b := by omega
  simp [jStep, hne, hnlt]

private lemma jStep_sq (a b : ℕ) (u w : R) :
    jStep R q a b (jStep R q a b u w) (jStep R q b a w u) =
      heckeParam R q * jStep R q a b u w + u := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q_mul_qinv R q
  rcases lt_trichotomy a b with hlt | heq | hgt
  · rw [jStep_lt R q hlt, jStep_gt R q hlt, jStep_lt R q hlt]; ring
  · rw [jStep_eq R q heq, jStep_eq R q heq]; unfold heckeParam; linear_combination u * hqi
  · rw [jStep_gt R q hgt, jStep_lt R q hgt, jStep_gt R q hgt]; ring

private lemma jStep_braid (a b c : ℕ) (f_abc f_bac f_acb f_bca f_cab f_cba : R) :
    jStep R q a b
      (jStep R q b c (jStep R q a b f_abc f_bac) (jStep R q a c f_acb f_cab))
      (jStep R q a c (jStep R q b a f_bac f_abc) (jStep R q b c f_bca f_cba)) =
    jStep R q b c
      (jStep R q a b (jStep R q b c f_abc f_acb) (jStep R q a c f_bac f_bca))
      (jStep R q a c (jStep R q c b f_acb f_abc) (jStep R q a b f_cab f_cba)) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q_mul_qinv R q
  rcases lt_trichotomy a b with hab | hab_eq | hba <;>
    rcases lt_trichotomy b c with hbc | hbc_eq | hcb <;>
    rcases lt_trichotomy a c with hac | hac_eq | hca
  all_goals try omega
  all_goals
    try subst hab_eq
    try subst hbc_eq
    try subst hac_eq
    repeat first
      | rw [jStep_eq R q rfl]
      | rw [jStep_lt R q hab] | rw [jStep_gt R q hab]
      | rw [jStep_lt R q hba] | rw [jStep_gt R q hba]
      | rw [jStep_lt R q hbc] | rw [jStep_gt R q hbc]
      | rw [jStep_lt R q hcb] | rw [jStep_gt R q hcb]
      | rw [jStep_lt R q hac] | rw [jStep_gt R q hac]
      | rw [jStep_lt R q hca] | rw [jStep_gt R q hca]
  case inr.inl.inr.inr.inr.inr =>
    unfold heckeParam
    linear_combination f_abc * ((q : R) - ((q⁻¹ : Rˣ) : R)) * hqi
  case inr.inr.inr.inl.inr.inr =>
    unfold heckeParam
    linear_combination -f_abc * ((q : R) - ((q⁻¹ : Rˣ) : R)) * hqi
  all_goals ring

private lemma jStep_far (a b c e : ℕ) (f00 f10 f01 f11 : R) :
    jStep R q a b (jStep R q c e f00 f01) (jStep R q c e f10 f11) =
      jStep R q c e (jStep R q a b f00 f10) (jStep R q a b f01 f11) := by
  rcases lt_trichotomy a b with hab | hab_eq | hba <;>
    rcases lt_trichotomy c e with hce | hce_eq | hec
  all_goals
    try subst hab_eq
    try subst hce_eq
    repeat first
      | rw [jStep_eq R q rfl]
      | rw [jStep_lt R q hab] | rw [jStep_gt R q hab]
      | rw [jStep_lt R q hba] | rw [jStep_gt R q hba]
      | rw [jStep_lt R q hce] | rw [jStep_gt R q hce]
      | rw [jStep_lt R q hec] | rw [jStep_gt R q hec]
    try ring

/-- Adjacent `U_q(𝔤𝔩_d)` Jimbo `R`-matrix operator `Ř_{i, i+1} ∈ End_R((R^d)^{⊗ n})`. -/
def jimboAdj (d n : ℕ) (i : Fin (n - 1)) : Module.End R (TensorSpace R d n) where
  toFun f v :=
    let i0 : Fin n := ⟨i.val, by omega⟩
    let i1 : Fin n := ⟨i.val + 1, by omega⟩
    jStep R q (v i0).val (v i1).val (f v) (f (swapCoord i0 i1 v))
  map_add' f g := by
    funext v; dsimp [jStep, Pi.add_apply]
    split_ifs <;> ring
  map_smul' c f := by
    funext v; dsimp [jStep, Pi.smul_apply, smul_eq_mul]
    split_ifs <;> ring

/-- **Jimbo `R`-Matrix Hecke Quadratic (`jimboAdj_quadratic`):**
`Ř_i² = (q - q⁻¹) • Ř_i + 1` in `End_R((R^d)^{⊗ n})` for every `d, n : ℕ` over `[CommRing R]`. -/
theorem jimboAdj_quadratic (d n : ℕ) (i : Fin (n - 1)) :
    jimboAdj R q d n i * jimboAdj R q d n i =
      heckeParam R q • jimboAdj R q d n i + 1 := by
  apply LinearMap.ext; intro f; funext v
  let i0 : Fin n := ⟨i.val, by omega⟩
  let i1 : Fin n := ⟨i.val + 1, by omega⟩
  have hs0 : (swapCoord i0 i1 v) i0 = v i1 := by simp [swapCoord, Equiv.swap_apply_left]
  have hs1 : (swapCoord i0 i1 v) i1 = v i0 := by simp [swapCoord, Equiv.swap_apply_right]
  have hinv : swapCoord i0 i1 (swapCoord i0 i1 v) = v := swapCoord_involutive i0 i1 v
  change jStep R q (v i0).val (v i1).val
      (jStep R q (v i0).val (v i1).val (f v) (f (swapCoord i0 i1 v)))
      (jStep R q ((swapCoord i0 i1 v) i0).val ((swapCoord i0 i1 v) i1).val
        (f (swapCoord i0 i1 v)) (f (swapCoord i0 i1 (swapCoord i0 i1 v)))) =
    heckeParam R q * jStep R q (v i0).val (v i1).val (f v) (f (swapCoord i0 i1 v)) + f v
  rw [hs0, hs1, hinv]
  exact jStep_sq R q (v i0).val (v i1).val (f v) (f (swapCoord i0 i1 v))

/-- **Jimbo `R`-Matrix Yang–Baxter / Braid Relation (`jimboAdj_braid`):**
`Ř_i Ř_{i+1} Ř_i = Ř_{i+1} Ř_i Ř_{i+1}` in `End_R((R^d)^{⊗ n})` for all `d : ℕ` and `n ≥ 3`. -/
theorem jimboAdj_braid (d n : ℕ) (i : Fin (n - 1)) (hi : i.val + 1 < n - 1) :
    jimboAdj R q d n i * jimboAdj R q d n ⟨i.val + 1, hi⟩ * jimboAdj R q d n i =
      jimboAdj R q d n ⟨i.val + 1, hi⟩ * jimboAdj R q d n i * jimboAdj R q d n ⟨i.val + 1, hi⟩ := by
  apply LinearMap.ext; intro f; funext v
  let i0 : Fin n := ⟨i.val, by omega⟩
  let i1 : Fin n := ⟨i.val + 1, by omega⟩
  let i2 : Fin n := ⟨i.val + 2, by omega⟩
  have h01 : i0 ≠ i1 := by intro h; have := congrArg Fin.val h; dsimp [i0, i1] at this; omega
  have h02 : i0 ≠ i2 := by intro h; have := congrArg Fin.val h; dsimp [i0, i2] at this; omega
  have h12 : i1 ≠ i2 := by intro h; have := congrArg Fin.val h; dsimp [i1, i2] at this; omega
  let upd (x y z : Fin d) : Fin n → Fin d :=
    fun k => if k = i0 then x else if k = i1 then y else if k = i2 then z else v k
  have hself : upd (v i0) (v i1) (v i2) = v := by
    funext k; dsimp [upd]; split_ifs with hk0 hk1 hk2 <;> subst_vars <;> rfl
  have hu0 : ∀ x y z, upd x y z i0 = x := fun x y z => by simp [upd]
  have hu1 : ∀ x y z, upd x y z i1 = y := fun x y z => by simp [upd, h01.symm]
  have hu2 : ∀ x y z, upd x y z i2 = z := fun x y z => by simp [upd, h02.symm, h12.symm]
  have hs01 : ∀ x y z, swapCoord i0 i1 (upd x y z) = upd y x z := by
    intro x y z; funext k; dsimp [swapCoord, upd]
    by_cases hk0 : k = i0
    · subst hk0; rw [Equiv.swap_apply_left]; simp [h01.symm]
    · by_cases hk1 : k = i1
      · subst hk1; rw [Equiv.swap_apply_right]; simp [h01.symm]
      · rw [Equiv.swap_apply_of_ne_of_ne hk0 hk1]; simp [hk0, hk1]
  have hs12 : ∀ x y z, swapCoord i1 i2 (upd x y z) = upd x z y := by
    intro x y z; funext k; dsimp [swapCoord, upd]
    by_cases hk1 : k = i1
    · subst hk1; rw [Equiv.swap_apply_left]; simp [h01.symm, h02.symm, h12.symm]
    · by_cases hk2 : k = i2
      · subst hk2; rw [Equiv.swap_apply_right]; simp [h01.symm, h02.symm, h12.symm]
      · rw [Equiv.swap_apply_of_ne_of_ne hk1 hk2]; simp [hk1, hk2]
  have eval0 : ∀ (g : TensorSpace R d n) (x y z : Fin d),
      (jimboAdj R q d n i g) (upd x y z) =
        jStep R q x.val y.val (g (upd x y z)) (g (upd y x z)) := by
    intro g x y z
    change jStep R q (upd x y z i0).val (upd x y z i1).val
      (g (upd x y z)) (g (swapCoord i0 i1 (upd x y z))) = _
    rw [hu0, hu1, hs01]
  have eval1 : ∀ (g : TensorSpace R d n) (x y z : Fin d),
      (jimboAdj R q d n ⟨i.val + 1, hi⟩ g) (upd x y z) =
        jStep R q y.val z.val (g (upd x y z)) (g (upd x z y)) := by
    intro g x y z
    change jStep R q (upd x y z i1).val (upd x y z i2).val
      (g (upd x y z)) (g (swapCoord i1 i2 (upd x y z))) = _
    rw [hu1, hu2, hs12]
  rw [← hself]
  change (jimboAdj R q d n i (jimboAdj R q d n ⟨i.val + 1, hi⟩ (jimboAdj R q d n i f)))
      (upd (v i0) (v i1) (v i2)) =
    (jimboAdj R q d n ⟨i.val + 1, hi⟩ (jimboAdj R q d n i (jimboAdj R q d n ⟨i.val + 1, hi⟩ f)))
      (upd (v i0) (v i1) (v i2))
  simp only [eval0, eval1]
  exact jStep_braid R q (v i0).val (v i1).val (v i2).val
    (f (upd (v i0) (v i1) (v i2))) (f (upd (v i1) (v i0) (v i2)))
    (f (upd (v i0) (v i2) (v i1))) (f (upd (v i1) (v i2) (v i0)))
    (f (upd (v i2) (v i0) (v i1))) (f (upd (v i2) (v i1) (v i0)))

/-- **Jimbo `R`-Matrix Far Commutation (`jimboAdj_commute`):**
`Ř_i Ř_j = Ř_j Ř_i` in `End_R((R^d)^{⊗ n})` whenever `j + 2 ≤ i`. -/
theorem jimboAdj_commute (d n : ℕ) (i j : Fin (n - 1)) (hij : j.val + 2 ≤ i.val) :
    jimboAdj R q d n i * jimboAdj R q d n j = jimboAdj R q d n j * jimboAdj R q d n i := by
  apply LinearMap.ext; intro f; funext v
  let i0 : Fin n := ⟨i.val, by omega⟩
  let i1 : Fin n := ⟨i.val + 1, by omega⟩
  let j0 : Fin n := ⟨j.val, by omega⟩
  let j1 : Fin n := ⟨j.val + 1, by omega⟩
  have hij_ne : ∀ (a : Fin n), (a = i0 ∨ a = i1) → ∀ (b : Fin n), (b = j0 ∨ b = j1) → a ≠ b := by
    rintro a (rfl | rfl) b (rfl | rfl) <;> (intro h; have := congrArg Fin.val h; dsimp [i0, i1, j0, j1] at this; omega)
  have hsw_comm : swapCoord i0 i1 (swapCoord j0 j1 v) = swapCoord j0 j1 (swapCoord i0 i1 v) := by
    funext k; dsimp [swapCoord]
    by_cases hki : k = i0 ∨ k = i1
    · have hkj0 : k ≠ j0 := fun h => hij_ne k hki j0 (Or.inl rfl) h
      have hkj1 : k ≠ j1 := fun h => hij_ne k hki j1 (Or.inr rfl) h
      have hswk : Equiv.swap j0 j1 k = k := Equiv.swap_apply_of_ne_of_ne hkj0 hkj1
      have hswi : Equiv.swap i0 i1 k = i0 ∨ Equiv.swap i0 i1 k = i1 := by
        rcases hki with rfl | rfl
        · exact Or.inr (Equiv.swap_apply_left i0 i1)
        · exact Or.inl (Equiv.swap_apply_right i0 i1)
      have hswj' : Equiv.swap j0 j1 (Equiv.swap i0 i1 k) = Equiv.swap i0 i1 k :=
        Equiv.swap_apply_of_ne_of_ne
          (fun h => hij_ne _ hswi j0 (Or.inl rfl) h)
          (fun h => hij_ne _ hswi j1 (Or.inr rfl) h)
      rw [hswk, hswj']
    · push_neg at hki
      have hswik : Equiv.swap i0 i1 k = k := Equiv.swap_apply_of_ne_of_ne hki.1 hki.2
      by_cases hkj : k = j0 ∨ k = j1
      · have hswj : Equiv.swap j0 j1 k = j0 ∨ Equiv.swap j0 j1 k = j1 := by
          rcases hkj with rfl | rfl
          · exact Or.inr (Equiv.swap_apply_left j0 j1)
          · exact Or.inl (Equiv.swap_apply_right j0 j1)
        have hswi' : Equiv.swap i0 i1 (Equiv.swap j0 j1 k) = Equiv.swap j0 j1 k :=
          Equiv.swap_apply_of_ne_of_ne
            (fun h => hij_ne i0 (Or.inl rfl) _ hswj h.symm)
            (fun h => hij_ne i1 (Or.inr rfl) _ hswj h.symm)
        rw [hswik, hswi']
      · push_neg at hkj
        rw [hswik, Equiv.swap_apply_of_ne_of_ne hkj.1 hkj.2, hswik]
  have hj_on_i : ∀ w : Fin n → Fin d,
      swapCoord j0 j1 w i0 = w i0 ∧ swapCoord j0 j1 w i1 = w i1 := by
    intro w; refine ⟨?_, ?_⟩ <;> dsimp [swapCoord]
    · rw [Equiv.swap_apply_of_ne_of_ne
        (hij_ne i0 (Or.inl rfl) j0 (Or.inl rfl))
        (hij_ne i0 (Or.inl rfl) j1 (Or.inr rfl))]
    · rw [Equiv.swap_apply_of_ne_of_ne
        (hij_ne i1 (Or.inr rfl) j0 (Or.inl rfl))
        (hij_ne i1 (Or.inr rfl) j1 (Or.inr rfl))]
  have hi_on_j : ∀ w : Fin n → Fin d,
      swapCoord i0 i1 w j0 = w j0 ∧ swapCoord i0 i1 w j1 = w j1 := by
    intro w; refine ⟨?_, ?_⟩ <;> dsimp [swapCoord]
    · rw [Equiv.swap_apply_of_ne_of_ne
        (fun h => hij_ne i0 (Or.inl rfl) j0 (Or.inl rfl) h.symm)
        (fun h => hij_ne i1 (Or.inr rfl) j0 (Or.inl rfl) h.symm)]
    · rw [Equiv.swap_apply_of_ne_of_ne
        (fun h => hij_ne i0 (Or.inl rfl) j1 (Or.inr rfl) h.symm)
        (fun h => hij_ne i1 (Or.inr rfl) j1 (Or.inr rfl) h.symm)]
  change jStep R q (v i0).val (v i1).val
      (jStep R q (v j0).val (v j1).val (f v) (f (swapCoord j0 j1 v)))
      (jStep R q (swapCoord i0 i1 v j0).val (swapCoord i0 i1 v j1).val
        (f (swapCoord i0 i1 v)) (f (swapCoord j0 j1 (swapCoord i0 i1 v)))) =
    jStep R q (v j0).val (v j1).val
      (jStep R q (v i0).val (v i1).val (f v) (f (swapCoord i0 i1 v)))
      (jStep R q (swapCoord j0 j1 v i0).val (swapCoord j0 j1 v i1).val
        (f (swapCoord j0 j1 v)) (f (swapCoord i0 i1 (swapCoord j0 j1 v))))
  rw [(hi_on_j v).1, (hi_on_j v).2, (hj_on_i v).1, (hj_on_i v).2, hsw_comm]
  exact jStep_far R q (v i0).val (v i1).val (v j0).val (v j1).val
    (f v) (f (swapCoord i0 i1 v)) (f (swapCoord j0 j1 v))
    (f (swapCoord j0 j1 (swapCoord i0 i1 v)))

/-- **Quantum Schur–Weyl Tensor Representation (`jimboRepAlgHom`):**
Canonical `R`-algebra homomorphism `H_n(q) →ₐ[R] End_R((R^d)^{⊗ n})` sending `T_i ↦ Ř_{i, i+1}`. -/
noncomputable def jimboRepAlgHom (d n : ℕ) :
    StrandHecke R q n →ₐ[R] Module.End R (TensorSpace R d n) :=
  strandLift R q (jimboAdj R q d n)
    (jimboAdj_quadratic R q d n)
    (jimboAdj_braid R q d n)
    (jimboAdj_commute R q d n)

/-- `jimboRepAlgHom` sends crossing generator `T_i` to the adjacent Jimbo `R`-matrix `Ř_{i, i+1}`. -/
@[simp]
theorem jimboRepAlgHom_gen (d n : ℕ) (i : Fin (n - 1)) :
    jimboRepAlgHom R q d n (gen R q n i) = jimboAdj R q d n i :=
  strandLift_gen R q _ _ _ _ i

/-- **Genuine `n = 3` Non-Abelian Action (`jimboAdj_three_noncomm`):**
Over every nontrivial commutative ring `[Nontrivial R]`, the two 3-strand Jimbo `R`-matrix
generators `Ř_0` and `Ř_1` on `(R²)^{⊗ 3}` do **not** commute (`Ř_0 Ř_1 ≠ Ř_1 Ř_0`). -/
theorem jimboAdj_three_noncomm [Nontrivial R] :
    jimboAdj R q 2 3 ⟨0, by decide⟩ * jimboAdj R q 2 3 ⟨1, by decide⟩ ≠
      jimboAdj R q 2 3 ⟨1, by decide⟩ * jimboAdj R q 2 3 ⟨0, by decide⟩ := by
  intro hEq
  let f : TensorSpace R 2 3 := fun v =>
    if v 0 = 0 ∧ v 1 = 0 ∧ v 2 = 1 then 1 else 0
  let v0 : Fin 3 → Fin 2 := ![1, 0, 0]
  have hval := congrFun (LinearMap.congr_fun hEq f) v0
  change (jimboAdj R q 2 3 ⟨0, by decide⟩ (jimboAdj R q 2 3 ⟨1, by decide⟩ f)) v0 =
    (jimboAdj R q 2 3 ⟨1, by decide⟩ (jimboAdj R q 2 3 ⟨0, by decide⟩ f)) v0 at hval
  have hlhs : (jimboAdj R q 2 3 ⟨0, by decide⟩ (jimboAdj R q 2 3 ⟨1, by decide⟩ f)) v0 = 1 := by
    have s01_0 : Equiv.swap (0 : Fin 3) 1 0 = 1 := by decide
    have s01_1 : Equiv.swap (0 : Fin 3) 1 1 = 0 := by decide
    have s01_2 : Equiv.swap (0 : Fin 3) 1 2 = 2 := by decide
    have s12_0 : Equiv.swap (1 : Fin 3) 2 0 = 0 := by decide
    have s12_1 : Equiv.swap (1 : Fin 3) 2 1 = 2 := by decide
    have s12_2 : Equiv.swap (1 : Fin 3) 2 2 = 1 := by decide
    dsimp [jimboAdj, jStep, swapCoord, v0, f]
    simp [s01_0, s01_1, s01_2, s12_0, s12_1, s12_2]
  have hrhs : (jimboAdj R q 2 3 ⟨1, by decide⟩ (jimboAdj R q 2 3 ⟨0, by decide⟩ f)) v0 = 0 := by
    dsimp [jimboAdj, jStep, swapCoord, v0, f]
    simp
  rw [hlhs, hrhs] at hval
  exact one_ne_zero hval

/-- Splice a left `m`-tuple and right `k`-tuple into a `(m + k)`-tuple. -/
def spliceVec {d m k : ℕ} (uL : Fin m → Fin d) (uR : Fin k → Fin d) : Fin (m + k) → Fin d :=
  fun idx => if h : idx.val < m then uL ⟨idx.val, h⟩ else uR ⟨idx.val - m, by omega⟩

/-- Left `m`-coordinate prefix of `v : Fin (m + k) → Fin d`. -/
def prefixVec {d m k : ℕ} (v : Fin (m + k) → Fin d) : Fin m → Fin d :=
  fun i => v ⟨i.val, by omega⟩

/-- Right `k`-coordinate suffix of `v : Fin (m + k) → Fin d`. -/
def suffixVec {d m k : ℕ} (v : Fin (m + k) → Fin d) : Fin k → Fin d :=
  fun j => v ⟨m + j.val, by omega⟩

@[simp]
private lemma prefixVec_spliceVec {d m k : ℕ} (uL : Fin m → Fin d) (uR : Fin k → Fin d) :
    prefixVec (spliceVec uL uR) = uL := by
  funext i; simp [prefixVec, spliceVec, i.isLt]

@[simp]
private lemma suffixVec_spliceVec {d m k : ℕ} (uL : Fin m → Fin d) (uR : Fin k → Fin d) :
    suffixVec (spliceVec uL uR) = uR := by
  funext j
  have hnlt : ¬ m + j.val < m := by omega
  have hsub : m + j.val - m = j.val := by omega
  simp [suffixVec, spliceVec, hnlt, hsub]

@[simp]
private lemma spliceVec_prefix_suffix {d m k : ℕ} (v : Fin (m + k) → Fin d) :
    spliceVec (prefixVec v) (suffixVec v) = v := by
  funext idx; dsimp [spliceVec, prefixVec, suffixVec]
  split_ifs with h
  · rfl
  · congr 1; apply Fin.ext; dsimp; omega

/-- Transport `R`-algebra homomorphism on `End_R((R^d)^{⊗ n})` along `a = b`. -/
def endCastAlg (d : ℕ) {a b : ℕ} (h : a = b) :
    Module.End R (TensorSpace R d a) →ₐ[R] Module.End R (TensorSpace R d b) where
  toFun F :=
    { toFun := fun φ v => F (fun u => φ (fun j => u ⟨j.val, by omega⟩)) (fun i => v ⟨i.val, by omega⟩)
      map_add' := fun φ ψ => by
        funext v; exact congrFun (F.map_add _ _) _
      map_smul' := fun c φ => by
        funext v; exact congrFun (F.map_smul c _) _ }
  map_one' := by apply LinearMap.ext; intro φ; funext v; rfl
  map_mul' F G := by apply LinearMap.ext; intro φ; funext v; rfl
  map_zero' := by apply LinearMap.ext; intro φ; funext v; rfl
  map_add' F G := by apply LinearMap.ext; intro φ; funext v; rfl
  commutes' r := by apply LinearMap.ext; intro φ; funext v; rfl

/-- Right-whiskering `R`-algebra homomorphism `F ↦ F ⊗ id_{(R^d)^{⊗ k}}` on tensor endomorphisms. -/
def endWhiskerRightAlg (d m k : ℕ) :
    Module.End R (TensorSpace R d m) →ₐ[R] Module.End R (TensorSpace R d (m + k)) where
  toFun F :=
    { toFun := fun φ v => F (fun uL => φ (spliceVec uL (suffixVec v))) (prefixVec v)
      map_add' := fun φ ψ => by
        funext v; exact congrFun (F.map_add _ _) _
      map_smul' := fun c φ => by
        funext v; exact congrFun (F.map_smul c _) _ }
  map_one' := by
    apply LinearMap.ext; intro φ; funext v
    change φ (spliceVec (prefixVec v) (suffixVec v)) = φ v
    rw [spliceVec_prefix_suffix]
  map_mul' F G := by
    apply LinearMap.ext; intro φ; funext v
    change (F * G) (fun uL' => φ (spliceVec uL' (suffixVec v))) (prefixVec v) =
      F (fun uL => G (fun uL' => φ (spliceVec uL' (suffixVec (spliceVec uL (suffixVec v)))))
        (prefixVec (spliceVec uL (suffixVec v)))) (prefixVec v)
    simp only [suffixVec_spliceVec, prefixVec_spliceVec]
    rfl
  map_zero' := by apply LinearMap.ext; intro φ; funext v; rfl
  map_add' F G := by apply LinearMap.ext; intro φ; funext v; rfl
  commutes' r := by
    apply LinearMap.ext; intro φ; funext v
    change r * φ (spliceVec (prefixVec v) (suffixVec v)) = r * φ v
    rw [spliceVec_prefix_suffix]

/-- Left-whiskering `R`-algebra homomorphism `G ↦ id_{(R^d)^{⊗ m}} ⊗ G` on tensor endomorphisms. -/
def endWhiskerLeftAlg (d m k : ℕ) :
    Module.End R (TensorSpace R d k) →ₐ[R] Module.End R (TensorSpace R d (m + k)) where
  toFun G :=
    { toFun := fun φ v => G (fun uR => φ (spliceVec (prefixVec v) uR)) (suffixVec v)
      map_add' := fun φ ψ => by
        funext v; exact congrFun (G.map_add _ _) _
      map_smul' := fun c φ => by
        funext v; exact congrFun (G.map_smul c _) _ }
  map_one' := by
    apply LinearMap.ext; intro φ; funext v
    change φ (spliceVec (prefixVec v) (suffixVec v)) = φ v
    rw [spliceVec_prefix_suffix]
  map_mul' F G := by
    apply LinearMap.ext; intro φ; funext v
    change (F * G) (fun uR' => φ (spliceVec (prefixVec v) uR')) (suffixVec v) =
      F (fun uR => G (fun uR' => φ (spliceVec (prefixVec (spliceVec (prefixVec v) uR)) uR'))
        (suffixVec (spliceVec (prefixVec v) uR))) (suffixVec v)
    simp only [prefixVec_spliceVec, suffixVec_spliceVec]
    rfl
  map_zero' := by apply LinearMap.ext; intro φ; funext v; rfl
  map_add' F G := by apply LinearMap.ext; intro φ; funext v; rfl
  commutes' r := by
    apply LinearMap.ext; intro φ; funext v
    change r * φ (spliceVec (prefixVec v) (suffixVec v)) = r * φ v
    rw [spliceVec_prefix_suffix]

private lemma endCastAlg_intertwines (d : ℕ) {a b : ℕ} (h : a = b) (x : StrandHecke R q a) :
    endCastAlg R d h (jimboRepAlgHom R q d a x) =
      jimboRepAlgHom R q d b (castStrandAlg R q h x) := by
  have key : (endCastAlg R d h).comp (jimboRepAlgHom R q d a) =
      (jimboRepAlgHom R q d b).comp (castStrandAlg R q h) := by
    apply strandHom_ext R q; intro i
    cases h
    apply LinearMap.ext; intro φ; funext v
    simp only [AlgHom.comp_apply, jimboRepAlgHom_gen, castStrandAlg_gen]
    rfl
  exact AlgHom.congr_fun key x

private lemma endWhiskerRightAlg_intertwines (d m k : ℕ) (x : StrandHecke R q m) :
    endWhiskerRightAlg R d m k (jimboRepAlgHom R q d m x) =
      jimboRepAlgHom R q d (m + k) (shiftRightAlg R q m k x) := by
  have key : (endWhiskerRightAlg R d m k).comp (jimboRepAlgHom R q d m) =
      (jimboRepAlgHom R q d (m + k)).comp (shiftRightAlg R q m k) := by
    apply strandHom_ext R q; intro i
    apply LinearMap.ext; intro φ; funext v
    simp only [AlgHom.comp_apply, jimboRepAlgHom_gen, shiftRightAlg_gen]
    let i0 : Fin m := ⟨i.val, by omega⟩
    let i1 : Fin m := ⟨i.val + 1, by omega⟩
    let i0' : Fin (m + k) := ⟨i.val, by omega⟩
    let i1' : Fin (m + k) := ⟨i.val + 1, by omega⟩
    have hsw : spliceVec (swapCoord i0 i1 (prefixVec v)) (suffixVec v) = swapCoord i0' i1' v := by
      funext idx; dsimp [spliceVec, swapCoord, prefixVec, suffixVec]
      split_ifs with hlt
      · by_cases h0 : idx.val = i.val
        · have hi0 : (⟨idx.val, hlt⟩ : Fin m) = i0 := Fin.ext h0
          have hi0' : idx = i0' := Fin.ext h0
          rw [hi0, hi0', Equiv.swap_apply_left, Equiv.swap_apply_left]
        · by_cases h1 : idx.val = i.val + 1
          · have hi1 : (⟨idx.val, hlt⟩ : Fin m) = i1 := Fin.ext h1
            have hi1' : idx = i1' := Fin.ext h1
            rw [hi1, hi1', Equiv.swap_apply_right, Equiv.swap_apply_right]
          · rw [Equiv.swap_apply_of_ne_of_ne (fun e => h0 (congrArg Fin.val e))
                (fun e => h1 (congrArg Fin.val e)),
              Equiv.swap_apply_of_ne_of_ne (fun e => h0 (congrArg Fin.val e))
                (fun e => h1 (congrArg Fin.val e))]
      · have hne0 : idx ≠ i0' := by intro e; have := congrArg Fin.val e; dsimp [i0'] at this; omega
        have hne1 : idx ≠ i1' := by intro e; have := congrArg Fin.val e; dsimp [i1'] at this; omega
        rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
        congr 1; apply Fin.ext; dsimp; omega
    change jStep R q (prefixVec v i0).val (prefixVec v i1).val
        (φ (spliceVec (prefixVec v) (suffixVec v)))
        (φ (spliceVec (swapCoord i0 i1 (prefixVec v)) (suffixVec v))) =
      jStep R q (v i0').val (v i1').val (φ v) (φ (swapCoord i0' i1' v))
    rw [spliceVec_prefix_suffix, hsw]; rfl
  exact AlgHom.congr_fun key x

private lemma endWhiskerLeftAlg_intertwines (d m k : ℕ) (y : StrandHecke R q k) :
    endWhiskerLeftAlg R d m k (jimboRepAlgHom R q d k y) =
      jimboRepAlgHom R q d (m + k) (shiftLeftAlg R q m k y) := by
  have key : (endWhiskerLeftAlg R d m k).comp (jimboRepAlgHom R q d k) =
      (jimboRepAlgHom R q d (m + k)).comp (shiftLeftAlg R q m k) := by
    apply strandHom_ext R q; intro j
    apply LinearMap.ext; intro φ; funext v
    simp only [AlgHom.comp_apply, jimboRepAlgHom_gen, shiftLeftAlg_gen]
    let j0 : Fin k := ⟨j.val, by omega⟩
    let j1 : Fin k := ⟨j.val + 1, by omega⟩
    let j0' : Fin (m + k) := ⟨m + j.val, by omega⟩
    let j1' : Fin (m + k) := ⟨m + j.val + 1, by omega⟩
    have hsw : spliceVec (prefixVec v) (swapCoord j0 j1 (suffixVec v)) = swapCoord j0' j1' v := by
      funext idx; dsimp [spliceVec, swapCoord, prefixVec, suffixVec]
      split_ifs with hlt
      · have hne0 : idx ≠ j0' := by intro e; have := congrArg Fin.val e; dsimp [j0'] at this; omega
        have hne1 : idx ≠ j1' := by intro e; have := congrArg Fin.val e; dsimp [j1'] at this; omega
        rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
      · by_cases h0 : idx.val = m + j.val
        · have hj0 : (⟨idx.val - m, by omega⟩ : Fin k) = j0 := by apply Fin.ext; dsimp [j0]; omega
          have hj0' : idx = j0' := Fin.ext h0
          rw [hj0, hj0', Equiv.swap_apply_left, Equiv.swap_apply_left]; rfl
        · by_cases h1 : idx.val = m + j.val + 1
          · have hj1 : (⟨idx.val - m, by omega⟩ : Fin k) = j1 := by apply Fin.ext; dsimp [j1]; omega
            have hj1' : idx = j1' := Fin.ext h1
            rw [hj1, hj1', Equiv.swap_apply_right, Equiv.swap_apply_right]
          · have hne0 : (⟨idx.val - m, by omega⟩ : Fin k) ≠ j0 := by
              intro e; have := congrArg Fin.val e; dsimp [j0] at this; omega
            have hne1 : (⟨idx.val - m, by omega⟩ : Fin k) ≠ j1 := by
              intro e; have := congrArg Fin.val e; dsimp [j1] at this; omega
            have hne0' : idx ≠ j0' := fun e => h0 (congrArg Fin.val e)
            have hne1' : idx ≠ j1' := fun e => h1 (congrArg Fin.val e)
            rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1,
              Equiv.swap_apply_of_ne_of_ne hne0' hne1']
            congr 1; apply Fin.ext; dsimp; omega
    change jStep R q (suffixVec v j0).val (suffixVec v j1).val
        (φ (spliceVec (prefixVec v) (suffixVec v)))
        (φ (spliceVec (prefixVec v) (swapCoord j0 j1 (suffixVec v)))) =
      jStep R q (v j0').val (v j1').val (φ v) (φ (swapCoord j0' j1' v))
    rw [spliceVec_prefix_suffix, hsw]; rfl
  exact AlgHom.congr_fun key y

/-- Schur–Weyl `U_q(𝔤𝔩_d)`-centralizer operator subalgebra `⊆ End_R((R^d)^{⊗ n})`. -/
noncomputable def jimboSubalgebra (d n : ℕ) : Subalgebra R (Module.End R (TensorSpace R d n)) :=
  (jimboRepAlgHom R q d n).range

/-- Flat carrier for Schur–Weyl centralizer operators in `End_R((R^d)^{⊗ n})`, avoiding
`Subalgebra`/`SetLike` coercion diamonds during categorical coherence synthesis. -/
@[ext]
structure JimboOp (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ) where
  /-- Underlying `R`-linear operator on `(R^d)^{⊗ n}`. -/
  val : Module.End R (TensorSpace R d n)
  /-- Witness that `val` lies in the Schur–Weyl image of `H_n(q)`. -/
  prop : ∃ x : StrandHecke R q n, jimboRepAlgHom R q d n x = val

namespace JimboOp

variable {R q} {d n : ℕ}

lemma val_injective :
    Function.Injective (val : JimboOp R q d n → Module.End R (TensorSpace R d n)) :=
  fun _ _ hab => JimboOp.ext hab

instance : Zero (JimboOp R q d n) := ⟨⟨0, ⟨0, map_zero _⟩⟩⟩
instance : One (JimboOp R q d n) := ⟨⟨1, ⟨1, map_one _⟩⟩⟩
instance : Add (JimboOp R q d n) :=
  ⟨fun a b => ⟨a.val + b.val, by
    obtain ⟨x, hx⟩ := a.prop; obtain ⟨y, hy⟩ := b.prop
    exact ⟨x + y, by rw [map_add, hx, hy]⟩⟩⟩
instance : Neg (JimboOp R q d n) :=
  ⟨fun a => ⟨-a.val, by
    obtain ⟨x, hx⟩ := a.prop
    exact ⟨-x, by rw [map_neg, hx]⟩⟩⟩
instance : Sub (JimboOp R q d n) :=
  ⟨fun a b => ⟨a.val - b.val, by
    obtain ⟨x, hx⟩ := a.prop; obtain ⟨y, hy⟩ := b.prop
    exact ⟨x - y, by rw [map_sub, hx, hy]⟩⟩⟩
instance : Mul (JimboOp R q d n) :=
  ⟨fun a b => ⟨a.val * b.val, by
    obtain ⟨x, hx⟩ := a.prop; obtain ⟨y, hy⟩ := b.prop
    exact ⟨x * y, by rw [map_mul, hx, hy]⟩⟩⟩
instance : SMul ℕ (JimboOp R q d n) :=
  ⟨fun k a => ⟨k • a.val, by
    obtain ⟨x, hx⟩ := a.prop
    exact ⟨k • x, by rw [map_nsmul, hx]⟩⟩⟩
instance : SMul ℤ (JimboOp R q d n) :=
  ⟨fun k a => ⟨k • a.val, by
    obtain ⟨x, hx⟩ := a.prop
    exact ⟨k • x, by rw [map_zsmul, hx]⟩⟩⟩
instance : SMul R (JimboOp R q d n) :=
  ⟨fun c a => ⟨c • a.val, by
    obtain ⟨x, hx⟩ := a.prop
    exact ⟨c • x, by rw [map_smul, hx]⟩⟩⟩

@[simp] lemma zero_val : (0 : JimboOp R q d n).val = 0 := rfl
@[simp] lemma one_val : (1 : JimboOp R q d n).val = 1 := rfl
@[simp] lemma add_val (a b : JimboOp R q d n) : (a + b).val = a.val + b.val := rfl
@[simp] lemma neg_val (a : JimboOp R q d n) : (-a).val = -a.val := rfl
@[simp] lemma sub_val (a b : JimboOp R q d n) : (a - b).val = a.val - b.val := rfl
@[simp] lemma mul_val (a b : JimboOp R q d n) : (a * b).val = a.val * b.val := rfl
@[simp] lemma smul_val (c : R) (a : JimboOp R q d n) : (c • a).val = c • a.val := rfl

instance : AddCommGroup (JimboOp R q d n) :=
  val_injective.addCommGroup val rfl (fun _ _ => rfl) (fun _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)

/-- Additive-group homomorphism projecting `JimboOp` onto `End_R((R^d)^{⊗ n})`. -/
def valHom : JimboOp R q d n →+ Module.End R (TensorSpace R d n) :=
  { toFun := val, map_zero' := rfl, map_add' := fun _ _ => rfl }

instance : Module R (JimboOp R q d n) :=
  val_injective.module R valHom (fun _ _ => rfl)

instance : Ring (JimboOp R q d n) where
  __ := (inferInstance : AddCommGroup (JimboOp R q d n))
  mul := (· * ·)
  one := 1
  mul_assoc a b c := JimboOp.ext (mul_assoc a.val b.val c.val)
  one_mul a := JimboOp.ext (one_mul a.val)
  mul_one a := JimboOp.ext (mul_one a.val)
  left_distrib a b c := JimboOp.ext (mul_add a.val b.val c.val)
  right_distrib a b c := JimboOp.ext (add_mul a.val b.val c.val)
  zero_mul a := JimboOp.ext (zero_mul a.val)
  mul_zero a := JimboOp.ext (mul_zero a.val)

instance : Algebra R (JimboOp R q d n) :=
  Algebra.ofModule
    (fun c a b => JimboOp.ext (smul_mul_assoc c a.val b.val))
    (fun c a b => JimboOp.ext (mul_smul_comm c a.val b.val))

end JimboOp

/-- Object type of the concrete Jimbo Schur–Weyl tensor category `JimboSchurWeylCat R q d`:
object `⟨n⟩` represents the `d^n`-dimensional `R`-module `TensorSpace R d n = ((Fin n → Fin d) → R)`. -/
@[ext]
structure JimboSchurWeylCat (R : Type u) [CommRing R] (q : Rˣ) (d : ℕ) where
  /-- Number of tensor factors of `R^d`. -/
  strands : ℕ
  deriving DecidableEq

/-- Morphism `R`-module in `JimboSchurWeylCat R q d`: concrete `R`-linear operators in
`JimboOp R q d n` when `X.strands = Y.strands = n`, and `0` otherwise. -/
@[ext]
structure JimboHom (R : Type u) [CommRing R] (q : Rˣ) (d : ℕ)
    (X Y : JimboSchurWeylCat R q d) where
  /-- Underlying `R`-linear operator family indexed by `X.strands = Y.strands`. -/
  toFun : (X.strands = Y.strands) → JimboOp R q d Y.strands

namespace JimboHom

variable {R q} {d : ℕ}

instance {X Y : JimboSchurWeylCat R q d} : Zero (JimboHom R q d X Y) := ⟨⟨fun _ => 0⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : Add (JimboHom R q d X Y) :=
  ⟨fun f g => ⟨fun h => f.toFun h + g.toFun h⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : Neg (JimboHom R q d X Y) :=
  ⟨fun f => ⟨fun h => -f.toFun h⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : Sub (JimboHom R q d X Y) :=
  ⟨fun f g => ⟨fun h => f.toFun h - g.toFun h⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : SMul ℕ (JimboHom R q d X Y) :=
  ⟨fun n f => ⟨fun h => n • f.toFun h⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : SMul ℤ (JimboHom R q d X Y) :=
  ⟨fun n f => ⟨fun h => n • f.toFun h⟩⟩
instance {X Y : JimboSchurWeylCat R q d} : SMul R (JimboHom R q d X Y) :=
  ⟨fun c f => ⟨fun h => c • f.toFun h⟩⟩

instance {X Y : JimboSchurWeylCat R q d} : AddCommGroup (JimboHom R q d X Y) where
  add_assoc a b c := by ext h; exact add_assoc _ _ _
  zero_add a := by ext h; exact zero_add _
  add_zero a := by ext h; exact add_zero _
  nsmul n a := n • a
  nsmul_zero a := by ext h; exact zero_nsmul _
  nsmul_succ n a := by ext h; exact succ_nsmul _ _
  neg_add_cancel a := by ext h; exact neg_add_cancel _
  zsmul n a := n • a
  zsmul_zero' a := by ext h; exact zero_zsmul _
  zsmul_succ' n a := by ext h; exact SubNegMonoid.zsmul_succ' n _
  zsmul_neg' n a := by ext h; exact SubNegMonoid.zsmul_neg' n _
  add_comm a b := by ext h; exact add_comm _ _
  sub_eq_add_neg a b := by ext h; exact sub_eq_add_neg _ _

instance {X Y : JimboSchurWeylCat R q d} : Module R (JimboHom R q d X Y) where
  one_smul a := by ext h; exact one_smul R _
  mul_smul c b a := by ext h; exact mul_smul c b _
  smul_zero c := by ext h; exact smul_zero c
  smul_add c a b := by ext h; exact smul_add c _ _
  add_smul c b a := by ext h; exact add_smul c b _
  zero_smul a := by ext h; exact zero_smul R _

/-- Extract the underlying concrete `R`-linear endomorphism in `End_R((R^d)^{⊗ n})`. -/
def toEnd {X : JimboSchurWeylCat R q d} (f : JimboHom R q d X X) :
    Module.End R (TensorSpace R d X.strands) :=
  (f.toFun rfl).val

end JimboHom

private def subCast (d : ℕ) {a b : ℕ} (h : a = b) :
    JimboOp R q d a →ₐ[R] JimboOp R q d b where
  toFun u := ⟨endCastAlg R d h u.val, by
    obtain ⟨x, hx⟩ := u.prop
    refine ⟨castStrandAlg R q h x, ?_⟩
    rw [← endCastAlg_intertwines, hx]⟩
  map_one' := JimboOp.ext (map_one _)
  map_mul' _ _ := JimboOp.ext (map_mul _ _ _)
  map_zero' := JimboOp.ext (map_zero _)
  map_add' _ _ := JimboOp.ext (map_add _ _ _)
  commutes' r := JimboOp.ext ((endCastAlg R d h).commutes r)

private lemma subCast_rfl (d a : ℕ) (u : JimboOp R q d a) :
    subCast R q d (rfl : a = a) u = u := by
  apply JimboOp.ext; rfl

private lemma subCast_comp (d : ℕ) {a b c : ℕ} (h₁ : a = b) (h₂ : b = c)
    (u : JimboOp R q d a) :
    subCast R q d h₂ (subCast R q d h₁ u) = subCast R q d (h₁.trans h₂) u := by
  apply JimboOp.ext; rfl

private def subWhiskerRight (d m k : ℕ) :
    JimboOp R q d m →ₐ[R] JimboOp R q d (m + k) where
  toFun u := ⟨endWhiskerRightAlg R d m k u.val, by
    obtain ⟨x, hx⟩ := u.prop
    refine ⟨shiftRightAlg R q m k x, ?_⟩
    rw [← endWhiskerRightAlg_intertwines, hx]⟩
  map_one' := JimboOp.ext (map_one _)
  map_mul' _ _ := JimboOp.ext (map_mul _ _ _)
  map_zero' := JimboOp.ext (map_zero _)
  map_add' _ _ := JimboOp.ext (map_add _ _ _)
  commutes' r := JimboOp.ext ((endWhiskerRightAlg R d m k).commutes r)

private def subWhiskerLeft (d m k : ℕ) :
    JimboOp R q d k →ₐ[R] JimboOp R q d (m + k) where
  toFun u := ⟨endWhiskerLeftAlg R d m k u.val, by
    obtain ⟨y, hy⟩ := u.prop
    refine ⟨shiftLeftAlg R q m k y, ?_⟩
    rw [← endWhiskerLeftAlg_intertwines, hy]⟩
  map_one' := JimboOp.ext (map_one _)
  map_mul' _ _ := JimboOp.ext (map_mul _ _ _)
  map_zero' := JimboOp.ext (map_zero _)
  map_add' _ _ := JimboOp.ext (map_add _ _ _)
  commutes' r := JimboOp.ext ((endWhiskerLeftAlg R d m k).commutes r)

private lemma subWhisker_commute (d m k : ℕ)
    (u : JimboOp R q d m) (v : JimboOp R q d k) :
    subWhiskerRight R q d m k u * subWhiskerLeft R q d m k v =
      subWhiskerLeft R q d m k v * subWhiskerRight R q d m k u := by
  obtain ⟨x, hx⟩ := u.prop
  obtain ⟨y, hy⟩ := v.prop
  apply JimboOp.ext
  change endWhiskerRightAlg R d m k u.val * endWhiskerLeftAlg R d m k v.val =
    endWhiskerLeftAlg R d m k v.val * endWhiskerRightAlg R d m k u.val
  rw [← hx, ← hy, endWhiskerRightAlg_intertwines, endWhiskerLeftAlg_intertwines,
    ← map_mul, ← map_mul, shiftRightAlg_commute_shiftLeftAlg]

/-- `Category` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : Category (JimboSchurWeylCat R q d) where
  Hom X Y := JimboHom R q d X Y
  id _ := ⟨fun _ => 1⟩
  comp {X Y Z} f g := ⟨fun hXZ =>
    if hXY : X.strands = Y.strands then
      subCast R q d (hXY.symm.trans hXZ) (f.toFun hXY) * g.toFun (hXY.symm.trans hXZ)
    else 0⟩
  id_comp {X Y} f := by
    apply JimboHom.ext; funext hXY; apply JimboOp.ext
    change (if h : X.strands = X.strands then _ else (0 : JimboOp R q d Y.strands)).val = _
    rw [dif_pos rfl, map_one, one_mul]
  comp_id {X Y} f := by
    apply JimboHom.ext; funext hXY; apply JimboOp.ext
    change (if h : X.strands = Y.strands then _ else (0 : JimboOp R q d Y.strands)).val = _
    rw [dif_pos hXY, mul_one, subCast_rfl]
  assoc {W X Y Z} f g l := by
    apply JimboHom.ext; funext hWZ; apply JimboOp.ext
    change (if hWY : W.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands)).val =
      (if hWX : W.strands = X.strands then _ else (0 : JimboOp R q d Z.strands)).val
    by_cases hWX : W.strands = X.strands
    · by_cases hXY : X.strands = Y.strands
      · have hWY : W.strands = Y.strands := hWX.trans hXY
        rw [dif_pos hWY, dif_pos hWX]
        change (subCast R q d _ (if hWX' : W.strands = X.strands then _ else 0) * _).val =
          (subCast R q d _ _ * (if hXY' : X.strands = Y.strands then _ else 0)).val
        rw [dif_pos hWX, dif_pos hXY, map_mul, subCast_comp, mul_assoc]
      · have hWY : ¬ W.strands = Y.strands := fun h => hXY (hWX.symm.trans h)
        rw [dif_neg hWY, dif_pos hWX]
        change (0 : JimboOp R q d Z.strands).val =
          (subCast R q d _ _ * (if hXY' : X.strands = Y.strands then _ else 0)).val
        rw [dif_neg hXY, mul_zero]
    · rw [dif_neg hWX]
      by_cases hWY : W.strands = Y.strands
      · rw [dif_pos hWY]
        change (subCast R q d _ (if hWX' : W.strands = X.strands then _ else 0) * _).val = 0
        rw [dif_neg hWX, map_zero, zero_mul]; rfl
      · rw [dif_neg hWY]

private lemma jimboCat_hom_ext {d : ℕ} {X Y : JimboSchurWeylCat R q d} {f g : X ⟶ Y}
    (h : ∀ p : X.strands = Y.strands, (f.toFun p).val = (g.toFun p).val) : f = g :=
  JimboHom.ext (funext fun p => JimboOp.ext (h p))

/-- `Preadditive` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : Preadditive (JimboSchurWeylCat R q d) where
  homGroup X Y := inferInstanceAs (AddCommGroup (JimboHom R q d X Y))
  add_comp P Q S f f' g := by
    apply jimboCat_hom_ext; intro hPS
    change (if hPQ : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands)).val =
      ((if hPQ1 : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands)) +
        (if hPQ2 : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands))).val
    by_cases hPQ : P.strands = Q.strands
    · rw [dif_pos hPQ, dif_pos hPQ, dif_pos hPQ]
      change (subCast R q d _ (f.toFun hPQ + f'.toFun hPQ) * _).val = _
      rw [map_add, add_mul]
    · rw [dif_neg hPQ, dif_neg hPQ, dif_neg hPQ, add_zero]
  comp_add P Q S f g g' := by
    apply jimboCat_hom_ext; intro hPS
    change (if hPQ : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands)).val =
      ((if hPQ1 : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands)) +
        (if hPQ2 : P.strands = Q.strands then _ else (0 : JimboOp R q d S.strands))).val
    by_cases hPQ : P.strands = Q.strands
    · rw [dif_pos hPQ, dif_pos hPQ, dif_pos hPQ]
      change (_ * (g.toFun _ + g'.toFun _)).val = _
      rw [mul_add]
    · rw [dif_neg hPQ, dif_neg hPQ, dif_neg hPQ, add_zero]

/-- `Linear R` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : Linear R (JimboSchurWeylCat R q d) where
  homModule X Y := inferInstanceAs (Module R (JimboHom R q d X Y))
  smul_comp X Y Z r f g := by
    apply jimboCat_hom_ext; intro hXZ
    change (if hXY : X.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands)).val =
      (r • (if hXY' : X.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands))).val
    by_cases hXY : X.strands = Y.strands
    · rw [dif_pos hXY, dif_pos hXY]
      change (subCast R q d _ (r • f.toFun hXY) * _).val = _
      rw [map_smul, smul_mul_assoc]
    · rw [dif_neg hXY, dif_neg hXY, smul_zero]
  comp_smul X Y Z f r g := by
    apply jimboCat_hom_ext; intro hXZ
    change (if hXY : X.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands)).val =
      (r • (if hXY' : X.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands))).val
    by_cases hXY : X.strands = Y.strands
    · rw [dif_pos hXY, dif_pos hXY]
      change (_ * (r • g.toFun _)).val = _
      rw [mul_smul_comm]
    · rw [dif_neg hXY, dif_neg hXY, smul_zero]

private noncomputable def jimboIsoOfEq (d : ℕ) {X Y : JimboSchurWeylCat R q d}
    (h : X.strands = Y.strands) : X ≅ Y where
  hom := ⟨fun _ => 1⟩
  inv := ⟨fun _ => 1⟩
  hom_inv_id := by
    apply jimboCat_hom_ext; intro hXX
    change (if hXY : X.strands = Y.strands then _ else (0 : JimboOp R q d X.strands)).val = 1
    rw [dif_pos h, map_one, mul_one]; rfl
  inv_hom_id := by
    apply jimboCat_hom_ext; intro hYY
    change (if hYX : Y.strands = X.strands then _ else (0 : JimboOp R q d Y.strands)).val = 1
    rw [dif_pos h.symm, map_one, mul_one]; rfl

/-- Monoidal structure data on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : MonoidalCategoryStruct (JimboSchurWeylCat R q d) where
  tensorObj X Y := ⟨X.strands + Y.strands⟩
  tensorUnit := ⟨0⟩
  whiskerLeft X {Y₁ Y₂} g := ⟨fun h =>
    subWhiskerLeft R q d X.strands Y₂.strands (g.toFun (Nat.add_left_cancel h))⟩
  whiskerRight {X₁ X₂} f Y := ⟨fun h =>
    subWhiskerRight R q d X₂.strands Y.strands (f.toFun (Nat.add_right_cancel h))⟩
  tensorHom {X₁ Y₁ X₂ Y₂} f g := ⟨fun h =>
    if h₁ : X₁.strands = Y₁.strands then
      have h₂ : X₂.strands = Y₂.strands := by dsimp at h; omega
      subWhiskerRight R q d Y₁.strands Y₂.strands (f.toFun h₁) *
        subWhiskerLeft R q d Y₁.strands Y₂.strands (g.toFun h₂)
    else 0⟩
  associator X Y Z := jimboIsoOfEq R q d (Nat.add_assoc X.strands Y.strands Z.strands)
  leftUnitor X := jimboIsoOfEq R q d (Nat.zero_add X.strands)
  rightUnitor X := jimboIsoOfEq R q d (Nat.add_zero X.strands)

@[simp]
private lemma jimboCat_tensorObj_strands (d : ℕ) (X Y : JimboSchurWeylCat R q d) :
    (X ⊗ Y).strands = X.strands + Y.strands := rfl

@[simp]
private lemma jimboCat_tensorUnit_strands (d : ℕ) :
    (𝟙_ (JimboSchurWeylCat R q d)).strands = 0 := rfl

/-- `MonoidalCategory` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : MonoidalCategory (JimboSchurWeylCat R q d) where
  tensorHom_def {X₁ Y₁ X₂ Y₂} f g := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands] at h
    change (if h₁ : X₁.strands = Y₁.strands then _ else (0 : JimboOp R q d _)).val =
      (if hR : X₁.strands + X₂.strands = Y₁.strands + X₂.strands then _ else (0 : JimboOp R q d _)).val
    by_cases h₁ : X₁.strands = Y₁.strands
    · have h₂ : X₂.strands = Y₂.strands := by omega
      cases X₁; cases Y₁; cases X₂; cases Y₂; dsimp at h₁ h₂; cases h₁; cases h₂
      rw [dif_pos rfl, dif_pos rfl, subCast_rfl]; rfl
    · have hR : ¬ X₁.strands + X₂.strands = Y₁.strands + X₂.strands := by omega
      rw [dif_neg h₁, dif_neg hR]
  id_tensorHom_id X₁ X₂ := by
    apply jimboCat_hom_ext; intro h
    change (if h₁ : X₁.strands = X₁.strands then _ else (0 : JimboOp R q d _)).val = 1
    rw [dif_pos rfl]; change (subWhiskerRight R q d _ _ 1 * subWhiskerLeft R q d _ _ 1).val = 1
    rw [map_one, map_one, mul_one]; rfl
  tensorHom_comp_tensorHom {X₁ Y₁ Z₁ X₂ Y₂ Z₂} f₁ f₂ g₁ g₂ := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands] at h
    change (if hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _
        else (0 : JimboOp R q d _)).val =
      (if hXZ₁ : X₁.strands = Z₁.strands then _ else (0 : JimboOp R q d _)).val
    by_cases h₁ : X₁.strands = Y₁.strands
    · by_cases h₂ : X₂.strands = Y₂.strands
      · by_cases h₃ : Y₁.strands = Z₁.strands
        · have h₄ : Y₂.strands = Z₂.strands := by omega
          cases X₁; cases Y₁; cases Z₁; cases X₂; cases Y₂; cases Z₂
          dsimp at h₁ h₂ h₃ h₄; cases h₁; cases h₂; cases h₃; cases h₄
          dsimp at h ⊢
          rw [dif_pos rfl, dif_pos rfl]
          change (subCast R q d rfl
              (if h₁' : _ = _ then _ else 0) *
              (if h₃' : _ = _ then _ else 0)).val =
            (subWhiskerRight R q d _ _ (if h₁'' : _ = _ then _ else 0) *
              subWhiskerLeft R q d _ _ (if h₂'' : _ = _ then _ else 0)).val
          rw [dif_pos rfl, dif_pos rfl, dif_pos rfl, dif_pos rfl, subCast_rfl, map_mul, map_mul]
          congr 1
          calc (subWhiskerRight R q d _ _ (f₁.toFun rfl) *
                subWhiskerLeft R q d _ _ (f₂.toFun rfl)) *
              (subWhiskerRight R q d _ _ (g₁.toFun rfl) *
                subWhiskerLeft R q d _ _ (g₂.toFun rfl))
              = subWhiskerRight R q d _ _ (f₁.toFun rfl) *
                  (subWhiskerLeft R q d _ _ (f₂.toFun rfl) *
                    subWhiskerRight R q d _ _ (g₁.toFun rfl)) *
                  subWhiskerLeft R q d _ _ (g₂.toFun rfl) := by simp only [mul_assoc]
            _ = subWhiskerRight R q d _ _ (f₁.toFun rfl) *
                  (subWhiskerRight R q d _ _ (g₁.toFun rfl) *
                    subWhiskerLeft R q d _ _ (f₂.toFun rfl)) *
                  subWhiskerLeft R q d _ _ (g₂.toFun rfl) := by
                rw [← subWhisker_commute]
            _ = (subWhiskerRight R q d _ _ (f₁.toFun rfl) *
                  subWhiskerRight R q d _ _ (g₁.toFun rfl)) *
                (subWhiskerLeft R q d _ _ (f₂.toFun rfl) *
                  subWhiskerLeft R q d _ _ (g₂.toFun rfl)) := by simp only [mul_assoc]
        · have hXZ₁ : ¬ X₁.strands = Z₁.strands := by omega
          rw [dif_neg hXZ₁]
          by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
          · rw [dif_pos hXY]
            change (subCast R q d _ _ * (if h₃' : Y₁.strands = Z₁.strands then _ else 0)).val = 0
            rw [dif_neg h₃, mul_zero]; rfl
          · rw [dif_neg hXY]
      · have hXY : ¬ X₁.strands + X₂.strands = Y₁.strands + Y₂.strands := by omega
        rw [dif_neg hXY]
        by_cases hXZ₁ : X₁.strands = Z₁.strands
        · rw [dif_pos hXZ₁]
          change 0 = (_ * subWhiskerLeft R q d _ _
            (if h₂' : X₂.strands = Y₂.strands then _ else 0)).val
          rw [dif_neg h₂, map_zero, mul_zero]; rfl
        · rw [dif_neg hXZ₁]
    · by_cases hXZ₁ : X₁.strands = Z₁.strands
      · rw [dif_pos hXZ₁]
        have rhs0 : (subWhiskerRight R q d Z₁.strands Z₂.strands ((f₁ ≫ g₁).toFun hXZ₁) *
            subWhiskerLeft R q d Z₁.strands Z₂.strands ((f₂ ≫ g₂).toFun (by omega))).val = 0 := by
          change (subWhiskerRight R q d _ _
            (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _).val = 0
          rw [dif_neg h₁, map_zero, zero_mul]; rfl
        rw [rhs0]
        by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
        · rw [dif_pos hXY]
          change (subCast R q d _ (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _).val = 0
          rw [dif_neg h₁, map_zero, zero_mul]; rfl
        · rw [dif_neg hXY]; rfl
      · rw [dif_neg hXZ₁]
        by_cases hXY : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
        · rw [dif_pos hXY]
          change (subCast R q d _ (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _).val = 0
          rw [dif_neg h₁, map_zero, zero_mul]; rfl
        · rw [dif_neg hXY]
  whiskerLeft_id _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_one _)
  id_whiskerRight _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_one _)
  associator_naturality {X₁ X₂ X₃ Y₁ Y₂ Y₃} f₁ f₂ f₃ := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands] at h
    have hA : ((X₁ ⊗ X₂) ⊗ X₃).strands = (X₁ ⊗ (X₂ ⊗ X₃)).strands := Nat.add_assoc _ _ _
    change (if hL : (X₁.strands + X₂.strands) + X₃.strands =
        (Y₁.strands + Y₂.strands) + Y₃.strands then _ else (0 : JimboOp R q d _)).val =
      (if hA' : ((X₁ ⊗ X₂) ⊗ X₃).strands = (X₁ ⊗ (X₂ ⊗ X₃)).strands then _
        else (0 : JimboOp R q d _)).val
    rw [dif_pos hA]
    by_cases h₁ : X₁.strands = Y₁.strands
    · by_cases h₂ : X₂.strands = Y₂.strands
      · have h₃ : X₃.strands = Y₃.strands := by omega
        cases X₁ with | mk s₁ =>
        cases Y₁ with | mk s₁' =>
        cases X₂ with | mk s₂ =>
        cases Y₂ with | mk s₂' =>
        cases X₃ with | mk s₃ =>
        cases Y₃ with | mk s₃' =>
        dsimp at h₁ h₂ h₃; cases h₁; cases h₂; cases h₃
        dsimp at h hA ⊢
        rw [dif_pos rfl]
        change (subCast R q d hA
            (if h₁₂ : s₁ + s₂ = s₁ + s₂ then _ else 0) * 1).val =
          (subCast R q d _ 1 *
            (if h₁' : s₁ = s₁ then _ else 0)).val
        rw [dif_pos rfl, dif_pos rfl, map_one, one_mul, mul_one]
        obtain ⟨x₁, hx₁⟩ := (f₁.toFun rfl).prop
        obtain ⟨x₂, hx₂⟩ := (f₂.toFun rfl).prop
        obtain ⟨x₃, hx₃⟩ := (f₃.toFun rfl).prop
        have hf12 : (f₁ ⊗ₘ f₂).toFun (rfl : s₁ + s₂ = s₁ + s₂) =
            subWhiskerRight R q d s₁ s₂ (f₁.toFun rfl) *
              subWhiskerLeft R q d s₁ s₂ (f₂.toFun rfl) := dif_pos rfl
        have hf23 : (f₂ ⊗ₘ f₃).toFun (rfl : s₂ + s₃ = s₂ + s₃) =
            subWhiskerRight R q d s₂ s₃ (f₂.toFun rfl) *
              subWhiskerLeft R q d s₂ s₃ (f₃.toFun rfl) := dif_pos rfl
        dsimp only [jimboCat_tensorObj_strands]
        rw [hf12, hf23]
        change endCastAlg R d hA
            (endWhiskerRightAlg R d (s₁ + s₂) s₃
              (endWhiskerRightAlg R d s₁ s₂ (f₁.toFun rfl).val *
                endWhiskerLeftAlg R d s₁ s₂ (f₂.toFun rfl).val) *
              endWhiskerLeftAlg R d (s₁ + s₂) s₃ (f₃.toFun rfl).val) =
          endWhiskerRightAlg R d s₁ (s₂ + s₃) (f₁.toFun rfl).val *
            endWhiskerLeftAlg R d s₁ (s₂ + s₃)
              (endWhiskerRightAlg R d s₂ s₃ (f₂.toFun rfl).val *
                endWhiskerLeftAlg R d s₂ s₃ (f₃.toFun rfl).val)
        rw [← hx₁, ← hx₂, ← hx₃]
        simp only [endWhiskerRightAlg_intertwines, endWhiskerLeftAlg_intertwines,
          endCastAlg_intertwines, map_mul,
          cast_shiftRight_assoc, cast_shiftMid_assoc, cast_shiftLeft_assoc, mul_assoc]
      · have h₁₂ : ¬ X₁.strands + X₂.strands = Y₁.strands + Y₂.strands := by omega
        refine Eq.trans ?_ ?_ (b := (0 : Module.End R _))
        · by_cases hL : (X₁.strands + X₂.strands) + X₃.strands =
              (Y₁.strands + Y₂.strands) + Y₃.strands
          · rw [dif_pos hL]
            change (subCast R q d _ (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _ else 0) * 1).val = 0
            rw [dif_neg h₁₂, map_zero, zero_mul]; rfl
          · rw [dif_neg hL]; rfl
        · symm
          change (subCast R q d _ 1 *
            (if h₁' : X₁.strands = Y₁.strands then
              _ * subWhiskerLeft R q d _ _ (if h₂' : X₂.strands = Y₂.strands then _ else 0)
            else 0)).val = 0
          rw [dif_pos h₁, dif_neg h₂, map_zero, mul_zero, mul_zero]; rfl
    · refine Eq.trans ?_ ?_ (b := (0 : Module.End R _))
      · by_cases hL : (X₁.strands + X₂.strands) + X₃.strands =
            (Y₁.strands + Y₂.strands) + Y₃.strands
        · rw [dif_pos hL]
          by_cases h₁₂ : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands
          · change (subCast R q d _
              (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then
                subWhiskerRight R q d _ _ (if h₁' : X₁.strands = Y₁.strands then _ else 0) * _
              else 0) * 1).val = 0
            rw [dif_pos h₁₂, dif_neg h₁, map_zero, zero_mul, map_zero, zero_mul]; rfl
          · change (subCast R q d _
              (if h₁₂' : X₁.strands + X₂.strands = Y₁.strands + Y₂.strands then _ else 0) * 1).val = 0
            rw [dif_neg h₁₂, map_zero, zero_mul]; rfl
        · rw [dif_neg hL]; rfl
      · symm
        change (subCast R q d _ 1 * (if h₁' : X₁.strands = Y₁.strands then _ else 0)).val = 0
        rw [dif_neg h₁, mul_zero]; rfl
  leftUnitor_naturality {X Y} f := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands, jimboCat_tensorUnit_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X; cases Y; dsimp at hXY; cases hXY
    change (if h₀ : 0 + _ = 0 + _ then _ else (0 : JimboOp R q d _)).val =
      (if h₁ : 0 + _ = _ then _ else (0 : JimboOp R q d _)).val
    rw [dif_pos rfl, dif_pos (Nat.zero_add _)]
    obtain ⟨x, hx⟩ := (f.toFun rfl).prop
    change (subCast R q d (Nat.zero_add _) (subWhiskerLeft R q d 0 _ (f.toFun rfl)) * 1).val =
      (subCast R q d _ 1 * f.toFun rfl).val
    rw [mul_one, map_one, one_mul]
    change endCastAlg R d (Nat.zero_add _) (endWhiskerLeftAlg R d 0 _ (f.toFun rfl).val) = (f.toFun rfl).val
    rw [← hx, endWhiskerLeftAlg_intertwines, endCastAlg_intertwines, cast_shiftLeft_zero]
  rightUnitor_naturality {X Y} f := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands, jimboCat_tensorUnit_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X; cases Y; dsimp at hXY; cases hXY
    change (if h₀ : _ + 0 = _ + 0 then _ else (0 : JimboOp R q d _)).val =
      (if h₁ : _ + 0 = _ then _ else (0 : JimboOp R q d _)).val
    rw [dif_pos rfl, dif_pos (Nat.add_zero _)]
    obtain ⟨x, hx⟩ := (f.toFun rfl).prop
    change (subCast R q d (Nat.add_zero _) (subWhiskerRight R q d _ 0 (f.toFun rfl)) * 1).val =
      (subCast R q d _ 1 * f.toFun rfl).val
    rw [mul_one, map_one, one_mul]
    change endCastAlg R d (Nat.add_zero _) (endWhiskerRightAlg R d _ 0 (f.toFun rfl).val) = (f.toFun rfl).val
    rw [← hx, endWhiskerRightAlg_intertwines, endCastAlg_intertwines, cast_shiftRight_zero]
  pentagon W X Y Z := by
    apply jimboCat_hom_ext; intro h
    have h₁ : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ (X ⊗ Y)) ⊗ Z).strands := by dsimp; omega
    have h₂ : ((W ⊗ (X ⊗ Y)) ⊗ Z).strands = (W ⊗ ((X ⊗ Y) ⊗ Z)).strands := by dsimp; omega
    have h₃ : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ X) ⊗ (Y ⊗ Z)).strands := by dsimp; omega
    change (if h₁' : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ (X ⊗ Y)) ⊗ Z).strands then _
        else (0 : JimboOp R q d _)).val =
      (if h₃' : (((W ⊗ X) ⊗ Y) ⊗ Z).strands = ((W ⊗ X) ⊗ (Y ⊗ Z)).strands then _
        else (0 : JimboOp R q d _)).val
    rw [dif_pos h₁, dif_pos h₃]
    change (subCast R q d _ (subWhiskerRight R q d _ _ 1) *
      (if h₂' : ((W ⊗ (X ⊗ Y)) ⊗ Z).strands = (W ⊗ ((X ⊗ Y) ⊗ Z)).strands then _
        else (0 : JimboOp R q d _))).val = (subCast R q d _ 1 * 1).val
    rw [dif_pos h₂]
    change (subCast R q d _ (subWhiskerRight R q d _ _ 1) *
      (subCast R q d _ 1 * subWhiskerLeft R q d _ _ 1)).val = (subCast R q d _ 1 * 1).val
    simp
  triangle X Y := by
    apply jimboCat_hom_ext; intro h
    have h₁ : ((X ⊗ 𝟙_ (JimboSchurWeylCat R q d)) ⊗ Y).strands =
        (X ⊗ (𝟙_ (JimboSchurWeylCat R q d) ⊗ Y)).strands := by dsimp; omega
    change (if h₁' : ((X ⊗ 𝟙_ (JimboSchurWeylCat R q d)) ⊗ Y).strands =
        (X ⊗ (𝟙_ (JimboSchurWeylCat R q d) ⊗ Y)).strands then _
        else (0 : JimboOp R q d _)).val =
      (subWhiskerRight R q d _ _ 1).val
    rw [dif_pos h₁]
    change (subCast R q d _ 1 * subWhiskerLeft R q d _ _ 1).val =
      (subWhiskerRight R q d _ _ 1).val
    simp

/-- `MonoidalPreadditive` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : MonoidalPreadditive (JimboSchurWeylCat R q d) where
  whiskerLeft_zero := by intro X Y Z; apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_zero _)
  zero_whiskerRight := by intro X Y Z; apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_zero _)
  whiskerLeft_add _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_add _ _ _)
  add_whiskerRight _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_add _ _ _)

/-- `MonoidalLinear R` instance on `JimboSchurWeylCat R q d`. -/
noncomputable instance (d : ℕ) : MonoidalLinear R (JimboSchurWeylCat R q d) where
  whiskerLeft_smul _ {_ _} _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_smul _ _ _)
  smul_whiskerRight _ {_ _} _ _ := by apply jimboCat_hom_ext; intro h; exact congrArg JimboOp.val (map_smul _ _ _)

/-- Underlying `HeckeCat → JimboSchurWeylCat` functor mapping `⟨n⟩ ↦ ⟨n⟩` and evaluating Hecke
morphisms via the quantum Schur–Weyl representation `jimboRepAlgHom R q d n`. -/
noncomputable def tauJimboFunctor (d : ℕ) : HeckeCat R q ⥤ JimboSchurWeylCat R q d where
  obj X := ⟨X.strands⟩
  map {X Y} f := ⟨fun h => ⟨jimboRepAlgHom R q d Y.strands (f.toFun h), ⟨f.toFun h, rfl⟩⟩⟩
  map_id _ := by apply jimboCat_hom_ext; intro h; exact map_one _
  map_comp {X Y Z} f g := by
    apply jimboCat_hom_ext; intro hXZ
    change jimboRepAlgHom R q d Z.strands
        (if hXY : X.strands = Y.strands then _ else 0) =
      (if hXY : X.strands = Y.strands then _ else (0 : JimboOp R q d Z.strands)).val
    by_cases hXY : X.strands = Y.strands
    · rw [dif_pos hXY, dif_pos hXY, map_mul, ← endCastAlg_intertwines]; rfl
    · rw [dif_neg hXY, dif_neg hXY, map_zero]; rfl

/-- `tauJimboFunctor` is additive. -/
noncomputable instance (d : ℕ) : (tauJimboFunctor R q d).Additive where
  map_add := by intro X Y f g; apply jimboCat_hom_ext; intro h; exact map_add _ _ _

/-- `tauJimboFunctor` is `R`-linear. -/
noncomputable instance (d : ℕ) : Functor.Linear R (tauJimboFunctor R q d) where
  map_smul := by intro X Y f r; apply jimboCat_hom_ext; intro h; exact map_smul _ _ _

@[simp]
private lemma tauJimboFunctor_obj_unit (d : ℕ) :
    (tauJimboFunctor R q d).obj (𝟙_ (HeckeCat R q)) = 𝟙_ (JimboSchurWeylCat R q d) := rfl

@[simp]
private lemma tauJimboFunctor_obj_tensor (d : ℕ) (X Y : HeckeCat R q) :
    (tauJimboFunctor R q d).obj (X ⊗ Y) =
      (tauJimboFunctor R q d).obj X ⊗ (tauJimboFunctor R q d).obj Y := rfl

/-- **`F1` Lax Monoidal Structure on `tauJimboFunctor R q d`.** -/
noncomputable instance (d : ℕ) : (tauJimboFunctor R q d).LaxMonoidal where
  ε := 𝟙 (𝟙_ (JimboSchurWeylCat R q d))
  μ X Y := 𝟙 ((tauJimboFunctor R q d).obj X ⊗ (tauJimboFunctor R q d).obj Y)
  μ_natural_left {X Y} f X' := by
    rw [Category.comp_id, Category.id_comp]
    apply jimboCat_hom_ext; intro h
    exact endWhiskerRightAlg_intertwines R q d _ _ _
  μ_natural_right {X Y} X' f := by
    rw [Category.comp_id, Category.id_comp]
    apply jimboCat_hom_ext; intro h
    exact endWhiskerLeftAlg_intertwines R q d _ _ _
  associativity X Y Z := by
    dsimp only [tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.id_whiskerRight, MonoidalCategory.whiskerLeft_id,
      Category.id_comp, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact map_one (jimboRepAlgHom R q d _)
  left_unitality X := by
    dsimp only [tauJimboFunctor_obj_unit, tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.id_whiskerRight, Category.id_comp]
    apply jimboCat_hom_ext; intro h
    exact (map_one (jimboRepAlgHom R q d _)).symm
  right_unitality X := by
    dsimp only [tauJimboFunctor_obj_unit, tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.whiskerLeft_id, Category.id_comp]
    apply jimboCat_hom_ext; intro h
    exact (map_one (jimboRepAlgHom R q d _)).symm

/-- **`F1` Oplax Monoidal Structure on `tauJimboFunctor R q d`.** -/
noncomputable instance (d : ℕ) : (tauJimboFunctor R q d).OplaxMonoidal where
  η := 𝟙 (𝟙_ (JimboSchurWeylCat R q d))
  δ X Y := 𝟙 ((tauJimboFunctor R q d).obj (X ⊗ Y))
  δ_natural_left {X Y} f X' := by
    rw [Category.id_comp, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact endWhiskerRightAlg_intertwines R q d _ _ _
  δ_natural_right {X Y} X' f := by
    rw [Category.id_comp, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact endWhiskerLeftAlg_intertwines R q d _ _ _
  oplax_associativity X Y Z := by
    dsimp only [tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.id_whiskerRight, MonoidalCategory.whiskerLeft_id,
      Category.id_comp, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact (map_one (jimboRepAlgHom R q d _)).symm
  oplax_left_unitality X := by
    dsimp only [tauJimboFunctor_obj_unit, tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.id_whiskerRight, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact (map_one (jimboRepAlgHom R q d _)).symm
  oplax_right_unitality X := by
    dsimp only [tauJimboFunctor_obj_unit, tauJimboFunctor_obj_tensor]
    simp only [MonoidalCategory.whiskerLeft_id, Category.comp_id]
    apply jimboCat_hom_ext; intro h
    exact (map_one (jimboRepAlgHom R q d _)).symm

/-- **`F1` Strong Monoidal Functor (`Functor.Monoidal (tauJimboFunctor R q d)`):**
`τ_d : HeckeCat R q ⥤ JimboSchurWeylCat R q d` is a genuine strong monoidal functor. -/
noncomputable instance (d : ℕ) : (tauJimboFunctor R q d).Monoidal where
  ε_η := Category.id_comp _
  η_ε := Category.id_comp _
  μ_δ _ _ := Category.id_comp _
  δ_μ _ _ := Category.id_comp _

/-- Concrete Jimbo `R`-matrix shuffle braiding `β^R_{X, Y} : X ⊗ Y ≅ Y ⊗ X` on `JimboSchurWeylCat R q d`. -/
noncomputable def jimboBraidingIso (d : ℕ) (X Y : JimboSchurWeylCat R q d) : X ⊗ Y ≅ Y ⊗ X where
  hom := (tauJimboFunctor R q d).map (β_ (⟨X.strands⟩ : HeckeCat R q) (⟨Y.strands⟩ : HeckeCat R q)).hom
  inv := (tauJimboFunctor R q d).map (β_ (⟨X.strands⟩ : HeckeCat R q) (⟨Y.strands⟩ : HeckeCat R q)).inv
  hom_inv_id := by
    rw [← CategoryTheory.Functor.map_comp, Iso.hom_inv_id, CategoryTheory.Functor.map_id]
    rfl
  inv_hom_id := by
    rw [← CategoryTheory.Functor.map_comp, Iso.inv_hom_id, CategoryTheory.Functor.map_id]
    rfl

/-- `BraidedCategory` instance on `JimboSchurWeylCat R q d` induced by the Jimbo `R`-matrix shuffle. -/
noncomputable instance (d : ℕ) : BraidedCategory (JimboSchurWeylCat R q d) where
  braiding := jimboBraidingIso R q d
  braiding_naturality_right X {Y Z} f := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands] at h
    have hYZ : Y.strands = Z.strands := by omega
    cases Y with | mk n =>
    cases Z with | mk n' =>
    dsimp at hYZ; cases hYZ
    obtain ⟨y, hy⟩ := (f.toFun rfl).prop
    let fH : (⟨n⟩ : HeckeCat R q) ⟶ ⟨n⟩ := ⟨fun _ => y⟩
    have hf : (tauJimboFunctor R q d).map fH = f := by
      apply jimboCat_hom_ext; intro h'; cases h'; exact hy
    rw [← hf]
    have hnat := congrArg (tauJimboFunctor R q d).map
      (BraidedCategory.braiding_naturality_right (⟨X.strands⟩ : HeckeCat R q) fH)
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp] at hnat
    have hwL : (tauJimboFunctor R q d).map (⟨X.strands⟩ ◁ fH) = X ◁ (tauJimboFunctor R q d).map fH := by
      apply jimboCat_hom_ext; intro h'; exact (endWhiskerLeftAlg_intertwines R q d _ _ _).symm
    have hwR : (tauJimboFunctor R q d).map (fH ▷ ⟨X.strands⟩) = (tauJimboFunctor R q d).map fH ▷ X := by
      apply jimboCat_hom_ext; intro h'; exact (endWhiskerRightAlg_intertwines R q d _ _ _).symm
    rw [hwL, hwR] at hnat
    exact congrArg (fun k => (k.toFun h).val) hnat
  braiding_naturality_left {X Y} f Z := by
    apply jimboCat_hom_ext; intro h; simp only [jimboCat_tensorObj_strands] at h
    have hXY : X.strands = Y.strands := by omega
    cases X with | mk m =>
    cases Y with | mk m' =>
    dsimp at hXY; cases hXY
    obtain ⟨x, hx⟩ := (f.toFun rfl).prop
    let fH : (⟨m⟩ : HeckeCat R q) ⟶ ⟨m⟩ := ⟨fun _ => x⟩
    have hf : (tauJimboFunctor R q d).map fH = f := by
      apply jimboCat_hom_ext; intro h'; cases h'; exact hx
    rw [← hf]
    have hnat := congrArg (tauJimboFunctor R q d).map
      (BraidedCategory.braiding_naturality_left fH (⟨Z.strands⟩ : HeckeCat R q))
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp] at hnat
    have hwR : (tauJimboFunctor R q d).map (fH ▷ ⟨Z.strands⟩) = (tauJimboFunctor R q d).map fH ▷ Z := by
      apply jimboCat_hom_ext; intro h'; exact (endWhiskerRightAlg_intertwines R q d _ _ _).symm
    have hwL : (tauJimboFunctor R q d).map (⟨Z.strands⟩ ◁ fH) = Z ◁ (tauJimboFunctor R q d).map fH := by
      apply jimboCat_hom_ext; intro h'; exact (endWhiskerLeftAlg_intertwines R q d _ _ _).symm
    rw [hwR, hwL] at hnat
    exact congrArg (fun k => (k.toFun h).val) hnat
  hexagon_forward X Y Z := by
    have hhex := congrArg (tauJimboFunctor R q d).map
      (BraidedCategory.hexagon_forward (⟨X.strands⟩ : HeckeCat R q) ⟨Y.strands⟩ ⟨Z.strands⟩)
    simp only [CategoryTheory.Functor.map_comp] at hhex
    have ha1 : (tauJimboFunctor R q d).map (α_ (⟨X.strands⟩ : HeckeCat R q) ⟨Y.strands⟩ ⟨Z.strands⟩).hom =
        (α_ X Y Z).hom := by apply jimboCat_hom_ext; intro h; exact map_one _
    have ha2 : (tauJimboFunctor R q d).map (α_ (⟨Y.strands⟩ : HeckeCat R q) ⟨Z.strands⟩ ⟨X.strands⟩).hom =
        (α_ Y Z X).hom := by apply jimboCat_hom_ext; intro h; exact map_one _
    have ha3 : (tauJimboFunctor R q d).map (α_ (⟨Y.strands⟩ : HeckeCat R q) ⟨X.strands⟩ ⟨Z.strands⟩).hom =
        (α_ Y X Z).hom := by apply jimboCat_hom_ext; intro h; exact map_one _
    have hwR : (tauJimboFunctor R q d).map ((β_ (⟨X.strands⟩ : HeckeCat R q) ⟨Y.strands⟩).hom ▷ ⟨Z.strands⟩) =
        (jimboBraidingIso R q d X Y).hom ▷ Z := by
      apply jimboCat_hom_ext; intro h; exact (endWhiskerRightAlg_intertwines R q d _ _ _).symm
    have hwL : (tauJimboFunctor R q d).map (⟨Y.strands⟩ ◁ (β_ (⟨X.strands⟩ : HeckeCat R q) ⟨Z.strands⟩).hom) =
        Y ◁ (jimboBraidingIso R q d X Z).hom := by
      apply jimboCat_hom_ext; intro h; exact (endWhiskerLeftAlg_intertwines R q d _ _ _).symm
    rw [ha1, ha2, ha3, hwR, hwL] at hhex
    exact hhex
  hexagon_reverse X Y Z := by
    have hhex := congrArg (tauJimboFunctor R q d).map
      (BraidedCategory.hexagon_reverse (⟨X.strands⟩ : HeckeCat R q) ⟨Y.strands⟩ ⟨Z.strands⟩)
    simp only [CategoryTheory.Functor.map_comp] at hhex
    have ha1 : (tauJimboFunctor R q d).map (α_ (⟨X.strands⟩ : HeckeCat R q) ⟨Y.strands⟩ ⟨Z.strands⟩).inv =
        (α_ X Y Z).inv := by apply jimboCat_hom_ext; intro h; exact map_one _
    have ha2 : (tauJimboFunctor R q d).map (α_ (⟨Z.strands⟩ : HeckeCat R q) ⟨X.strands⟩ ⟨Y.strands⟩).inv =
        (α_ Z X Y).inv := by apply jimboCat_hom_ext; intro h; exact map_one _
    have ha3 : (tauJimboFunctor R q d).map (α_ (⟨X.strands⟩ : HeckeCat R q) ⟨Z.strands⟩ ⟨Y.strands⟩).inv =
        (α_ X Z Y).inv := by apply jimboCat_hom_ext; intro h; exact map_one _
    have hwL : (tauJimboFunctor R q d).map (⟨X.strands⟩ ◁ (β_ (⟨Y.strands⟩ : HeckeCat R q) ⟨Z.strands⟩).hom) =
        X ◁ (jimboBraidingIso R q d Y Z).hom := by
      apply jimboCat_hom_ext; intro h; exact (endWhiskerLeftAlg_intertwines R q d _ _ _).symm
    have hwR : (tauJimboFunctor R q d).map ((β_ (⟨X.strands⟩ : HeckeCat R q) ⟨Z.strands⟩).hom ▷ ⟨Y.strands⟩) =
        (jimboBraidingIso R q d X Z).hom ▷ Y := by
      apply jimboCat_hom_ext; intro h; exact (endWhiskerRightAlg_intertwines R q d _ _ _).symm
    rw [ha1, ha2, ha3, hwL, hwR] at hhex
    exact hhex

/-- **`F2` Braided Monoidal Functor (`Functor.Braided (tauJimboFunctor R q d)`):**
`τ_d : HeckeCat R q ⥤ JimboSchurWeylCat R q d` preserves the braiding (`R`-matrix shuffle) for
every dimension `d : ℕ` and every pair of strand counts `X, Y`. -/
noncomputable instance (d : ℕ) : (tauJimboFunctor R q d).Braided :=
  Functor.Braided.mk fun X Y => by
    change 𝟙 _ ≫ (tauJimboFunctor R q d).map (β_ X Y).hom =
      (β_ ((tauJimboFunctor R q d).obj X) ((tauJimboFunctor R q d).obj Y)).hom ≫ 𝟙 _
    rw [Category.id_comp, Category.comp_id]
    cases X; cases Y; rfl

/-- Evaluation of `tauJimboFunctor` on the 2-strand braiding `β_{⟨1⟩, ⟨1⟩}` equals the concrete
`d² × d²` Jimbo `R`-matrix operator `jimboAdj R q d 2 0`. -/
theorem tauJimbo_map_braiding_one_one (d : ℕ) :
    JimboHom.toEnd ((tauJimboFunctor R q d).map (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom) =
      jimboAdj R q d 2 ⟨0, by decide⟩ := by
  change jimboRepAlgHom R q d 2 (HeckeHom.toEnd (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom) = _
  rw [braiding_one_one_toEnd, jimboRepAlgHom_gen]

end JimboBraidedFunctor

/-! ## §5. `H_2(q)` & `H_3(q)` Algebra Equivalences & Ocneanu / RT Markov Trace Compatibility -/

section MarkovBridges

variable (R : Type u) [CommRing R] (q : Rˣ)

/-- Canonical `R`-algebra homomorphism from `StrandHecke R q 2` onto `H2A R (q - q⁻¹)`. -/
noncomputable def toH2AAlgHom : StrandHecke R q 2 →ₐ[R] H2A R (heckeParam R q) :=
  strandLift R q (fun _ => (⟨0, 1⟩ : H2A R (heckeParam R q)))
    (fun _ => by apply H2A.ext <;> simp)
    (fun i hi => absurd hi (by omega))
    (fun i j hij => absurd hij (by omega))

/-- Inverse `R`-algebra homomorphism from `H2A R (q - q⁻¹)` onto `StrandHecke R q 2`. -/
noncomputable def ofH2AAlgHom : H2A R (heckeParam R q) →ₐ[R] StrandHecke R q 2 where
  toFun x := x.a • 1 + x.b • gen R q 2 ⟨0, by decide⟩
  map_one' := by simp
  map_mul' x y := by
    have hq := gen_quadratic R q 2 ⟨0, by decide⟩
    set t0 := gen R q 2 ⟨0, by decide⟩
    have expand_rhs :
        (x.a • (1 : StrandHecke R q 2) + x.b • t0) * (y.a • 1 + y.b • t0) =
          (x.a * y.a) • 1 + (x.a * y.b) • t0 + (x.b * y.a) • t0 +
            (x.b * y.b) • (t0 * t0) := by
      simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
        smul_add, smul_smul, mul_comm y.a x.a, mul_comm y.a x.b,
        mul_comm y.b x.a, mul_comm y.b x.b]
      abel
    change (x.a * y.a + x.b * y.b) • (1 : StrandHecke R q 2) +
        (x.a * y.b + x.b * y.a + heckeParam R q * (x.b * y.b)) • t0 =
      (x.a • 1 + x.b • t0) * (y.a • 1 + y.b • t0)
    rw [expand_rhs, hq]
    simp only [smul_add, add_smul, smul_smul, mul_comm (x.b * y.b) (heckeParam R q)]
    abel
  map_zero' := by simp
  map_add' x y := by simp only [H2A.add_a, H2A.add_b, add_smul]; abel
  commutes' r := by simp [Algebra.algebraMap_eq_smul_one]

/-- **`n = 2` `R`-Algebra Equivalence (`strandHeckeTwoEquiv`):**
`StrandHecke R q 2 ≃ₐ[R] H2A R (q - q⁻¹)` over arbitrary `[CommRing R]`. -/
noncomputable def strandHeckeTwoEquiv : StrandHecke R q 2 ≃ₐ[R] H2A R (heckeParam R q) :=
  AlgEquiv.ofAlgHom (toH2AAlgHom R q) (ofH2AAlgHom R q)
    (by
      ext x <;> simp [toH2AAlgHom, ofH2AAlgHom])
    (by
      apply strandHom_ext R q; intro i; fin_cases i
      simp [toH2AAlgHom, ofH2AAlgHom])

/-- Non-symmetry of the categorical braiding `β_{⟨1⟩, ⟨1⟩}` whenever `q - q⁻¹ ≠ 0`:
`β_{⟨1⟩, ⟨1⟩}² ≠ 𝟙 (⟨1⟩ ⊗ ⟨1⟩)`. -/
theorem braiding_one_one_sq_ne_id (hneq : heckeParam R q ≠ 0) :
    (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom ≫
        (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom ≠
      𝟙 ((⟨1⟩ : HeckeCat R q) ⊗ (⟨1⟩ : HeckeCat R q)) := by
  intro hEq
  have h1 := congrArg (fun f => (toH2AAlgHom R q (HeckeHom.toEnd f)).b) hEq
  rw [braiding_one_one_quadratic] at h1
  dsimp only at h1
  have hadd : HeckeHom.toEnd
      (heckeParam R q • (β_ (⟨1⟩ : HeckeCat R q) (⟨1⟩ : HeckeCat R q)).hom +
        𝟙 ((⟨1⟩ : HeckeCat R q) ⊗ (⟨1⟩ : HeckeCat R q))) =
      heckeParam R q • HeckeHom.toEnd (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom +
        (1 : StrandHecke R q _) := rfl
  rw [hadd, braiding_one_one_toEnd] at h1
  change (toH2AAlgHom R q (heckeParam R q • gen R q 2 ⟨0, by decide⟩ + 1)).b =
    (toH2AAlgHom R q 1).b at h1
  simp [toH2AAlgHom] at h1
  exact hneq h1

/-- Canonical `R`-algebra homomorphism from `StrandHecke R q 3` onto `H3A R (q - q⁻¹)` sending
`T_0 ↦ s_0` (`![0, 1, 0, 0, 0, 0]`) and `T_1 ↦ s_1` (`![0, 0, 1, 0, 0, 0]`). -/
noncomputable def toH3AAlgHom : StrandHecke R q 3 →ₐ[R] H3A R (heckeParam R q) :=
  strandLift R q
    (fun i => if i.val = 0 then ⟨![0, 1, 0, 0, 0, 0]⟩ else ⟨![0, 0, 1, 0, 0, 0]⟩)
    (fun i => by
      fin_cases i <;> (apply H3A.ext; funext k; fin_cases k <;>
        simp [mulNF, mulσ₀, mulσ₁, unitNF]))
    (fun i hi => by
      have hi0 : i = ⟨0, by decide⟩ := by apply Fin.ext; dsimp at hi ⊢; omega
      subst hi0
      apply H3A.ext; funext k; fin_cases k <;> simp [mulNF, mulσ₀, mulσ₁])
    (fun i j hij => absurd hij (by omega))

/-- Explicit `R`-linear section `H3A R (q - q⁻¹) →ₗ[R] StrandHecke R q 3` on the 6-element
normal-form basis `[1, T_0, T_1, T_1 T_0, T_0 T_1, T_0 T_1 T_0]`. -/
noncomputable def ofH3ALin : H3A R (heckeParam R q) →ₗ[R] StrandHecke R q 3 where
  toFun w :=
    let t0 := gen R q 3 ⟨0, by decide⟩
    let t1 := gen R q 3 ⟨1, by decide⟩
    w.v 0 • 1 + w.v 1 • t0 + w.v 2 • t1 +
      w.v 3 • (t1 * t0) + w.v 4 • (t0 * t1) + w.v 5 • (t0 * t1 * t0)
  map_add' x y := by
    dsimp; simp only [add_smul]; abel
  map_smul' c x := by
    dsimp; simp only [mul_smul, smul_add]

private lemma toH3A_ofH3A (w : H3A R (heckeParam R q)) :
    toH3AAlgHom R q (ofH3ALin R q w) = w := by
  apply H3A.ext; funext k
  dsimp [ofH3ALin]
  simp only [map_add, map_smul, map_one, map_mul, toH3AAlgHom, strandLift_gen,
    H3A.add_v, H3A.smul_v, H3A.mul_v, H3A.one_v,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  fin_cases k <;> simp [mulNF, mulσ₀, mulσ₁, unitNF]

private lemma ofH3A_toH3A (x : StrandHecke R q 3) :
    ofH3ALin R q (toH3AAlgHom R q x) = x := by
  let t0 := gen R q 3 ⟨0, by decide⟩
  let t1 := gen R q 3 ⟨1, by decide⟩
  have hq0 : t0 * t0 = heckeParam R q • t0 + 1 := gen_quadratic R q 3 ⟨0, by decide⟩
  have hq1 : t1 * t1 = heckeParam R q • t1 + 1 := gen_quadratic R q 3 ⟨1, by decide⟩
  have hbr : t0 * t1 * t0 = t1 * t0 * t1 := gen_braid R q 3 ⟨0, by decide⟩ (by decide)
  have hleft0 : ∀ w : H3A R (heckeParam R q),
      t0 * ofH3ALin R q w = ofH3ALin R q (⟨![0, 1, 0, 0, 0, 0]⟩ * w) := by
    intro w
    have hw : mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v =
        ![w.v 1, w.v 0 + heckeParam R q * w.v 1, w.v 4, w.v 5,
          w.v 2 + heckeParam R q * w.v 4, w.v 3 + heckeParam R q * w.v 5] := by
      funext k; fin_cases k <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
    change t0 * (w.v 0 • 1 + w.v 1 • t0 + w.v 2 • t1 +
        w.v 3 • (t1 * t0) + w.v 4 • (t0 * t1) + w.v 5 • (t0 * t1 * t0)) =
      mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 0 • 1 +
        mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 1 • t0 +
        mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 2 • t1 +
        mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 3 • (t1 * t0) +
        mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 4 • (t0 * t1) +
        mulNF (heckeParam R q) ![0, 1, 0, 0, 0, 0] w.v 5 • (t0 * t1 * t0)
    rw [hw]
    dsimp
    have p0 : t0 * 1 = t0 := mul_one t0
    have p1 : t0 * t0 = heckeParam R q • t0 + 1 := hq0
    have p3 : t0 * (t1 * t0) = t0 * t1 * t0 := (mul_assoc t0 t1 t0).symm
    have p4 : t0 * (t0 * t1) = t1 + heckeParam R q • (t0 * t1) := by
      rw [← mul_assoc, hq0, add_mul, smul_mul_assoc, one_mul, add_comm]
    have p5 : t0 * (t0 * t1 * t0) = t1 * t0 + heckeParam R q • (t0 * t1 * t0) := by
      calc t0 * (t0 * t1 * t0) = (t0 * t0) * (t1 * t0) := by simp only [mul_assoc]
        _ = (heckeParam R q • t0 + 1) * (t1 * t0) := by rw [hq0]
        _ = t1 * t0 + heckeParam R q • (t0 * t1 * t0) := by
          rw [add_mul, smul_mul_assoc, one_mul, ← mul_assoc t0 t1 t0, add_comm]
    simp only [mul_add, mul_smul_comm, p0, p1, p3, p4, p5, smul_add, add_smul, smul_smul,
      mul_comm (w.v 1) (heckeParam R q), mul_comm (w.v 4) (heckeParam R q),
      mul_comm (w.v 5) (heckeParam R q)]
    abel
  have hleft1 : ∀ w : H3A R (heckeParam R q),
      t1 * ofH3ALin R q w = ofH3ALin R q (⟨![0, 0, 1, 0, 0, 0]⟩ * w) := by
    intro w
    have hw : mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v =
        ![w.v 2, w.v 3, w.v 0 + heckeParam R q * w.v 2,
          w.v 1 + heckeParam R q * w.v 3, w.v 5, w.v 4 + heckeParam R q * w.v 5] := by
      funext k; fin_cases k <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
    change t1 * (w.v 0 • 1 + w.v 1 • t0 + w.v 2 • t1 +
        w.v 3 • (t1 * t0) + w.v 4 • (t0 * t1) + w.v 5 • (t0 * t1 * t0)) =
      mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 0 • 1 +
        mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 1 • t0 +
        mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 2 • t1 +
        mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 3 • (t1 * t0) +
        mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 4 • (t0 * t1) +
        mulNF (heckeParam R q) ![0, 0, 1, 0, 0, 0] w.v 5 • (t0 * t1 * t0)
    rw [hw]
    dsimp
    have p0 : t1 * 1 = t1 := mul_one t1
    have p2 : t1 * t1 = heckeParam R q • t1 + 1 := hq1
    have p3 : t1 * (t1 * t0) = t0 + heckeParam R q • (t1 * t0) := by
      rw [← mul_assoc, hq1, add_mul, smul_mul_assoc, one_mul, add_comm]
    have p4 : t1 * (t0 * t1) = t0 * t1 * t0 := by
      rw [← mul_assoc, ← hbr]
    have p5 : t1 * (t0 * t1 * t0) = t0 * t1 + heckeParam R q • (t0 * t1 * t0) := by
      calc t1 * (t0 * t1 * t0) = (t1 * t0 * t1) * t0 := by simp only [mul_assoc]
        _ = (t0 * t1 * t0) * t0 := by rw [← hbr]
        _ = (t0 * t1) * (t0 * t0) := by simp only [mul_assoc]
        _ = (t0 * t1) * (heckeParam R q • t0 + 1) := by rw [hq0]
        _ = t0 * t1 + heckeParam R q • (t0 * t1 * t0) := by
          rw [mul_add, mul_smul_comm, mul_one, add_comm]
    simp only [mul_add, mul_smul_comm, p0, p2, p3, p4, p5, smul_add, add_smul, smul_smul,
      mul_comm (w.v 2) (heckeParam R q), mul_comm (w.v 3) (heckeParam R q),
      mul_comm (w.v 5) (heckeParam R q)]
    abel
  -- Induct over `adjoin_gen_eq_top` using the `R`-linear endomorphism identity:
  have hx : x ∈ Algebra.adjoin R (Set.range (gen R q 3)) := by
    rw [adjoin_gen_eq_top]; trivial
  have hind : ∀ z ∈ Algebra.adjoin R (Set.range (gen R q 3)),
      ∀ y : StrandHecke R q 3, ofH3ALin R q (toH3AAlgHom R q y) = y →
        ofH3ALin R q (toH3AAlgHom R q (z * y)) = z * y := by
    intro z hz
    induction hz using Algebra.adjoin_induction with
    | mem g hg =>
      obtain ⟨i, rfl⟩ := hg
      intro y hy
      fin_cases i
      · rw [map_mul, show toH3AAlgHom R q (gen R q 3 ⟨0, by decide⟩) = ⟨![0, 1, 0, 0, 0, 0]⟩ by
          simp [toH3AAlgHom], ← hleft0, hy]
      · rw [map_mul, show toH3AAlgHom R q (gen R q 3 ⟨1, by decide⟩) = ⟨![0, 0, 1, 0, 0, 0]⟩ by
          simp [toH3AAlgHom], ← hleft1, hy]
    | algebraMap r =>
      intro y hy
      rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
        map_smul, LinearMap.map_smul, hy]
    | add u v _ _ ihu ihv =>
      intro y hy
      rw [add_mul, map_add, LinearMap.map_add, ihu y hy, ihv y hy]
    | mul u v _ _ ihu ihv =>
      intro y hy
      rw [mul_assoc, ihu (v * y) (ihv y hy)]
  have h1 : ofH3ALin R q (toH3AAlgHom R q 1) = 1 := by
    rw [map_one]
    dsimp [ofH3ALin, H3A.one_v, unitNF]
    simp
  simpa only [mul_one] using hind x hx 1 h1

/-- **`n = 3` `R`-Algebra Equivalence (`strandHeckeThreeEquiv`):**
`StrandHecke R q 3 ≃ₐ[R] H3A R (q - q⁻¹)` over arbitrary `[CommRing R]`. -/
noncomputable def strandHeckeThreeEquiv : StrandHecke R q 3 ≃ₐ[R] H3A R (heckeParam R q) :=
  AlgEquiv.ofBijective (toH3AAlgHom R q)
    ⟨fun x y hxy => by rw [← ofH3A_toH3A R q x, ← ofH3A_toH3A R q y, hxy],
     fun w => ⟨ofH3ALin R q w, toH3A_ofH3A R q w⟩⟩

/-- Categorical right-whiskering `(· ▷ ⟨1⟩)` on `2`-strand Hecke elements intertwines `H2A.iotaAlg`
onto `H3A` on the nose over `[CommRing R]`. -/
theorem strandHeckeThreeEquiv_shiftRight_eq_iotaAlg (x : StrandHecke R q 2) :
    strandHeckeThreeEquiv R q (shiftRightAlg R q 2 1 x) =
      H2A.iotaAlg (strandHeckeTwoEquiv R q x) := by
  have key : (toH3AAlgHom R q).comp (shiftRightAlg R q 2 1) =
      H2A.iotaAlg.comp (toH2AAlgHom R q) := by
    apply strandHom_ext R q; intro i
    rw [AlgHom.comp_apply, AlgHom.comp_apply, shiftRightAlg_gen]
    fin_cases i
    change toH3AAlgHom R q (gen R q 3 ⟨0, by decide⟩) =
      H2A.iotaAlg (toH2AAlgHom R q (gen R q 2 ⟨0, by decide⟩))
    apply H3A.ext; funext k; fin_cases k <;>
      simp [toH3AAlgHom, toH2AAlgHom, H2A.iotaAlg, H2A.iotaFun, iota23]
  exact AlgHom.congr_fun key x

/-- Categorical Ocneanu Markov trace on `End_{HeckeCat R q}(⟨2⟩)` at parameter `z : R`. -/
noncomputable def catMarkovTrace₂ (z : R) (f : (⟨2⟩ : HeckeCat R q) ⟶ ⟨2⟩) : R :=
  H2A.trace₂ z (strandHeckeTwoEquiv R q (HeckeHom.toEnd f))

/-- Categorical Ocneanu Markov trace on `End_{HeckeCat R q}(⟨3⟩)` at parameter `z : R`. -/
noncomputable def catMarkovTrace₃ (z : R) (g : (⟨3⟩ : HeckeCat R q) ⟶ ⟨3⟩) : R :=
  H3A.trace z (strandHeckeThreeEquiv R q (HeckeHom.toEnd g))

/-- Cyclicity of the categorical Markov trace on `End(⟨2⟩)`. -/
theorem catMarkovTrace₂_cyclic (z : R) (f g : (⟨2⟩ : HeckeCat R q) ⟶ ⟨2⟩) :
    catMarkovTrace₂ R q z (f ≫ g) = catMarkovTrace₂ R q z (g ≫ f) := by
  simp only [catMarkovTrace₂, toEnd_comp, map_mul]
  exact (H2A.markovTrace_H2A z).cyclic _ _

/-- Cyclicity of the categorical Markov trace on `End(⟨3⟩)`. -/
theorem catMarkovTrace₃_cyclic (z : R) (f g : (⟨3⟩ : HeckeCat R q) ⟶ ⟨3⟩) :
    catMarkovTrace₃ R q z (f ≫ g) = catMarkovTrace₃ R q z (g ≫ f) := by
  simp only [catMarkovTrace₃, toEnd_comp, map_mul]
  exact (H3A.markovTrace_H3A z).cyclic _ _

/-- **Categorical Monoidal Stabilization (`catMarkovTrace_whiskerRight_stabilizes`):**
Whiskering any `2`-strand endomorphism `f : ⟨2⟩ ⟶ ⟨2⟩` on the right by `⟨1⟩` preserves its
Ocneanu Markov trace: `tr₃(f ▷ ⟨1⟩) = tr₂(f)`. -/
theorem catMarkovTrace_whiskerRight_stabilizes (z : R) (f : (⟨2⟩ : HeckeCat R q) ⟶ ⟨2⟩) :
    catMarkovTrace₃ R q z (f ▷ ⟨1⟩) = catMarkovTrace₂ R q z f := by
  unfold catMarkovTrace₃ catMarkovTrace₂
  change H3A.trace z (strandHeckeThreeEquiv R q (shiftRightAlg R q 2 1 (HeckeHom.toEnd f))) = _
  rw [strandHeckeThreeEquiv_shiftRight_eq_iotaAlg, H2A.trace3_iotaAlg_stabilizes]

/-- **Categorical Braiding Markov Reduction (`catMarkovTrace_braiding_markov`):**
Composing `f ▷ ⟨1⟩` with the shifted braiding `⟨1⟩ ◁ β_{⟨1⟩, ⟨1⟩}` scales the Ocneanu Markov trace
by `z`: `tr₃((f ▷ ⟨1⟩) ≫ (⟨1⟩ ◁ β_{⟨1⟩, ⟨1⟩})) = z * tr₂(f)`. -/
theorem catMarkovTrace_braiding_markov (z : R) (f : (⟨2⟩ : HeckeCat R q) ⟶ ⟨2⟩) :
    catMarkovTrace₃ R q z ((f ▷ ⟨1⟩) ≫ (⟨1⟩ ◁ (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom)) =
      z * catMarkovTrace₂ R q z f := by
  unfold catMarkovTrace₃ catMarkovTrace₂
  rw [toEnd_comp, map_mul]
  change H3A.trace z
      (strandHeckeThreeEquiv R q (shiftRightAlg R q 2 1 (HeckeHom.toEnd f)) *
        strandHeckeThreeEquiv R q
          (shiftLeftAlg R q 1 2 (HeckeHom.toEnd (β_ (⟨1⟩ : HeckeCat R q) ⟨1⟩).hom))) =
    z * H2A.trace₂ z (strandHeckeTwoEquiv R q (HeckeHom.toEnd f))
  rw [strandHeckeThreeEquiv_shiftRight_eq_iotaAlg, braiding_one_one_toEnd, shiftLeftAlg_gen]
  have hs1 : strandHeckeThreeEquiv R q (gen R q (1 + 2) ⟨1 + (⟨0, by decide⟩ : Fin 1).val, by omega⟩) =
      ⟨![0, 0, 1, 0, 0, 0]⟩ := by
    change toH3AAlgHom R q (gen R q 3 ⟨1, by decide⟩) = _
    simp [toH3AAlgHom]
  rw [hs1]
  set u := strandHeckeTwoEquiv R q (HeckeHom.toEnd f)
  change trM z (heckeParam R q) (mulNF (heckeParam R q) (iota23 u.a u.b) ![0, 0, 1, 0, 0, 0]) =
    z * (u.a + z * u.b)
  simp [trM, mulNF, mulσ₀, mulσ₁, iota23, TRM, Fin.sum_univ_six]
  ring

/-- Spin-`1/2` Cartan quantum-trace weight `w(0) = q`, `w(1) = q⁻¹` on `Fin 2`. -/
def spinWeight (s : Fin 2) : R :=
  if s = 0 then (q : R) else ((q⁻¹ : Rˣ) : R)

/-- Basis indicator vector `δ_v ∈ TensorSpace R 2 n`. -/
def deltaVec {n : ℕ} (v : Fin n → Fin 2) : TensorSpace R 2 n :=
  fun w => if w = v then 1 else 0

/-- **Reshetikhin–Turaev Quantum Trace (`jimboQuantumTrace`):**
Division-free `R`-linear quantum trace `Tr_R(K^{⊗ n} ∘ F)` on `End_R((R²)^{⊗ n})` over `[CommRing R]`. -/
def jimboQuantumTrace (n : ℕ) : Module.End R (TensorSpace R 2 n) →ₗ[R] R where
  toFun F := ∑ v : Fin n → Fin 2, (∏ k : Fin n, spinWeight R q (v k)) * F (deltaVec R v) v
  map_add' F G := by
    simp only [LinearMap.add_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c F := by
    simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    ring

/-- Normalization of `jimboQuantumTrace` on the identity of `(R²)^{⊗ n}`:
`jimboQuantumTrace n 1 = (q + q⁻¹)^n`. -/
theorem jimboQuantumTrace_one (n : ℕ) :
    jimboQuantumTrace R q n 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ n := by
  dsimp [jimboQuantumTrace, deltaVec]
  simp only [↓reduceIte, mul_one]
  induction n with
  | zero => simp
  | succ m ih =>
    let e : (Fin 2 × (Fin m → Fin 2)) ≃ (Fin (m + 1) → Fin 2) :=
      { toFun := fun p => Fin.cons p.1 p.2
        invFun := fun v => (v 0, Fin.tail v)
        left_inv := fun ⟨_, _⟩ => Prod.ext (by simp) (by simp)
        right_inv := fun v => Fin.cons_self_tail v }
    rw [← e.sum_comp]
    have hprod : ∀ p : Fin 2 × (Fin m → Fin 2),
        (∏ k : Fin (m + 1), spinWeight R q (e p k)) =
          spinWeight R q p.1 * ∏ k : Fin m, spinWeight R q (p.2 k) := by
      intro p; exact Fin.prod_univ_succ _
    simp_rw [hprod]
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum, ih, ← Finset.sum_mul, Fin.sum_univ_two]
    dsimp [spinWeight]
    simp [pow_succ, mul_comm]

/-- **`n = 2` Functorial Quantum-Trace Compatibility (`jimboQuantumTrace_tau_two`):**
On `⟨2⟩`, the Reshetikhin–Turaev quantum trace of `tauJimboFunctor R q 2` agrees identically over
`[CommRing R]` with `(q + q⁻¹)² * catMarkovTrace₂ R q z f` whenever `(q + q⁻¹) * z = q²`. -/
theorem jimboQuantumTrace_tau_two (z : R)
    (hz : ((q : R) + ((q⁻¹ : Rˣ) : R)) * z = (q : R) ^ 2)
    (f : (⟨2⟩ : HeckeCat R q) ⟶ ⟨2⟩) :
    jimboQuantumTrace R q 2 (JimboHom.toEnd ((tauJimboFunctor R q 2).map f)) =
      ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 * catMarkovTrace₂ R q z f := by
  set x := HeckeHom.toEnd f
  set u := strandHeckeTwoEquiv R q x
  have hx : x = ofH2AAlgHom R q u := ((strandHeckeTwoEquiv R q).symm_apply_apply x).symm
  change jimboQuantumTrace R q 2 (jimboRepAlgHom R q 2 2 x) =
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 * H2A.trace₂ z u
  rw [hx]
  dsimp [ofH2AAlgHom, H2A.trace₂]
  rw [map_add, map_smul, map_smul, map_one, jimboRepAlgHom_gen,
    LinearMap.map_add, LinearMap.map_smul, LinearMap.map_smul, jimboQuantumTrace_one]
  have ht0 : jimboQuantumTrace R q 2 (jimboAdj R q 2 2 0) =
      (q : R) ^ 2 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
    let e2 : (Fin 2 × Fin 2) ≃ (Fin 2 → Fin 2) :=
      { toFun := fun p => ![p.1, p.2]
        invFun := fun v => (v 0, v 1)
        left_inv := fun _ => rfl
        right_inv := fun v => by funext i; fin_cases i <;> rfl }
    have eval_tr2 : ∀ F : Module.End R (TensorSpace R 2 2),
        jimboQuantumTrace R q 2 F =
          ∑ a : Fin 2, ∑ b : Fin 2,
            (spinWeight R q a * spinWeight R q b) * F (deltaVec R ![a, b]) ![a, b] := by
      intro F
      dsimp [jimboQuantumTrace]
      rw [← e2.sum_comp, Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
      simp [Fin.prod_univ_two, e2]
    have vec_eq2 : ∀ a₁ b₁ a₂ b₂ : Fin 2,
        (![a₁, b₁] = ![a₂, b₂]) ↔ (a₁ = a₂ ∧ b₁ = b₂) := by
      intro a₁ b₁ a₂ b₂
      constructor
      · intro h; exact ⟨congrFun h 0, congrFun h 1⟩
      · rintro ⟨rfl, rfl⟩; rfl
    have sw2 : ∀ a b : Fin 2,
        swapCoord (⟨0, by decide⟩ : Fin 2) ⟨1, by decide⟩ ![a, b] = ![b, a] := by
      intro a b; funext k; fin_cases k <;> rfl
    have hR0_2 : ∀ (φ : TensorSpace R 2 2) (a b : Fin 2),
        jimboAdj R q 2 2 0 φ ![a, b] = jStep R q a.val b.val (φ ![a, b]) (φ ![b, a]) := by
      intro φ a b
      change jStep R q (![a, b] 0).val (![a, b] 1).val
        (φ ![a, b]) (φ (swapCoord ⟨0, by decide⟩ ⟨1, by decide⟩ ![a, b])) = _
      rw [sw2]; rfl
    rw [eval_tr2]
    simp only [Fin.sum_univ_two, hR0_2, deltaVec, vec_eq2, spinWeight,
      jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self, ↓reduceIte]
    ring
  rw [ht0]
  simp only [smul_eq_mul]
  linear_combination -u.b * ((q : R) + ((q⁻¹ : Rˣ) : R)) * hz

/-- **`n = 3` Functorial Quantum-Trace Compatibility (`jimboQuantumTrace_tau_three`):**
On `⟨3⟩` (genuine non-abelian 3-strand algebra), the Reshetikhin–Turaev quantum trace of
`tauJimboFunctor R q 2` agrees identically over `[CommRing R]` with
`(q + q⁻¹)³ * catMarkovTrace₃ R q z g` whenever `(q + q⁻¹) * z = q²`. -/
theorem jimboQuantumTrace_tau_three (z : R)
    (hz : ((q : R) + ((q⁻¹ : Rˣ) : R)) * z = (q : R) ^ 2)
    (g : (⟨3⟩ : HeckeCat R q) ⟶ ⟨3⟩) :
    jimboQuantumTrace R q 3 (JimboHom.toEnd ((tauJimboFunctor R q 2).map g)) =
      ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * catMarkovTrace₃ R q z g := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q_mul_qinv R q
  set x := HeckeHom.toEnd g
  set w := strandHeckeThreeEquiv R q x
  have hx : x = ofH3ALin R q w := (ofH3A_toH3A R q x).symm
  change jimboQuantumTrace R q 3 (jimboRepAlgHom R q 2 3 x) =
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * H3A.trace z w
  rw [hx]
  let R0 := jimboAdj R q 2 3 ⟨0, by decide⟩
  let R1 := jimboAdj R q 2 3 ⟨1, by decide⟩
  have hrep : jimboRepAlgHom R q 2 3 (ofH3ALin R q w) =
      w.v 0 • 1 + w.v 1 • R0 + w.v 2 • R1 +
        w.v 3 • (R1 * R0) + w.v 4 • (R0 * R1) + w.v 5 • (R0 * R1 * R0) := by
    dsimp [ofH3ALin, R0, R1]
    simp only [map_add, map_smul, map_one, map_mul, jimboRepAlgHom_gen]
  rw [hrep]
  simp only [LinearMap.map_add, LinearMap.map_smul, smul_eq_mul, jimboQuantumTrace_one]
  -- Evaluate `jimboQuantumTrace R q 3` across the 8 basis vectors `(a, b, c) : Fin 2 × Fin 2 × Fin 2`:
  let e3 : (Fin 2 × Fin 2 × Fin 2) ≃ (Fin 3 → Fin 2) :=
    { toFun := fun p => ![p.1, p.2.1, p.2.2]
      invFun := fun v => (v 0, v 1, v 2)
      left_inv := fun _ => rfl
      right_inv := fun v => by funext i; fin_cases i <;> rfl }
  have eval_tr : ∀ F : Module.End R (TensorSpace R 2 3),
      jimboQuantumTrace R q 3 F =
        ∑ a : Fin 2, ∑ b : Fin 2, ∑ c : Fin 2,
          (spinWeight R q a * spinWeight R q b * spinWeight R q c) *
            F (deltaVec R ![a, b, c]) ![a, b, c] := by
    intro F
    dsimp [jimboQuantumTrace]
    rw [← e3.sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ => ?_
    simp [Fin.prod_univ_three, e3, mul_assoc]
  have vec_eq_iff : ∀ a₁ b₁ c₁ a₂ b₂ c₂ : Fin 2,
      (![a₁, b₁, c₁] = ![a₂, b₂, c₂]) ↔ (a₁ = a₂ ∧ b₁ = b₂ ∧ c₁ = c₂) := by
    intro a₁ b₁ c₁ a₂ b₂ c₂
    constructor
    · intro h
      exact ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩
    · rintro ⟨rfl, rfl, rfl⟩; rfl
  have sw0 : ∀ a b c : Fin 2,
      swapCoord (⟨0, by decide⟩ : Fin 3) ⟨1, by decide⟩ ![a, b, c] = ![b, a, c] := by
    intro a b c; funext k; fin_cases k <;> rfl
  have sw1 : ∀ a b c : Fin 2,
      swapCoord (⟨1, by decide⟩ : Fin 3) ⟨2, by decide⟩ ![a, b, c] = ![a, c, b] := by
    intro a b c; funext k; fin_cases k <;> rfl
  have hR0_apply : ∀ (φ : TensorSpace R 2 3) (a b c : Fin 2),
      R0 φ ![a, b, c] = jStep R q a.val b.val (φ ![a, b, c]) (φ ![b, a, c]) := by
    intro φ a b c
    change jStep R q (![a, b, c] 0).val (![a, b, c] 1).val
      (φ ![a, b, c]) (φ (swapCoord ⟨0, by decide⟩ ⟨1, by decide⟩ ![a, b, c])) = _
    rw [sw0]; rfl
  have hR1_apply : ∀ (φ : TensorSpace R 2 3) (a b c : Fin 2),
      R1 φ ![a, b, c] = jStep R q b.val c.val (φ ![a, b, c]) (φ ![a, c, b]) := by
    intro φ a b c
    change jStep R q (![a, b, c] 1).val (![a, b, c] 2).val
      (φ ![a, b, c]) (φ (swapCoord ⟨1, by decide⟩ ⟨2, by decide⟩ ![a, b, c])) = _
    rw [sw1]; rfl
  have mul_app : ∀ (F G : Module.End R (TensorSpace R 2 3)) (φ : TensorSpace R 2 3)
      (v : Fin 3 → Fin 2), (F * G) φ v = F (G φ) v := fun _ _ _ _ => rfl
  have t_R0 : jimboQuantumTrace R q 3 R0 =
      (q : R) ^ 2 * ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 := by
    rw [eval_tr]
    simp only [Fin.sum_univ_two, hR0_apply, deltaVec, vec_eq_iff, spinWeight,
      jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self, and_true, ↓reduceIte]
    ring
  have t_R1 : jimboQuantumTrace R q 3 R1 =
      (q : R) ^ 2 * ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 := by
    rw [eval_tr]
    simp only [Fin.sum_univ_two, hR1_apply, deltaVec, vec_eq_iff, spinWeight,
      jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self, true_and, ↓reduceIte]
    ring
  have t_R10 : jimboQuantumTrace R q 3 (R1 * R0) =
      (q : R) ^ 4 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
    rw [eval_tr]
    simp only [Fin.sum_univ_two, mul_app, hR1_apply, hR0_apply, deltaVec,
      vec_eq_iff, spinWeight, jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self,
      and_true, true_and, ↓reduceIte]
    ring
  have t_R01 : jimboQuantumTrace R q 3 (R0 * R1) =
      (q : R) ^ 4 * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
    rw [eval_tr]
    simp only [Fin.sum_univ_two, mul_app, hR0_apply, hR1_apply, deltaVec,
      vec_eq_iff, spinWeight, jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self,
      and_true, true_and, ↓reduceIte]
    ring
  have t_R010 : jimboQuantumTrace R q 3 (R0 * R1 * R0) =
      (q : R) ^ 6 + (q : R) ^ 4 + (q : R) ^ 2 + 1 := by
    rw [eval_tr]
    simp only [Fin.sum_univ_two, mul_app, hR0_apply, hR1_apply, deltaVec,
      vec_eq_iff, spinWeight, jStep, heckeParam, Fin.val_zero, Fin.val_one,
      Nat.lt_succ_self, Nat.not_lt_zero, one_ne_zero, zero_ne_one, and_self,
      and_true, true_and, ↓reduceIte]
    set d := (q : R)
    set di := ((q⁻¹ : Rˣ) : R)
    linear_combination
      (d ^ 4 - d ^ 3 * di + d ^ 2 * di ^ 2 + d ^ 2 + d * di + 1) * hqi
  rw [t_R0, t_R1, t_R10, t_R01, t_R010]
  simp only [H3A.trace, trM, TRM, Fin.sum_univ_six, heckeParam]
  dsimp
  set d := (q : R)
  set di := ((q⁻¹ : Rˣ) : R)
  have hz2 : (d + di) ^ 2 * z ^ 2 = d ^ 4 := by
    calc (d + di) ^ 2 * z ^ 2 = ((d + di) * z) ^ 2 := by ring
      _ = d ^ 4 := by rw [hz]; ring
  linear_combination
    -(w.v 1 + w.v 2) * (d + di) ^ 2 * hz -
    (w.v 3 + w.v 4) * (d + di) * hz2 -
    w.v 5 * ((d - di) * (d + di) * hz2 + (d + di) ^ 2 * hz) +
    w.v 5 * (d ^ 3 * di - d ^ 2 - d * di - 1) * hqi

end MarkovBridges

end HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

end
