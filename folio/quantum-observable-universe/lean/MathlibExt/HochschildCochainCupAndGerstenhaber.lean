import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Multilinear.Basic
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hochschild Cochain Complex, Cup Product, Gerstenhaber Graded Lie Algebra, Morita `HH^0`, and Cohomological HKR

This Tier-A `MathlibExt` module develops the division-free cohomological algebra of Hochschild
cochains, cup products, Gerstenhaber brackets, infinitesimal deformations, Morita `HH^0` matrix
invariance, and low-degree / polynomial cohomological HKR over an arbitrary commutative base ring
`R` (`[CommRing R]`, valid in every characteristic including `char 2`, with zero `[Field]` or
`Real.*` hypotheses):

1. **§1 — Cosimplicial Hochschild Cochain Complex `(C^n(R, A), δ^n)` (`∀ n : ℕ`, `[Ring A]`):**
   - `HochschildCochain R A n := MultilinearMap R (fun _ : Fin n => A) A` (`C^n(R, A; A)`).
   - Cosimplicial coface maps `hochschildCoface R A n i : C^n(R, A) →ₗ[R] C^{n+1}(R, A)` for
     `i : Fin (n + 2)` (combining left action `x_0 · f(x_1, …, x_n)`, interior adjacent products
     `f(…, x_{i-1} x_i, …)`, and right action `f(x_0, …, x_{n-1}) · x_n`).
   - **Cosimplicial Coface Identity (`hochschildCoface_comp_coface`):** for all `n : ℕ` and
     `i ≤ j` in `Fin (n + 2)`, `δ^{n+1}_{j+1} ∘ₗ δ^n_i = δ^{n+1}_i ∘ₗ δ^n_j`.
   - **Cochain Complex Theorem (`hochschildCoboundary_comp_coboundary`):** the alternating sum
     `δ^n = ∑_{i=0}^{n+1} (-1)^i δ^n_i` satisfies `δ^{n+1} ∘ₗ δ^n = 0` for **every** `n : ℕ`,
     giving genuine `R`-module Hochschild cohomology `HHCohom R A n` (`Z^n / B^n`) in all degrees.

2. **§2 — Associative DG-Algebra Cup Product `⌣` on `C^•(R, A)` and `HH^•(R, A)` (`∀ p q : ℕ`):**
   - `cochainCup R A p q : C^p(R, A) →ₗ[R] C^q(R, A) →ₗ[R] C^{p+q}(R, A)`, associativity
     `cochainCup_assoc`, and unit `cochainCupUnit`.
   - **Graded Leibniz / DG-Algebra Law (`hochschildCoboundary_cup`):** for all `p, q : ℕ`,
     `δ^{p+q}(f ⌣ g) = (δ^p f) ⌣ g + (-1)^p • (f ⌣ δ^q g)`.
   - Cohomology descent `hhCup R A p q : HH^p(R, A) →ₗ[R] HH^q(R, A) →ₗ[R] HH^{p+q}(R, A)`.

3. **§3 — Gerstenhaber Pre-Lie & Graded Lie Algebra on `C^{•+1}(R, A)` and `HH^{•+1}(R, A)`:**
   - Slot brace insertion `braceInsert R A m n i f g`, Gerstenhaber circle product
     `gerstenhaberCircle R A m n : C^{m+1}(R, A) →ₗ[R] C^{n+1}(R, A) →ₗ[R] C^{m+n+1}(R, A)`,
     and **All-Degree Graded Right Pre-Lie Theorem (`gerstenhaberCircle_preLie`)**:
     `assoc(f, g, h) = (-1)^{n p} assoc(f, h, g)` for all `m, n, p : ℕ`.
   - **Gerstenhaber Graded Lie Algebra on Cochains (`gerstenhaberBracket_swap`,
     `gerstenhaberBracket_jacobi`):** graded skew-symmetry and graded Jacobi identity in all
     degrees `m, n, p : ℕ` without `1/2` division.
   - **Maurer–Cartan & Differential Derivation Laws (`mulCochain_circle_self_eq_zero`,
     `hochschildCoboundary_eq_neg_bracket_mul`, `hochschildCoboundary_gerstenhaberBracket`,
     `cartan_homotopy_cochain`):** `μ ∘ μ = 0`, `δ^{m+1}(f) = -[f, μ]_G`,
     `δ([f, g]_G) = [f, δ g]_G + (-1)^n [δ f, g]_G`, and Cartan's magic homotopy formula
     `δ^n(ι_a g) + ι_a(δ^{n+1} g) = -[δ^0 f_a, g]_G`, yielding the **Cohomology Graded Lie
     Bracket `hhGerstenhaberBracket`** (`hhGerstenhaberBracket_swap`, `hhGerstenhaberBracket_jacobi`).

4. **§4 — `HH^0 ≃ Z(A)` & Morita Invariance, `HH^1 ≃ OuterDer` & Degree-1 HKR, and `HH^2` Deformations:**
   - `hh0CohomEquivCenter : HHCohom R A 0 ≃ₗ[R] Subalgebra.center R A` and **Degree-0 Morita
     Matrix Invariance** `morita_HH0Cohom_matrix_equiv : HHCohom R (Matrix (Fin k) (Fin k) A) 0 ≃ₗ[R] HHCohom R A 0`
     for all `k ≥ 1` (`[NeZero k]`).
   - `hh1CohomEquivOuterDer : HHCohom R A 1 ≃ₗ[R] OuterBimoduleDer R A`, plus characteristic-free
     commutative degree-1 HKR `hkr_cohom_deg1_derivation_equiv : HHCohom R A 1 ≃ₗ[R] Derivation R A A`
     and `hkr_cohom_deg1_kaehlerDual_equiv : HHCohom R A 1 ≃ₗ[R] (Ω[A⁄R] →ₗ[A] A)`.
   - Square-zero infinitesimal deformation classification on `A × A` (`A[ε]/(ε²)`):
     `starMul_assoc_iff_cocycle2` and `starMul_gaugeEquiv_iff_coboundary2`.

5. **§5 — Polynomial Cohomological HKR & Witt / Schouten Vector-Field Bracket on `R[X]`:**
   - `hh0Cohom_polynomial_equiv : HHCohom R R[X] 0 ≃ₗ[R] R[X]` and
     `hh1Cohom_polynomial_equiv : HHCohom R R[X] 1 ≃ₗ[R] R[X]`, dual Koszul vanishing for `n ≥ 2`
     (`koszulHHCohom_higher_subsingleton`), and **`polynomial_gerstenhaber_witt_bracket`** proving
     `[p ∂_X, q ∂_X]_G = (p q' - q p') ∂_X` over every `[CommRing R]`.

-- Ref: [loday-1998] Loday, *Cyclic Homology*, 2nd ed., Grundlehren 301, Springer (1998), §1.5
-- Ref: [weibel1994] Weibel, *An Introduction to Homological Algebra*, Cambridge (1994), §§9.1–9.3
-- Ref: [hkr-1962] Hochschild–Kostant–Rosenberg, Trans. Amer. Math. Soc. 102 (1962), 383–408
-- Ref: [kontsevich-2003] Kontsevich, *Deformation quantization of Poisson manifolds*, Lett. Math. Phys. 66 (2003), 157–216
-/

set_option autoImplicit false

namespace MathlibExt.HochschildCochainCupAndGerstenhaber

open scoped BigOperators

/-! ## §1. Cosimplicial Hochschild Cochain Complex `(C^n(R, A), δ^n)` for `[Ring A]` -/

section CosimplicialCochain

/-- Degree-`n` Hochschild cochain module `C^n(R, A) := MultilinearMap R (fun _ : Fin n => A) A`
with coefficients in the diagonal `A`-bimodule `A` over `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — degree-`n` Hochschild cochain module. -/
abbrev HochschildCochain (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) : Type _ :=
  MultilinearMap R (fun _ : Fin n => A) A

/-- Evaluation of a degree-`n` Hochschild cochain `φ` on an infinite `ℕ`-indexed stream `y : ℕ → A`.
Eliminates dependent `Fin`-cast proof terms in associativity, Leibniz, and Gerstenhaber identities.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `ℕ`-stream evaluation of cochains. -/
def evalNat {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (φ : HochschildCochain R A n) (y : ℕ → A) : A :=
  φ (fun k : Fin n => y k.val)

/-- Two degree-`n` Hochschild cochains are equal if and only if they agree under `evalNat` on all
streams `y : ℕ → A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — stream extensionality for cochains. -/
theorem cochain_ext_evalNat {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    {φ ψ : HochschildCochain R A n} (h : ∀ y : ℕ → A, evalNat φ y = evalNat ψ y) :
    φ = ψ := by
  ext x
  let y : ℕ → A := fun r => if hr : r < n then x ⟨r, hr⟩ else 0
  have hy : (fun r : Fin n => y r.val) = x := by
    funext r
    exact dif_pos r.isLt
  simpa only [evalNat, hy] using h y

@[simp] theorem evalNat_zero {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (y : ℕ → A) : evalNat (0 : HochschildCochain R A n) y = 0 :=
  rfl

@[simp] theorem evalNat_add {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (φ ψ : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (φ + ψ) y = evalNat φ y + evalNat ψ y :=
  rfl

@[simp] theorem evalNat_sub {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (φ ψ : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (φ - ψ) y = evalNat φ y - evalNat ψ y :=
  rfl

@[simp] theorem evalNat_neg {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (φ : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (-φ) y = -evalNat φ y :=
  rfl

@[simp] theorem evalNat_smul {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (r : R) (φ : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (r • φ) y = r • evalNat φ y :=
  rfl

theorem evalNat_sum {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (s : Finset ι) (F : ι → HochschildCochain R A n) (y : ℕ → A) :
    evalNat (∑ i ∈ s, F i) y = ∑ i ∈ s, evalNat (F i) y := by
  unfold evalNat
  rw [MultilinearMap.sum_apply]

private def reindexTuple {A : Type*} {a b : ℕ} (h : a = b) (x : Fin b → A) : Fin a → A :=
  fun k => x ⟨k.val, by omega⟩

private theorem reindexTuple_update {A : Type*} {a b : ℕ} [DecidableEq (Fin b)] [DecidableEq (Fin a)]
    (h : a = b) (x : Fin b → A) (m : Fin b) (v : A) :
    reindexTuple h (Function.update x m v) =
      Function.update (reindexTuple h x) ⟨m.val, by omega⟩ v := by
  funext k
  have hk : k.val < a := k.isLt
  have hm : m.val < b := m.isLt
  simp only [reindexTuple, Function.update_apply, Fin.ext_iff]

/-- Computation-transparent `R`-linear degree cast `C^a(R, A) →ₗ[R] C^b(R, A)` for `h : a = b`,
defined without `Eq.rec` so `evalNat (castCochain R A h φ) y = evalNat φ y` holds by `rfl`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `Eq.rec`-free degree cast on cochains. -/
def castCochain (R A : Type*) [CommRing R] [Ring A] [Algebra R A] {a b : ℕ} (h : a = b) :
    HochschildCochain R A a →ₗ[R] HochschildCochain R A b where
  toFun φ :=
    { toFun := fun x => φ (reindexTuple h x)
      map_update_add' := fun x m u v => by
        rw [reindexTuple_update h x m (u + v), reindexTuple_update h x m u,
          reindexTuple_update h x m v, φ.map_update_add]
      map_update_smul' := fun x m r u => by
        rw [reindexTuple_update h x m (r • u), reindexTuple_update h x m u, φ.map_update_smul] }
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

@[simp] theorem evalNat_castCochain {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : ℕ} (h : a = b) (φ : HochschildCochain R A a) (y : ℕ → A) :
    evalNat (castCochain R A h φ) y = evalNat φ y :=
  rfl

/-! ### Left-Outer, Interior-Product, and Right-Outer Coface Maps -/

private def tailTuple {A : Type*} (n : ℕ) (x : Fin (n + 1) → A) : Fin n → A :=
  fun k => x k.succ

private def initTuple {A : Type*} (n : ℕ) (x : Fin (n + 1) → A) : Fin n → A :=
  fun k => x k.castSucc

private def innerProdTuple {A : Type*} [Mul A] (n : ℕ) (j : Fin n) (x : Fin (n + 1) → A) :
    Fin n → A :=
  fun k =>
    if k.val < j.val then x ⟨k.val, by omega⟩
    else if k.val = j.val then x ⟨j.val, by omega⟩ * x ⟨j.val + 1, by omega⟩
    else x ⟨k.val + 1, by omega⟩

private theorem tailTuple_update_zero {A : Type*} (n : ℕ) [DecidableEq (Fin (n + 1))]
    (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val = 0) (v : A) :
    tailTuple n (Function.update x m v) = tailTuple n x := by
  funext k
  simp only [tailTuple, Function.update_apply, Fin.ext_iff, Fin.val_succ]
  split_ifs <;> first | rfl | omega

private theorem tailTuple_update_pos {A : Type*} (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : 0 < m.val) (v : A) :
    tailTuple n (Function.update x m v) =
      Function.update (tailTuple n x) ⟨m.val - 1, by omega⟩ v := by
  funext k
  have hk : k.val < n := k.isLt
  have hm_lt : m.val < n + 1 := m.isLt
  simp only [tailTuple, Function.update_apply, Fin.ext_iff, Fin.val_succ]
  split_ifs <;> first | rfl | omega

private theorem initTuple_update_lt {A : Type*} (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val < n) (v : A) :
    initTuple n (Function.update x m v) =
      Function.update (initTuple n x) ⟨m.val, hm⟩ v := by
  funext k
  have hk : k.val < n := k.isLt
  simp only [initTuple, Function.update_apply, Fin.ext_iff, Fin.coe_castSucc]

private theorem initTuple_update_last {A : Type*} (n : ℕ) [DecidableEq (Fin (n + 1))]
    (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val = n) (v : A) :
    initTuple n (Function.update x m v) = initTuple n x := by
  funext k
  have hk : k.val < n := k.isLt
  simp only [initTuple, Function.update_apply, Fin.ext_iff, Fin.coe_castSucc]
  split_ifs <;> first | rfl | omega

private theorem innerProdTuple_update_lt {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (j : Fin n) (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val < j.val) (v : A) :
    innerProdTuple n j (Function.update x m v) =
      Function.update (innerProdTuple n j x) ⟨m.val, by omega⟩ v := by
  funext k
  have hk : k.val < n := k.isLt
  have hj : j.val < n := j.isLt
  simp only [innerProdTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem innerProdTuple_update_eq {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (j : Fin n) (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val = j.val) (v : A) :
    innerProdTuple n j (Function.update x m v) =
      Function.update (innerProdTuple n j x) j (v * x ⟨j.val + 1, by omega⟩) := by
  funext k
  have hk : k.val < n := k.isLt
  have hj : j.val < n := j.isLt
  simp only [innerProdTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem innerProdTuple_update_succ {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (j : Fin n) (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : m.val = j.val + 1) (v : A) :
    innerProdTuple n j (Function.update x m v) =
      Function.update (innerProdTuple n j x) j (x ⟨j.val, by omega⟩ * v) := by
  funext k
  have hk : k.val < n := k.isLt
  have hj : j.val < n := j.isLt
  simp only [innerProdTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem innerProdTuple_update_gt {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 1))] [DecidableEq (Fin n)]
    (j : Fin n) (x : Fin (n + 1) → A) (m : Fin (n + 1)) (hm : j.val + 1 < m.val) (v : A) :
    innerProdTuple n j (Function.update x m v) =
      Function.update (innerProdTuple n j x) ⟨m.val - 1, by omega⟩ v := by
  funext k
  have hk : k.val < n := k.isLt
  have hj : j.val < n := j.isLt
  have hm_lt : m.val < n + 1 := m.isLt
  simp only [innerProdTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

/-- Left-outer coface `δ^n_0(f)(x_0, …, x_n) = x_0 * f(x_1, …, x_n)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — left-action coface map `δ^n_0`. -/
def leftOuterCoface (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    HochschildCochain R A n →ₗ[R] HochschildCochain R A (n + 1) where
  toFun f :=
    { toFun := fun x => x ⟨0, by omega⟩ * f (tailTuple n x)
      map_update_add' := fun x m u v => by
        by_cases hm0 : m.val = 0
        · have hm_eq : m = ⟨0, by omega⟩ := Fin.ext hm0
          rw [tailTuple_update_zero n x m hm0 (u + v), tailTuple_update_zero n x m hm0 u,
            tailTuple_update_zero n x m hm0 v, hm_eq]
          simp [add_mul]
        · have hpos : 0 < m.val := by omega
          have hne : (⟨0, by omega⟩ : Fin (n + 1)) ≠ m := by
            intro heq; exact hm0 (Fin.ext_iff.mp heq).symm
          rw [Function.update_of_ne hne, Function.update_of_ne hne, Function.update_of_ne hne,
            tailTuple_update_pos n x m hpos (u + v), tailTuple_update_pos n x m hpos u,
            tailTuple_update_pos n x m hpos v, f.map_update_add, mul_add]
      map_update_smul' := fun x m r u => by
        by_cases hm0 : m.val = 0
        · have hm_eq : m = ⟨0, by omega⟩ := Fin.ext hm0
          rw [tailTuple_update_zero n x m hm0 (r • u), tailTuple_update_zero n x m hm0 u, hm_eq]
          simp
        · have hpos : 0 < m.val := by omega
          have hne : (⟨0, by omega⟩ : Fin (n + 1)) ≠ m := by
            intro heq; exact hm0 (Fin.ext_iff.mp heq).symm
          rw [Function.update_of_ne hne, Function.update_of_ne hne,
            tailTuple_update_pos n x m hpos (r • u), tailTuple_update_pos n x m hpos u,
            f.map_update_smul, mul_smul_comm] }
  map_add' f g := by ext x; simp [mul_add]
  map_smul' r f := by ext x; simp

/-- Interior product coface `δ^n_{j+1}(f)(x_0, …, x_n) = f(x_0, …, x_j * x_{j+1}, …, x_n)` for `j : Fin n`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — interior adjacent-product coface map. -/
def innerCoface (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) (j : Fin n) :
    HochschildCochain R A n →ₗ[R] HochschildCochain R A (n + 1) where
  toFun f :=
    { toFun := fun x => f (innerProdTuple n j x)
      map_update_add' := fun x m u v => by
        by_cases hlt : m.val < j.val
        · rw [innerProdTuple_update_lt n j x m hlt (u + v),
            innerProdTuple_update_lt n j x m hlt u,
            innerProdTuple_update_lt n j x m hlt v, f.map_update_add]
        · by_cases heq : m.val = j.val
          · rw [innerProdTuple_update_eq n j x m heq (u + v),
              innerProdTuple_update_eq n j x m heq u,
              innerProdTuple_update_eq n j x m heq v, add_mul, f.map_update_add]
          · by_cases hsucc : m.val = j.val + 1
            · rw [innerProdTuple_update_succ n j x m hsucc (u + v),
                innerProdTuple_update_succ n j x m hsucc u,
                innerProdTuple_update_succ n j x m hsucc v, mul_add, f.map_update_add]
            · have hgt : j.val + 1 < m.val := by omega
              rw [innerProdTuple_update_gt n j x m hgt (u + v),
                innerProdTuple_update_gt n j x m hgt u,
                innerProdTuple_update_gt n j x m hgt v, f.map_update_add]
      map_update_smul' := fun x m r u => by
        by_cases hlt : m.val < j.val
        · rw [innerProdTuple_update_lt n j x m hlt (r • u),
            innerProdTuple_update_lt n j x m hlt u, f.map_update_smul]
        · by_cases heq : m.val = j.val
          · rw [innerProdTuple_update_eq n j x m heq (r • u),
              innerProdTuple_update_eq n j x m heq u, smul_mul_assoc, f.map_update_smul]
          · by_cases hsucc : m.val = j.val + 1
            · rw [innerProdTuple_update_succ n j x m hsucc (r • u),
                innerProdTuple_update_succ n j x m hsucc u, mul_smul_comm, f.map_update_smul]
            · have hgt : j.val + 1 < m.val := by omega
              rw [innerProdTuple_update_gt n j x m hgt (r • u),
                innerProdTuple_update_gt n j x m hgt u, f.map_update_smul] }
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

/-- Right-outer coface `δ^n_{n+1}(f)(x_0, …, x_n) = f(x_0, …, x_{n-1}) * x_n`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — right-action coface map `δ^n_{n+1}`. -/
def rightOuterCoface (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    HochschildCochain R A n →ₗ[R] HochschildCochain R A (n + 1) where
  toFun f :=
    { toFun := fun x => f (initTuple n x) * x ⟨n, by omega⟩
      map_update_add' := fun x m u v => by
        have hm_lt : m.val < n + 1 := m.isLt
        by_cases hlt : m.val < n
        · have hne : (⟨n, by omega⟩ : Fin (n + 1)) ≠ m := by
            intro heq; have hval := Fin.ext_iff.mp heq; dsimp only at hval; omega
          rw [Function.update_of_ne hne, Function.update_of_ne hne, Function.update_of_ne hne,
            initTuple_update_lt n x m hlt (u + v), initTuple_update_lt n x m hlt u,
            initTuple_update_lt n x m hlt v, f.map_update_add, add_mul]
        · have hlast : m.val = n := by omega
          have hm_eq : m = ⟨n, by omega⟩ := Fin.ext hlast
          rw [initTuple_update_last n x m hlast (u + v), initTuple_update_last n x m hlast u,
            initTuple_update_last n x m hlast v, hm_eq]
          simp [mul_add]
      map_update_smul' := fun x m r u => by
        have hm_lt : m.val < n + 1 := m.isLt
        by_cases hlt : m.val < n
        · have hne : (⟨n, by omega⟩ : Fin (n + 1)) ≠ m := by
            intro heq; have hval := Fin.ext_iff.mp heq; dsimp only at hval; omega
          rw [Function.update_of_ne hne, Function.update_of_ne hne,
            initTuple_update_lt n x m hlt (r • u), initTuple_update_lt n x m hlt u,
            f.map_update_smul, smul_mul_assoc]
        · have hlast : m.val = n := by omega
          have hm_eq : m = ⟨n, by omega⟩ := Fin.ext hlast
          rw [initTuple_update_last n x m hlast (r • u), initTuple_update_last n x m hlast u, hm_eq]
          simp }
  map_add' f g := by ext x; simp [add_mul]
  map_smul' r f := by ext x; simp

/-- Unified `i`-th cosimplicial Hochschild coface map `δ^n_i : C^n(R, A) →ₗ[R] C^{n+1}(R, A)`
for `i : Fin (n + 2)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — cosimplicial Hochschild coface map. -/
def hochschildCoface (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) :
    HochschildCochain R A n →ₗ[R] HochschildCochain R A (n + 1) :=
  if _hi0 : i.val = 0 then leftOuterCoface R A n
  else if _hin : i.val ≤ n then innerCoface R A n ⟨i.val - 1, by omega⟩
  else rightOuterCoface R A n

/-- Stream-indexed adjacent product at slot `r : ℕ`: `(y_0, …, y_r * y_{r+1}, …)`. -/
private def prodStream {A : Type*} [Mul A] (r : ℕ) (y : ℕ → A) : ℕ → A :=
  fun k =>
    if k < r then y k
    else if k = r then y r * y (r + 1)
    else y (k + 1)

private theorem prodStream_of_lt {A : Type*} [Mul A] (r : ℕ) (y : ℕ → A) {k : ℕ} (hk : k < r) :
    prodStream r y k = y k := by
  dsimp only [prodStream]
  rw [if_pos hk]

private theorem prodStream_of_eq {A : Type*} [Mul A] (r : ℕ) (y : ℕ → A) {k : ℕ} (hk : k = r) :
    prodStream r y k = y r * y (r + 1) := by
  dsimp only [prodStream]
  rw [if_neg (by omega), if_pos hk]

private theorem prodStream_of_gt {A : Type*} [Mul A] (r : ℕ) (y : ℕ → A) {k : ℕ} (hk : r < k) :
    prodStream r y k = y (k + 1) := by
  dsimp only [prodStream]
  rw [if_neg (by omega), if_neg (by omega)]

private theorem evalNat_coface_zero {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) (hi0 : i.val = 0)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = y 0 * evalNat f (fun t => y (t + 1)) := by
  unfold hochschildCoface
  rw [dif_pos hi0]
  rfl

private theorem evalNat_coface_inner {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) (hi0 : 0 < i.val) (hin : i.val ≤ n)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = evalNat f (prodStream (i.val - 1) y) := by
  unfold hochschildCoface
  rw [dif_neg (by omega), dif_pos hin]
  unfold evalNat innerCoface
  dsimp only [LinearMap.coe_mk, AddHom.coe_mk, MultilinearMap.coe_mk]
  rfl

private theorem evalNat_coface_last {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) (hilast : i.val = n + 1)
    (f : HochschildCochain R A n) (y : ℕ → A) :
    evalNat (hochschildCoface R A n i f) y = evalNat f y * y n := by
  unfold hochschildCoface
  rw [dif_neg (by omega), dif_neg (by omega)]
  rfl

private theorem prodStream_comp_prodStream {A : Type*} [Semigroup A] (a b : ℕ) (hab : a ≤ b)
    (y : ℕ → A) (k : ℕ) :
    prodStream a (prodStream (b + 1) y) k = prodStream b (prodStream a y) k := by
  by_cases hka : k < a
  · rw [prodStream_of_lt a _ hka, prodStream_of_lt (b + 1) y (by omega),
      prodStream_of_lt b _ (by omega), prodStream_of_lt a y hka]
  · by_cases hka_eq : k = a
    · subst hka_eq
      by_cases hab_eq : k = b
      · subst hab_eq
        rw [prodStream_of_eq k _ rfl, prodStream_of_lt (k + 1) y (by omega),
          prodStream_of_eq (k + 1) y rfl, prodStream_of_eq k _ rfl,
          prodStream_of_eq k y rfl, prodStream_of_gt k y (by omega),
          ← mul_assoc]
      · rw [prodStream_of_eq k _ rfl, prodStream_of_lt (b + 1) y (by omega),
          prodStream_of_lt (b + 1) y (by omega), prodStream_of_lt b _ (by omega),
          prodStream_of_eq k y rfl]
    · have hak : a < k := by omega
      by_cases hkb : k < b
      · rw [prodStream_of_gt a _ hak, prodStream_of_lt (b + 1) y (by omega),
          prodStream_of_lt b _ hkb, prodStream_of_gt a y hak]
      · by_cases hkb_eq : k = b
        · subst hkb_eq
          rw [prodStream_of_gt a _ hak, prodStream_of_eq (k + 1) y rfl,
            prodStream_of_eq k _ rfl, prodStream_of_gt a y hak,
            prodStream_of_gt a y (by omega)]
        · rw [prodStream_of_gt a _ hak, prodStream_of_gt (b + 1) y (by omega),
            prodStream_of_gt b _ (by omega), prodStream_of_gt a y (by omega)]

/-- **Cosimplicial Coface Identity (`hochschildCoface_comp_coface`):**
For every `n : ℕ` and all `i, j : Fin (n + 2)` with `i.val ≤ j.val`,
`(hochschildCoface R A (n + 1) j.succ).comp (hochschildCoface R A n i) =
  (hochschildCoface R A (n + 1) i.castSucc).comp (hochschildCoface R A n j)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — cosimplicial identity `δ_{j+1} δ_i = δ_i δ_j`. -/
theorem hochschildCoface_comp_coface (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i j : Fin (n + 2)) (hij : i.val ≤ j.val) :
    (hochschildCoface R A (n + 1) j.succ).comp (hochschildCoface R A n i) =
      (hochschildCoface R A (n + 1) i.castSucc).comp (hochschildCoface R A n j) := by
  apply LinearMap.ext
  intro f
  apply cochain_ext_evalNat
  intro y
  simp only [LinearMap.comp_apply]
  have hi_lt : i.val < n + 2 := i.isLt
  have hj_lt : j.val < n + 2 := j.isLt
  by_cases hi0 : i.val = 0
  · have hics0 : i.castSucc.val = 0 := by dsimp only [Fin.coe_castSucc]; exact hi0
    rw [evalNat_coface_zero (n + 1) i.castSucc hics0]
    by_cases hj0 : j.val = 0
    · rw [evalNat_coface_inner (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega)
          (by dsimp only [Fin.val_succ]; omega),
        evalNat_coface_zero n i hi0, evalNat_coface_zero n j hj0]
      have h0 : prodStream (j.succ.val - 1) y 0 = y 0 * y 1 := by
        have hjs : j.succ.val - 1 = 0 := by dsimp only [Fin.val_succ]; omega
        rw [hjs, prodStream_of_eq 0 y rfl]
      have hshift : (fun t => prodStream (j.succ.val - 1) y (t + 1)) = (fun t => y (t + 1 + 1)) := by
        funext t
        have hjs : j.succ.val - 1 = 0 := by dsimp only [Fin.val_succ]; omega
        rw [hjs, prodStream_of_gt 0 y (by omega)]
      rw [h0, hshift, mul_assoc]
    · by_cases hjn : j.val ≤ n
      · rw [evalNat_coface_inner (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega)
            (by dsimp only [Fin.val_succ]; omega),
          evalNat_coface_zero n i hi0,
          evalNat_coface_inner n j (by omega) hjn]
        have h0 : prodStream (j.succ.val - 1) y 0 = y 0 := by
          rw [prodStream_of_lt _ y (by dsimp only [Fin.val_succ]; omega)]
        have hshift : (fun t => prodStream (j.succ.val - 1) y (t + 1)) =
            prodStream (j.val - 1) (fun t => y (t + 1)) := by
          funext t
          dsimp only [Fin.val_succ]
          by_cases hlt : t < j.val - 1
          · rw [prodStream_of_lt _ y (by omega), prodStream_of_lt _ _ hlt]
          · by_cases heq : t = j.val - 1
            · rw [prodStream_of_eq _ y (by omega), prodStream_of_eq _ _ heq]
              have h1 : j.val + 1 - 1 = j.val - 1 + 1 := by omega
              rw [h1]
            · rw [prodStream_of_gt _ y (by omega), prodStream_of_gt _ _ (by omega)]
        rw [h0, hshift]
      · have hjeq : j.val = n + 1 := by omega
        rw [evalNat_coface_last (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega),
          evalNat_coface_zero n i hi0, evalNat_coface_last n j hjeq, mul_assoc]
  · by_cases hin : i.val ≤ n
    · rw [evalNat_coface_inner (n + 1) i.castSucc (by dsimp only [Fin.coe_castSucc]; omega)
        (by dsimp only [Fin.coe_castSucc]; omega)]
      by_cases hjn : j.val ≤ n
      · rw [evalNat_coface_inner (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega)
            (by dsimp only [Fin.val_succ]; omega),
          evalNat_coface_inner n i (by omega) hin,
          evalNat_coface_inner n j (by omega) hjn]
        unfold evalNat
        congr 1
        funext k
        have h1 : j.succ.val - 1 = (j.val - 1) + 1 := by dsimp only [Fin.val_succ]; omega
        have h2 : i.castSucc.val - 1 = i.val - 1 := by dsimp only [Fin.coe_castSucc]
        rw [h1, h2]
        exact prodStream_comp_prodStream (i.val - 1) (j.val - 1) (by omega) y k.val
      · have hjeq : j.val = n + 1 := by omega
        rw [evalNat_coface_last (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega),
          evalNat_coface_inner n i (by omega) hin,
          evalNat_coface_last n j hjeq]
        have hn : prodStream (i.castSucc.val - 1) y n = y (n + 1) :=
          prodStream_of_gt _ y (by dsimp only [Fin.coe_castSucc]; omega)
        have hcs : i.castSucc.val - 1 = i.val - 1 := by dsimp only [Fin.coe_castSucc]
        rw [hn, hcs]
    · have hieq : i.val = n + 1 := by omega
      have hjeq : j.val = n + 1 := by omega
      rw [evalNat_coface_last (n + 1) j.succ (by dsimp only [Fin.val_succ]; omega),
        evalNat_coface_last n i hieq,
        evalNat_coface_inner (n + 1) i.castSucc (by dsimp only [Fin.coe_castSucc]; omega)
          (by dsimp only [Fin.coe_castSucc]; omega),
        evalNat_coface_last n j hjeq]
      have hcs : i.castSucc.val - 1 = n := by dsimp only [Fin.coe_castSucc]; omega
      rw [hcs, prodStream_of_eq n y rfl]
      have hpre : evalNat f (prodStream n y) = evalNat f y := by
        unfold evalNat
        congr 1
        funext k
        exact prodStream_of_lt n y k.isLt
      rw [hpre, mul_assoc]

/-- Alternating Hochschild coboundary `δ^n : C^n(R, A) →ₗ[R] C^{n+1}(R, A)`,
`δ^n = ∑_{i : Fin (n + 2)} (-1)^i • δ^n_i`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — Hochschild coboundary differential. -/
def hochschildCoboundary (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    HochschildCochain R A n →ₗ[R] HochschildCochain R A (n + 1) :=
  ∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • hochschildCoface R A n i

private theorem alternating_cosimplicial_sum_eq_zero {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] (n : ℕ) (F : Fin (n + 2) → Fin (n + 3) → M)
    (hF : ∀ i j : Fin (n + 2), i.val ≤ j.val → F i j.succ = F j i.castSucc) :
    (∑ i : Fin (n + 2), ∑ j : Fin (n + 3), ((-1 : R) ^ (i.val + j.val)) • F i j) = 0 := by
  have hsplit : ∀ i : Fin (n + 2),
      (∑ j : Fin (n + 3), ((-1 : R) ^ (i.val + j.val)) • F i j) =
        (∑ j : Fin (n + 3), if j.val ≤ i.val then ((-1 : R) ^ (i.val + j.val)) • F i j else 0) +
        (∑ j : Fin (n + 3), if i.val < j.val then ((-1 : R) ^ (i.val + j.val)) • F i j else 0) := by
    intro i
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases hij : j.val ≤ i.val
    · have hnot : ¬ i.val < j.val := by omega
      simp [hij, hnot]
    · have hlt : i.val < j.val := by omega
      simp [hij, hlt]
  simp_rw [hsplit, Finset.sum_add_distrib]
  have hlow : ∀ i : Fin (n + 2),
      (∑ j : Fin (n + 3), if j.val ≤ i.val then ((-1 : R) ^ (i.val + j.val)) • F i j else 0) =
      ∑ q : Fin (n + 2), if q.val ≤ i.val then ((-1 : R) ^ (i.val + q.val)) • F i q.castSucc else 0 := by
    intro i
    rw [Fin.sum_univ_castSucc]
    have hlast : ¬ (Fin.last (n + 2)).val ≤ i.val := by
      have := i.isLt
      simp only [Fin.val_last]
      omega
    simp only [hlast, ↓reduceIte, add_zero, Fin.coe_castSucc]
  have hhigh : ∀ i : Fin (n + 2),
      (∑ j : Fin (n + 3), if i.val < j.val then ((-1 : R) ^ (i.val + j.val)) • F i j else 0) =
      ∑ q : Fin (n + 2), if i.val ≤ q.val then ((-1 : R) ^ (i.val + (q.val + 1))) • F i q.succ else 0 := by
    intro i
    rw [Fin.sum_univ_succ]
    have hzero : ¬ i.val < (0 : Fin (n + 3)).val := by simp
    simp only [hzero, ↓reduceIte, zero_add, Fin.val_succ]
    refine Finset.sum_congr rfl fun q _ => ?_
    have hiff : (i.val < q.val + 1) ↔ (i.val ≤ q.val) := by omega
    simp only [hiff]
  simp_rw [hlow, hhigh]
  rw [Finset.sum_comm (f := fun i q : Fin (n + 2) =>
    if q.val ≤ i.val then ((-1 : R) ^ (i.val + q.val)) • F i q.castSucc else 0)]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun q _ => ?_
  by_cases hiq : i.val ≤ q.val
  · simp only [hiq, ↓reduceIte, hF i q hiq]
    have hpow : (-1 : R) ^ (i.val + (q.val + 1)) = -((-1 : R) ^ (q.val + i.val)) := by
      rw [show i.val + (q.val + 1) = (q.val + i.val) + 1 by omega, pow_succ, mul_neg, mul_one]
    rw [hpow, neg_smul, add_neg_cancel]
  · simp [hiq]

/-- **Hochschild Cochain Complex Theorem (`hochschildCoboundary_comp_coboundary`):**
For **every** `[CommRing R]`, **every** (possibly non-commutative) `[Ring A] [Algebra R A]`, and
**every** degree `n : ℕ`, `(δ^{n+1}) ∘ₗ (δ^n) = 0`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `δ^{n+1} ∘ δ^n = 0` for all `n : ℕ`. -/
theorem hochschildCoboundary_comp_coboundary (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) :
    (hochschildCoboundary R A (n + 1)).comp (hochschildCoboundary R A n) = 0 := by
  unfold hochschildCoboundary
  have hcomp :
      (∑ j : Fin (n + 3), ((-1 : R) ^ (j : ℕ)) • hochschildCoface R A (n + 1) j).comp
        (∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • hochschildCoface R A n i) =
      ∑ i : Fin (n + 2), ∑ j : Fin (n + 3),
        ((-1 : R) ^ (i.val + j.val)) •
          ((hochschildCoface R A (n + 1) j).comp (hochschildCoface R A n i)) := by
    apply LinearMap.ext
    intro f
    simp only [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.smul_apply,
      map_sum, map_smul, Finset.smul_sum, smul_smul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [← pow_add]
  rw [hcomp]
  exact alternating_cosimplicial_sum_eq_zero n
    (fun i j => (hochschildCoface R A (n + 1) j).comp (hochschildCoface R A n i))
    (fun i j hij => hochschildCoface_comp_coface R A n i j hij)

/-- Hochschild `n`-cocycles `Z^n(R, A) = ker(δ^n) ⊆ C^n(R, A)` for every `n : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — Hochschild cocycle submodule `Z^n(R, A)`. -/
def hochschildCocycles (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    Submodule R (HochschildCochain R A n) :=
  LinearMap.ker (hochschildCoboundary R A n)

/-- Hochschild `n`-coboundaries `B^n(R, A) ⊆ C^n(R, A)`: `⊥` in degree `0` and `im(δ^m)` in degree `m + 1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — Hochschild coboundary submodule `B^n(R, A)`. -/
def hochschildCoboundaries (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    ∀ n : ℕ, Submodule R (HochschildCochain R A n)
  | 0 => ⊥
  | m + 1 => LinearMap.range (hochschildCoboundary R A m)

/-- Every Hochschild coboundary is a Hochschild cocycle (`B^n(R, A) ≤ Z^n(R, A)`) for every `n : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `im δ^{n-1} ≤ ker δ^n`. -/
theorem hochschildCoboundaries_le_cocycles (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    ∀ n : ℕ, hochschildCoboundaries R A n ≤ hochschildCocycles R A n
  | 0 => bot_le
  | m + 1 => by
      rintro _ ⟨f, rfl⟩
      exact LinearMap.congr_fun (hochschildCoboundary_comp_coboundary R A m) f

/-- **Degree-`n` Hochschild Cohomology `HH^n(R, A) = Z^n(R, A) / B^n(R, A)`** as an `R`-module
for every `n : ℕ`, realized cleanly inside `C^n(R, A) ⧸ B^n(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — Hochschild cohomology `R`-module `HH^n(R, A)`. -/
abbrev HHCohom (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) : Type _ :=
  ↥((hochschildCocycles R A n).map (hochschildCoboundaries R A n).mkQ)

/-- Cohomology class `⟦f⟧ ∈ HH^n(R, A)` of a cocycle `f` (`hf : hochschildCoboundary R A n f = 0`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — cocycle cohomology class constructor. -/
def mkHHCohom {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (f : HochschildCochain R A n) (hf : f ∈ hochschildCocycles R A n) : HHCohom R A n :=
  ⟨(hochschildCoboundaries R A n).mkQ f, Submodule.mem_map_of_mem hf⟩

@[simp] theorem coe_mkHHCohom {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (f : HochschildCochain R A n) (hf : f ∈ hochschildCocycles R A n) :
    (mkHHCohom f hf).val = (hochschildCoboundaries R A n).mkQ f :=
  rfl

theorem exists_mkHHCohom {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (α : HHCohom R A n) :
    ∃ (f : HochschildCochain R A n) (hf : f ∈ hochschildCocycles R A n), α = mkHHCohom f hf := by
  rcases α with ⟨_, ⟨f, hf, rfl⟩⟩
  exact ⟨f, hf, rfl⟩

end CosimplicialCochain

/-! ## §2. Associative DG-Algebra Cup Product `⌣` on `C^•(R, A)` & `HH^•(R, A)` -/

section CupProduct

private def prefixTuple {A : Type*} (p q : ℕ) (x : Fin (p + q) → A) : Fin p → A :=
  fun k => x ⟨k.val, by omega⟩

private def suffixTuple {A : Type*} (p q : ℕ) (x : Fin (p + q) → A) : Fin q → A :=
  fun l => x ⟨p + l.val, by omega⟩

private theorem prefixTuple_update_lt {A : Type*} (p q : ℕ)
    [DecidableEq (Fin (p + q))] [DecidableEq (Fin p)]
    (x : Fin (p + q) → A) (m : Fin (p + q)) (hm : m.val < p) (v : A) :
    prefixTuple p q (Function.update x m v) =
      Function.update (prefixTuple p q x) ⟨m.val, hm⟩ v := by
  funext k
  have hk : k.val < p := k.isLt
  simp only [prefixTuple, Function.update_apply, Fin.ext_iff]

private theorem prefixTuple_update_ge {A : Type*} (p q : ℕ) [DecidableEq (Fin (p + q))]
    (x : Fin (p + q) → A) (m : Fin (p + q)) (hm : p ≤ m.val) (v : A) :
    prefixTuple p q (Function.update x m v) = prefixTuple p q x := by
  funext k
  have hk : k.val < p := k.isLt
  simp only [prefixTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem suffixTuple_update_lt {A : Type*} (p q : ℕ) [DecidableEq (Fin (p + q))]
    (x : Fin (p + q) → A) (m : Fin (p + q)) (hm : m.val < p) (v : A) :
    suffixTuple p q (Function.update x m v) = suffixTuple p q x := by
  funext l
  simp only [suffixTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem suffixTuple_update_ge {A : Type*} (p q : ℕ)
    [DecidableEq (Fin (p + q))] [DecidableEq (Fin q)]
    (x : Fin (p + q) → A) (m : Fin (p + q)) (hm : p ≤ m.val) (v : A) :
    suffixTuple p q (Function.update x m v) =
      Function.update (suffixTuple p q x) ⟨m.val - p, by omega⟩ v := by
  funext l
  have hl : l.val < q := l.isLt
  have hm_lt : m.val < p + q := m.isLt
  simp only [suffixTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

/-- **Hochschild Cochain Cup Product (`cochainCup`):**
`(f ⌣ g)(x_0, …, x_{p+q-1}) = f(x_0, …, x_{p-1}) * g(x_p, …, x_{p+q-1})`, packaged as an
`R`-bilinear map `C^p(R, A) →ₗ[R] C^q(R, A) →ₗ[R] C^{p+q}(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — `R`-bilinear cochain cup product. -/
def cochainCup (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (p q : ℕ) :
    HochschildCochain R A p →ₗ[R] HochschildCochain R A q →ₗ[R] HochschildCochain R A (p + q) where
  toFun f :=
    { toFun := fun g =>
        { toFun := fun x => f (prefixTuple p q x) * g (suffixTuple p q x)
          map_update_add' := fun x m u v => by
            by_cases hm : m.val < p
            · rw [prefixTuple_update_lt p q x m hm (u + v), prefixTuple_update_lt p q x m hm u,
                prefixTuple_update_lt p q x m hm v, suffixTuple_update_lt p q x m hm (u + v),
                suffixTuple_update_lt p q x m hm u, suffixTuple_update_lt p q x m hm v,
                f.map_update_add, add_mul]
            · have hge : p ≤ m.val := by omega
              rw [prefixTuple_update_ge p q x m hge (u + v), prefixTuple_update_ge p q x m hge u,
                prefixTuple_update_ge p q x m hge v, suffixTuple_update_ge p q x m hge (u + v),
                suffixTuple_update_ge p q x m hge u, suffixTuple_update_ge p q x m hge v,
                g.map_update_add, mul_add]
          map_update_smul' := fun x m r u => by
            by_cases hm : m.val < p
            · rw [prefixTuple_update_lt p q x m hm (r • u), prefixTuple_update_lt p q x m hm u,
                suffixTuple_update_lt p q x m hm (r • u), suffixTuple_update_lt p q x m hm u,
                f.map_update_smul, smul_mul_assoc]
            · have hge : p ≤ m.val := by omega
              rw [prefixTuple_update_ge p q x m hge (r • u), prefixTuple_update_ge p q x m hge u,
                suffixTuple_update_ge p q x m hge (r • u), suffixTuple_update_ge p q x m hge u,
                g.map_update_smul, mul_smul_comm] }
      map_add' := fun g1 g2 => by ext x; simp [mul_add]
      map_smul' := fun r g => by ext x; simp }
  map_add' f1 f2 := by ext g x; simp [add_mul]
  map_smul' r f := by ext g x; simp

@[simp] theorem evalNat_cochainCup {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) (f : HochschildCochain R A p) (g : HochschildCochain R A q) (y : ℕ → A) :
    evalNat (cochainCup R A p q f g) y = evalNat f y * evalNat g (fun t => y (p + t)) :=
  rfl

/-- Unit `0`-cochain `1 ∈ C^0(R, A)` for the cup product (`fun _ => 1`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — cup product unit `0`-cochain. -/
def cochainCupUnit (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildCochain R A 0 where
  toFun _ := 1
  map_update_add' _ m := Fin.elim0 m
  map_update_smul' _ m := Fin.elim0 m

/-- **Cup Product Associativity (`cochainCup_assoc`):**
`castCochain (add_assoc) ((f ⌣ g) ⌣ h) = f ⌣ (g ⌣ h)` for all `p, q, r : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — associativity of cochain cup product. -/
theorem cochainCup_assoc (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (p q r : ℕ) (f : HochschildCochain R A p) (g : HochschildCochain R A q)
    (h : HochschildCochain R A r) :
    castCochain R A (Nat.add_assoc p q r)
        (cochainCup R A (p + q) r (cochainCup R A p q f g) h) =
      cochainCup R A p (q + r) f (cochainCup R A q r g h) := by
  apply cochain_ext_evalNat
  intro y
  simp only [evalNat_castCochain, evalNat_cochainCup, mul_assoc]
  have hy : (fun t => y (p + q + t)) = (fun t => y (p + (q + t))) := by
    funext t; congr 1; omega
  rw [hy]

/-- Left unitality of `cochainCupUnit`: `1 ⌣ f = f` (`0 + p = p`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — left unit law for cup product. -/
theorem cochainCup_one_left (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (p : ℕ) (f : HochschildCochain R A p) :
    castCochain R A (Nat.zero_add p) (cochainCup R A 0 p (cochainCupUnit R A) f) = f := by
  apply cochain_ext_evalNat
  intro y
  simp only [evalNat_castCochain, evalNat_cochainCup]
  have h1 : evalNat (cochainCupUnit R A) y = 1 := rfl
  have hshift : (fun t => y (0 + t)) = y := by funext t; rw [Nat.zero_add]
  rw [h1, hshift, one_mul]

/-- Right unitality of `cochainCupUnit`: `f ⌣ 1 = f` (`p + 0 = p`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — right unit law for cup product. -/
theorem cochainCup_one_right (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (p : ℕ) (f : HochschildCochain R A p) :
    cochainCup R A p 0 f (cochainCupUnit R A) = f := by
  apply cochain_ext_evalNat
  intro y
  rw [evalNat_cochainCup]
  have h1 : evalNat (cochainCupUnit R A) (fun t => y (p + t)) = 1 := rfl
  rw [h1, mul_one]

private theorem evalNat_coface_cup_low {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) (f : HochschildCochain R A p) (g : HochschildCochain R A q)
    (i : Fin (p + 2)) (hip : i.val ≤ p) (y : ℕ → A) :
    evalNat (hochschildCoface R A (p + q) ⟨i.val, by omega⟩ (cochainCup R A p q f g)) y =
      evalNat (hochschildCoface R A p i f) y * evalNat g (fun t => y (p + 1 + t)) := by
  by_cases hi0 : i.val = 0
  · rw [evalNat_coface_zero (p + q) _ hi0, evalNat_coface_zero p i hi0,
      evalNat_cochainCup, mul_assoc]
    have hy : (fun t => y (p + t + 1)) = (fun t => y (p + 1 + t)) := by
      funext t; congr 1; omega
    rw [hy]
  · rw [evalNat_coface_inner (p + q) _ (by dsimp only; omega) (by dsimp only; omega),
      evalNat_coface_inner p i (by omega) hip, evalNat_cochainCup]
    dsimp only
    congr 1
    unfold evalNat
    congr 1
    funext t
    dsimp only
    rw [prodStream_of_gt (i.val - 1) y (by omega)]
    congr 1
    omega

private theorem evalNat_coface_cup_high {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) (f : HochschildCochain R A p) (g : HochschildCochain R A q)
    (j : Fin (q + 2)) (hj0 : 0 < j.val) (y : ℕ → A) :
    evalNat (hochschildCoface R A (p + q) ⟨p + j.val, by omega⟩ (cochainCup R A p q f g)) y =
      evalNat f y * evalNat (hochschildCoface R A q j g) (fun t => y (p + t)) := by
  have hj_lt : j.val < q + 2 := j.isLt
  by_cases hjq : j.val ≤ q
  · rw [evalNat_coface_inner (p + q) _ (by dsimp only; omega) (by dsimp only; omega),
      evalNat_coface_inner q j hj0 hjq, evalNat_cochainCup]
    dsimp only
    congr 1
    · unfold evalNat
      congr 1
      funext k
      (try dsimp only)
      have hk : k.val < p := k.isLt
      exact prodStream_of_lt (p + j.val - 1) y (by omega)
    · unfold evalNat
      congr 1
      funext l
      dsimp only
      by_cases hlt : l.val < j.val - 1
      · rw [prodStream_of_lt (p + j.val - 1) y (by omega), prodStream_of_lt (j.val - 1) _ hlt]
      · by_cases heq : l.val = j.val - 1
        · rw [prodStream_of_eq (p + j.val - 1) y (by omega), prodStream_of_eq (j.val - 1) _ heq]
          have h1 : p + j.val - 1 = p + (j.val - 1) := by omega
          rw [h1]
          rfl
        · rw [prodStream_of_gt (p + j.val - 1) y (by omega),
            prodStream_of_gt (j.val - 1) _ (by omega)]
          rfl
  · have hjeq : j.val = q + 1 := by omega
    rw [evalNat_coface_last (p + q) _ (by dsimp only; omega),
      evalNat_coface_last q j hjeq, evalNat_cochainCup, mul_assoc]

/-- **Differential Graded Algebra Leibniz Law for Cup Product (`hochschildCoboundary_cup`):**
For **every** `[CommRing R]`, **every** `[Ring A] [Algebra R A]`, and **all** degrees `p, q : ℕ`,
`δ^{p+q}(f ⌣ g) = (δ^p f) ⌣ g + (-1)^p • (f ⌣ δ^q g)` (up to `p + 1 + q = p + (q + 1) = p + q + 1`)!

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — `δ(f ⌣ g) = (δ f) ⌣ g + (-1)^p f ⌣ (δ g)`. -/
theorem hochschildCoboundary_cup (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) (f : HochschildCochain R A p) (g : HochschildCochain R A q) :
    hochschildCoboundary R A (p + q) (cochainCup R A p q f g) =
      castCochain R A (by omega) (cochainCup R A (p + 1) q (hochschildCoboundary R A p f) g) +
        ((-1 : R) ^ p) •
          castCochain R A (by omega) (cochainCup R A p (q + 1) f (hochschildCoboundary R A q g)) := by
  apply cochain_ext_evalNat
  intro y
  simp only [evalNat_add, evalNat_smul, evalNat_castCochain, evalNat_cochainCup]
  unfold hochschildCoboundary
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, evalNat_sum, evalNat_smul]
  rw [Finset.sum_mul, Finset.mul_sum, Finset.smul_sum]
  have hsplit :
      (∑ k : Fin (p + q + 2),
          ((-1 : R) ^ k.val) • evalNat (hochschildCoface R A (p + q) k (cochainCup R A p q f g)) y) =
      (∑ i : Fin (p + 1),
          ((-1 : R) ^ i.val) •
            evalNat (hochschildCoface R A (p + q) ⟨i.val, by omega⟩ (cochainCup R A p q f g)) y) +
      (∑ l : Fin (q + 1),
          ((-1 : R) ^ (p + (l.val + 1))) •
            evalNat (hochschildCoface R A (p + q) ⟨p + (l.val + 1), by omega⟩
              (cochainCup R A p q f g)) y) := by
    let F : ℕ → A := fun k =>
      if hk : k < p + q + 2 then
        ((-1 : R) ^ k) • evalNat (hochschildCoface R A (p + q) ⟨k, hk⟩ (cochainCup R A p q f g)) y
      else 0
    have hL :
        (∑ k : Fin (p + q + 2),
          ((-1 : R) ^ k.val) • evalNat (hochschildCoface R A (p + q) k (cochainCup R A p q f g)) y) =
        ∑ k ∈ Finset.range (p + q + 2), F k := by
      rw [← Fin.sum_univ_eq_sum_range]
      refine Finset.sum_congr rfl fun k _ => ?_
      dsimp only [F]; rw [dif_pos k.isLt]
    have hrange :
        ∑ k ∈ Finset.range (p + q + 2), F k =
          (∑ k ∈ Finset.range (p + 1), F k) +
            (∑ l ∈ Finset.range (q + 1), F (p + 1 + l)) := by
      rw [show p + q + 2 = (p + 1) + (q + 1) by omega, Finset.sum_range_add]
    rw [hL, hrange]
    congr 1
    · rw [← Fin.sum_univ_eq_sum_range F (p + 1)]
      refine Finset.sum_congr rfl fun i _ => ?_
      have hi : i.val < p + 1 := i.isLt
      dsimp only [F]; rw [dif_pos (by omega)]
    · rw [← Fin.sum_univ_eq_sum_range (fun l => F (p + 1 + l)) (q + 1)]
      refine Finset.sum_congr rfl fun l _ => ?_
      have hl : l.val < q + 1 := l.isLt
      dsimp only [F]; rw [dif_pos (by omega)]
      have hidx : p + 1 + l.val = p + (l.val + 1) := by omega
      have hfin : (⟨p + 1 + l.val, by omega⟩ : Fin (p + q + 2)) = ⟨p + (l.val + 1), by omega⟩ :=
        Fin.ext hidx
      rw [hfin, hidx]
  rw [hsplit]
  have hlow_sum :
      (∑ i : Fin (p + 1),
          ((-1 : R) ^ i.val) •
            evalNat (hochschildCoface R A (p + q) ⟨i.val, by omega⟩ (cochainCup R A p q f g)) y) =
      ∑ i : Fin (p + 1),
        (((-1 : R) ^ i.val) • evalNat (hochschildCoface R A p i.castSucc f) y) *
          evalNat g (fun t => y (p + 1 + t)) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_mul_assoc]
    congr 1
    exact evalNat_coface_cup_low p q f g i.castSucc (by dsimp only [Fin.coe_castSucc]; omega) y
  have hhigh_sum :
      (∑ l : Fin (q + 1),
          ((-1 : R) ^ (p + (l.val + 1))) •
            evalNat (hochschildCoface R A (p + q) ⟨p + (l.val + 1), by omega⟩
              (cochainCup R A p q f g)) y) =
      ∑ l : Fin (q + 1),
        ((-1 : R) ^ p) •
          (evalNat f y *
            (((-1 : R) ^ (l.val + 1)) •
              evalNat (hochschildCoface R A q l.succ g) (fun t => y (p + t)))) := by
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [mul_smul_comm, smul_smul, ← pow_add]
    congr 1
    exact evalNat_coface_cup_high p q f g l.succ (by dsimp only [Fin.val_succ]; omega) y
  rw [hlow_sum, hhigh_sum]
  rw [Fin.sum_univ_castSucc (n := p + 1), Fin.sum_univ_succ (n := q + 1)]
  simp only [Fin.coe_castSucc, Fin.val_last, Fin.val_zero, Fin.val_succ, pow_zero, one_smul]
  have hp1 : evalNat (hochschildCoface R A p (Fin.last (p + 1)) f) y = evalNat f y * y p :=
    evalNat_coface_last p (Fin.last (p + 1)) (by simp) f y
  have hq0 : evalNat (hochschildCoface R A q 0 g) (fun t => y (p + t)) =
      y p * evalNat g (fun t => y (p + 1 + t)) := by
    rw [evalNat_coface_zero q 0 rfl g (fun t => y (p + t))]
    simp only [Nat.add_zero]
    congr 2
    funext t
    (try dsimp only)
    congr 1
    omega
  rw [hp1, hq0]
  have hmid :
      (((-1 : R) ^ (p + 1)) • (evalNat f y * y p)) * evalNat g (fun t => y (p + 1 + t)) +
        ((-1 : R) ^ p) • (evalNat f y * (y p * evalNat g (fun t => y (p + 1 + t)))) = 0 := by
    rw [pow_succ, mul_neg, mul_one, neg_smul, neg_mul, smul_mul_assoc, mul_assoc]
    exact neg_add_cancel _
  calc
    (∑ i : Fin (p + 1),
        (((-1 : R) ^ i.val) • evalNat (hochschildCoface R A p i.castSucc f) y) *
          evalNat g (fun t => y (p + 1 + t))) +
      (∑ l : Fin (q + 1),
        ((-1 : R) ^ p) •
          (evalNat f y *
            (((-1 : R) ^ (l.val + 1)) •
              evalNat (hochschildCoface R A q l.succ g) (fun t => y (p + t)))))
      =
      (∑ i : Fin (p + 1),
        (((-1 : R) ^ i.val) • evalNat (hochschildCoface R A p i.castSucc f) y) *
          evalNat g (fun t => y (p + 1 + t))) +
      (∑ l : Fin (q + 1),
        ((-1 : R) ^ p) •
          (evalNat f y *
            (((-1 : R) ^ (l.val + 1)) •
              evalNat (hochschildCoface R A q l.succ g) (fun t => y (p + t))))) +
      (((((-1 : R) ^ (p + 1)) • (evalNat f y * y p)) * evalNat g (fun t => y (p + 1 + t))) +
        ((-1 : R) ^ p) • (evalNat f y * (y p * evalNat g (fun t => y (p + 1 + t))))) := by
        rw [hmid, add_zero]
    _ = _ := by abel

/-- Degree cast preserves cocycles (`f ∈ Z^a ⟹ castCochain h f ∈ Z^b`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — degree-cast invariance of cocycles. -/
theorem castCochain_mem_cocycles {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : ℕ} (h : a = b) {φ : HochschildCochain R A a}
    (hφ : φ ∈ hochschildCocycles R A a) :
    castCochain R A h φ ∈ hochschildCocycles R A b := by
  subst h
  have hid : castCochain R A rfl φ = φ := by
    apply cochain_ext_evalNat; intro _; rfl
  rwa [hid]

/-- Degree cast preserves coboundaries (`f ∈ B^a ⟹ castCochain h f ∈ B^b`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — degree-cast invariance of coboundaries. -/
theorem castCochain_mem_coboundaries {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : ℕ} (h : a = b) {φ : HochschildCochain R A a}
    (hφ : φ ∈ hochschildCoboundaries R A a) :
    castCochain R A h φ ∈ hochschildCoboundaries R A b := by
  subst h
  have hid : castCochain R A rfl φ = φ := by
    apply cochain_ext_evalNat; intro _; rfl
  rwa [hid]

private theorem liftHHCohomBilinear_exists {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (x : HHCohom R A a) (y : HHCohom R A b) :
    ∃ z : HHCohom R A c, ∀ f g,
      (hochschildCoboundaries R A a).mkQ f = x.val →
      (hochschildCoboundaries R A b).mkQ g = y.val →
      z.val = (hochschildCoboundaries R A c).mkQ (B f g) := by
  rcases x.property with ⟨f0, hf0, hxf0⟩
  rcases y.property with ⟨g0, hg0, hyg0⟩
  refine ⟨mkHHCohom (B f0 g0) (hZZ hf0 hg0), fun f g hf hg => ?_⟩
  have hff0 : f - f0 ∈ hochschildCoboundaries R A a := by
    rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_sub, hf, hxf0, sub_self]
  have hgg0 : g - g0 ∈ hochschildCoboundaries R A b := by
    rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_sub, hg, hyg0, sub_self]
  have hg_z : g ∈ hochschildCocycles R A b := by
    have hsub := hochschildCoboundaries_le_cocycles R A b hgg0
    have heq : g = (g - g0) + g0 := by abel
    rw [heq]
    exact Submodule.add_mem _ hsub hg0
  have hdiff : B f g - B f0 g0 ∈ hochschildCoboundaries R A c := by
    have hdecomp : B f g - B f0 g0 = B (f - f0) g + B f0 (g - g0) := by
      simp only [map_sub, LinearMap.sub_apply]
      abel
    rw [hdecomp]
    exact Submodule.add_mem _ (hBZ hff0 hg_z) (hZB hf0 hgg0)
  change (hochschildCoboundaries R A c).mkQ (B f0 g0) =
    (hochschildCoboundaries R A c).mkQ (B f g)
  symm
  rwa [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]

private noncomputable def liftHHCohomBilinearFun {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (x : HHCohom R A a) (y : HHCohom R A b) : HHCohom R A c :=
  Classical.choose (liftHHCohomBilinear_exists B hZZ hBZ hZB x y)

private theorem liftHHCohomBilinearFun_spec {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (x : HHCohom R A a) (y : HHCohom R A b) (f : HochschildCochain R A a)
    (g : HochschildCochain R A b)
    (hf : (hochschildCoboundaries R A a).mkQ f = x.val)
    (hg : (hochschildCoboundaries R A b).mkQ g = y.val) :
    (liftHHCohomBilinearFun B hZZ hBZ hZB x y).val =
      (hochschildCoboundaries R A c).mkQ (B f g) :=
  Classical.choose_spec (liftHHCohomBilinear_exists B hZZ hBZ hZB x y) f g hf hg

private noncomputable def liftHHCohomBilinearInner {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (x : HHCohom R A a) : HHCohom R A b →ₗ[R] HHCohom R A c where
  toFun y := liftHHCohomBilinearFun B hZZ hBZ hZB x y
  map_add' y1 y2 := by
    rcases x.property with ⟨f, _, hxf⟩
    rcases y1.property with ⟨g1, _, hy1⟩
    rcases y2.property with ⟨g2, _, hy2⟩
    apply Subtype.ext
    rw [Submodule.coe_add,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x (y1 + y2) f (g1 + g2) hxf
        (by rw [map_add, hy1, hy2, Submodule.coe_add]),
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x y1 f g1 hxf hy1,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x y2 f g2 hxf hy2,
      map_add, map_add]
  map_smul' r y := by
    rcases x.property with ⟨f, _, hxf⟩
    rcases y.property with ⟨g, _, hy⟩
    apply Subtype.ext
    rw [RingHom.id_apply, SetLike.val_smul,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x (r • y) f (r • g) hxf
        (by rw [map_smul, hy, SetLike.val_smul]),
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x y f g hxf hy,
      map_smul, map_smul]

@[simp] private theorem liftHHCohomBilinearInner_apply {R A : Type*}
    [CommRing R] [Ring A] [Algebra R A] {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (x : HHCohom R A a) (y : HHCohom R A b) :
    liftHHCohomBilinearInner B hZZ hBZ hZB x y = liftHHCohomBilinearFun B hZZ hBZ hZB x y :=
  rfl

/-- Universal diamond-free `R`-bilinear cohomology descent from cochains `C^a × C^b → C^c` to
`HH^a(R, A) →ₗ[R] HH^b(R, A) →ₗ[R] HH^c(R, A)` whenever `B(Z^a, Z^b) ⊆ Z^c`,
`B(B^a, Z^b) ⊆ B^c`, and `B(Z^a, B^b) ⊆ B^c`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — bilinear descent to Hochschild cohomology. -/
noncomputable def liftHHCohomBilinear {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c) :
    HHCohom R A a →ₗ[R] HHCohom R A b →ₗ[R] HHCohom R A c where
  toFun x := liftHHCohomBilinearInner B hZZ hBZ hZB x
  map_add' x1 x2 := by
    apply LinearMap.ext
    intro y
    rcases x1.property with ⟨f1, _, hx1⟩
    rcases x2.property with ⟨f2, _, hx2⟩
    rcases y.property with ⟨g, _, hy⟩
    apply Subtype.ext
    rw [LinearMap.add_apply, Submodule.coe_add,
      liftHHCohomBilinearInner_apply, liftHHCohomBilinearInner_apply,
      liftHHCohomBilinearInner_apply,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB (x1 + x2) y (f1 + f2) g
        (by rw [map_add, hx1, hx2, Submodule.coe_add]) hy,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x1 y f1 g hx1 hy,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x2 y f2 g hx2 hy,
      map_add, LinearMap.add_apply, map_add]
  map_smul' r x := by
    apply LinearMap.ext
    intro y
    rcases x.property with ⟨f, _, hx⟩
    rcases y.property with ⟨g, _, hy⟩
    apply Subtype.ext
    rw [RingHom.id_apply, LinearMap.smul_apply, SetLike.val_smul,
      liftHHCohomBilinearInner_apply, liftHHCohomBilinearInner_apply,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB (r • x) y (r • f) g
        (by rw [map_smul, hx, SetLike.val_smul]) hy,
      liftHHCohomBilinearFun_spec B hZZ hBZ hZB x y f g hx hy,
      map_smul, LinearMap.smul_apply, map_smul]

@[simp] theorem liftHHCohomBilinear_mk {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b c : ℕ}
    (B : HochschildCochain R A a →ₗ[R] HochschildCochain R A b →ₗ[R] HochschildCochain R A c)
    (hZZ : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCocycles R A c)
    (hBZ : ∀ {f g}, f ∈ hochschildCoboundaries R A a → g ∈ hochschildCocycles R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (hZB : ∀ {f g}, f ∈ hochschildCocycles R A a → g ∈ hochschildCoboundaries R A b →
      B f g ∈ hochschildCoboundaries R A c)
    (f : HochschildCochain R A a) (hf : f ∈ hochschildCocycles R A a)
    (g : HochschildCochain R A b) (hg : g ∈ hochschildCocycles R A b) :
    liftHHCohomBilinear B hZZ hBZ hZB (mkHHCohom f hf) (mkHHCohom g hg) =
      mkHHCohom (B f g) (hZZ hf hg) := by
  apply Subtype.ext
  exact liftHHCohomBilinearFun_spec B hZZ hBZ hZB (mkHHCohom f hf) (mkHHCohom g hg) f g rfl rfl

/-- Cup product of two cocycles is a cocycle (`Z^p ⌣ Z^q ⊆ Z^{p+q}`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — cocycle closure under cup product. -/
theorem cocycles_cup_mem_cocycles {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {p q : ℕ} {f : HochschildCochain R A p} {g : HochschildCochain R A q}
    (hf : f ∈ hochschildCocycles R A p) (hg : g ∈ hochschildCocycles R A q) :
    cochainCup R A p q f g ∈ hochschildCocycles R A (p + q) := by
  rw [hochschildCocycles, LinearMap.mem_ker] at hf hg ⊢
  rw [hochschildCoboundary_cup, hf, hg]
  simp

/-- Left coboundary ideal property: `B^p ⌣ Z^q ⊆ B^{p+q}`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — left coboundary ideal for cup product. -/
theorem coboundaries_cup_cocycles_mem {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) {f : HochschildCochain R A p} {g : HochschildCochain R A q}
    (hf : f ∈ hochschildCoboundaries R A p) (hg : g ∈ hochschildCocycles R A q) :
    cochainCup R A p q f g ∈ hochschildCoboundaries R A (p + q) := by
  cases p with
  | zero =>
    have hf0 : f = 0 := hf
    subst hf0
    simp
  | succ m =>
    rcases hf with ⟨u, rfl⟩
    rw [hochschildCocycles, LinearMap.mem_ker] at hg
    have hcast : (m + q) + 1 = m + 1 + q := by omega
    have hw0 : hochschildCoboundary R A (m + q) (cochainCup R A m q u g) ∈
        hochschildCoboundaries R A ((m + q) + 1) := ⟨cochainCup R A m q u g, rfl⟩
    have hmem := castCochain_mem_coboundaries hcast hw0
    have heq : castCochain R A hcast
        (hochschildCoboundary R A (m + q) (cochainCup R A m q u g)) =
        cochainCup R A (m + 1) q (hochschildCoboundary R A m u) g := by
      apply cochain_ext_evalNat
      intro y
      rw [evalNat_castCochain, hochschildCoboundary_cup R A m q u g, hg]
      simp
    rwa [heq] at hmem

/-- Right coboundary ideal property: `Z^p ⌣ B^q ⊆ B^{p+q}`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — right coboundary ideal for cup product. -/
theorem cocycles_cup_coboundaries_mem {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (p q : ℕ) {f : HochschildCochain R A p} {g : HochschildCochain R A q}
    (hf : f ∈ hochschildCocycles R A p) (hg : g ∈ hochschildCoboundaries R A q) :
    cochainCup R A p q f g ∈ hochschildCoboundaries R A (p + q) := by
  cases q with
  | zero =>
    have hg0 : g = 0 := hg
    subst hg0
    rw [map_zero]
    exact Submodule.zero_mem _
  | succ m =>
    rcases hg with ⟨v, rfl⟩
    rw [hochschildCocycles, LinearMap.mem_ker] at hf
    have hcast : (p + m) + 1 = p + (m + 1) := by omega
    have hw0 : hochschildCoboundary R A (p + m) (((-1 : R) ^ p) • cochainCup R A p m f v) ∈
        hochschildCoboundaries R A ((p + m) + 1) := ⟨_, rfl⟩
    have hmem := castCochain_mem_coboundaries hcast hw0
    have heq : castCochain R A hcast
        (hochschildCoboundary R A (p + m) (((-1 : R) ^ p) • cochainCup R A p m f v)) =
        cochainCup R A p (m + 1) f (hochschildCoboundary R A m v) := by
      apply cochain_ext_evalNat
      intro y
      rw [evalNat_castCochain, map_smul, hochschildCoboundary_cup R A p m f v, hf]
      simp only [map_zero, cochainCup, LinearMap.zero_apply,
        zero_add, evalNat_smul, evalNat_castCochain, smul_smul, ← pow_add]
      have hpow2 : (-1 : R) ^ (p + p) = 1 := by
        rw [show p + p = 2 * p by omega, pow_mul]
        norm_num
      rw [hpow2, one_smul]
    rwa [heq] at hmem

/-- **Hochschild Cohomology Cup Product (`hhCup`):**
Induced `R`-bilinear cup product `HH^p(R, A) →ₗ[R] HH^q(R, A) →ₗ[R] HH^{p+q}(R, A)` for all `p, q : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.CupProduct` — cohomology cup product on `HH^•(R, A)`. -/
noncomputable def hhCup (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (p q : ℕ) :
    HHCohom R A p →ₗ[R] HHCohom R A q →ₗ[R] HHCohom R A (p + q) :=
  liftHHCohomBilinear (cochainCup R A p q)
    (fun hf hg => cocycles_cup_mem_cocycles hf hg)
    (fun hf hg => coboundaries_cup_cocycles_mem p q hf hg)
    (fun hf hg => cocycles_cup_coboundaries_mem p q hf hg)

@[simp] theorem hhCup_mk (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (p q : ℕ)
    (f : HochschildCochain R A p) (hf : f ∈ hochschildCocycles R A p)
    (g : HochschildCochain R A q) (hg : g ∈ hochschildCocycles R A q) :
    hhCup R A p q (mkHHCohom f hf) (mkHHCohom g hg) =
      mkHHCohom (cochainCup R A p q f g) (cocycles_cup_mem_cocycles hf hg) :=
  liftHHCohomBilinear_mk _ _ _ _ f hf g hg

end CupProduct

/-! ## §3. Gerstenhaber Pre-Lie & Graded Lie Algebra on `C^{•+1}(R, A)` and `HH^{•+1}(R, A)` -/

section GerstenhaberAlgebra

private def subBlockTuple {A : Type*} {m : ℕ} (n : ℕ) (i : Fin (m + 1))
    (x : Fin (m + n + 1) → A) : Fin (n + 1) → A :=
  fun l => x ⟨i.val + l.val, by omega⟩

private def braceTuple {A : Type*} (m n : ℕ) (i : Fin (m + 1)) (val : A)
    (x : Fin (m + n + 1) → A) : Fin (m + 1) → A :=
  fun k =>
    if k.val < i.val then x ⟨k.val, by omega⟩
    else if k.val = i.val then val
    else x ⟨k.val + n, by omega⟩

private theorem subBlockTuple_update_lt {A : Type*} {m : ℕ} (n : ℕ)
    [DecidableEq (Fin (m + n + 1))]
    (i : Fin (m + 1)) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (hs : s.val < i.val) (u : A) :
    subBlockTuple n i (Function.update x s u) = subBlockTuple n i x := by
  funext l
  simp only [subBlockTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem subBlockTuple_update_mid {A : Type*} {m : ℕ} (n : ℕ)
    [DecidableEq (Fin (m + n + 1))] [DecidableEq (Fin (n + 1))]
    (i : Fin (m + 1)) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (h1 : i.val ≤ s.val) (h2 : s.val ≤ i.val + n) (u : A) :
    subBlockTuple n i (Function.update x s u) =
      Function.update (subBlockTuple n i x) ⟨s.val - i.val, by omega⟩ u := by
  funext l
  have hl : l.val < n + 1 := l.isLt
  simp only [subBlockTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem subBlockTuple_update_gt {A : Type*} {m : ℕ} (n : ℕ)
    [DecidableEq (Fin (m + n + 1))]
    (i : Fin (m + 1)) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (hs : i.val + n < s.val) (u : A) :
    subBlockTuple n i (Function.update x s u) = subBlockTuple n i x := by
  funext l
  have hl : l.val < n + 1 := l.isLt
  simp only [subBlockTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem braceTuple_update_lt {A : Type*} (m n : ℕ)
    [DecidableEq (Fin (m + n + 1))] [DecidableEq (Fin (m + 1))]
    (i : Fin (m + 1)) (val : A) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (hs : s.val < i.val) (u : A) :
    braceTuple m n i val (Function.update x s u) =
      Function.update (braceTuple m n i val x) ⟨s.val, by omega⟩ u := by
  funext k
  have hk : k.val < m + 1 := k.isLt
  have hi : i.val < m + 1 := i.isLt
  simp only [braceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem braceTuple_update_mid {A : Type*} (m n : ℕ)
    [DecidableEq (Fin (m + n + 1))] [DecidableEq (Fin (m + 1))]
    (i : Fin (m + 1)) (val val' : A) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (h1 : i.val ≤ s.val) (h2 : s.val ≤ i.val + n) (u : A) :
    braceTuple m n i val' (Function.update x s u) =
      Function.update (braceTuple m n i val x) i val' := by
  funext k
  have hk : k.val < m + 1 := k.isLt
  simp only [braceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem braceTuple_update_gt {A : Type*} (m n : ℕ)
    [DecidableEq (Fin (m + n + 1))] [DecidableEq (Fin (m + 1))]
    (i : Fin (m + 1)) (val : A) (x : Fin (m + n + 1) → A) (s : Fin (m + n + 1))
    (hs : i.val + n < s.val) (u : A) :
    braceTuple m n i val (Function.update x s u) =
      Function.update (braceTuple m n i val x) ⟨s.val - n, by omega⟩ u := by
  funext k
  have hk : k.val < m + 1 := k.isLt
  have hs_lt : s.val < m + n + 1 := s.isLt
  simp only [braceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

/-- **Gerstenhaber Slot Brace Insertion (`braceInsert`):**
For `f ∈ C^{m+1}(R, A)`, `g ∈ C^{n+1}(R, A)`, and `i : Fin (m + 1)`, inserts `g` into the `i`-th
argument of `f`:
`(f ∘_i g)(x_0, …, x_{m+n}) = f(x_0, …, x_{i-1}, g(x_i, …, x_{i+n}), x_{i+n+1}, …, x_{m+n})`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Gerstenhaber slot insertion `f ∘_i g`. -/
def braceInsert (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (i : Fin (m + 1)) :
    HochschildCochain R A (m + 1) →ₗ[R]
      HochschildCochain R A (n + 1) →ₗ[R]
      HochschildCochain R A (m + n + 1) where
  toFun f :=
    { toFun := fun g =>
        { toFun := fun x => f (braceTuple m n i (g (subBlockTuple n i x)) x)
          map_update_add' := fun x s u v => by
            by_cases hlt : s.val < i.val
            · rw [subBlockTuple_update_lt n i x s hlt (u + v),
                subBlockTuple_update_lt n i x s hlt u,
                subBlockTuple_update_lt n i x s hlt v,
                braceTuple_update_lt m n i _ x s hlt (u + v),
                braceTuple_update_lt m n i _ x s hlt u,
                braceTuple_update_lt m n i _ x s hlt v, f.map_update_add]
            · by_cases hmid : s.val ≤ i.val + n
              · have hge : i.val ≤ s.val := by omega
                rw [subBlockTuple_update_mid n i x s hge hmid (u + v),
                  subBlockTuple_update_mid n i x s hge hmid u,
                  subBlockTuple_update_mid n i x s hge hmid v,
                  braceTuple_update_mid m n i (g (subBlockTuple n i x)) _ x s hge hmid (u + v),
                  braceTuple_update_mid m n i (g (subBlockTuple n i x)) _ x s hge hmid u,
                  braceTuple_update_mid m n i (g (subBlockTuple n i x)) _ x s hge hmid v,
                  g.map_update_add, f.map_update_add]
              · have hgt : i.val + n < s.val := by omega
                rw [subBlockTuple_update_gt n i x s hgt (u + v),
                  subBlockTuple_update_gt n i x s hgt u,
                  subBlockTuple_update_gt n i x s hgt v,
                  braceTuple_update_gt m n i _ x s hgt (u + v),
                  braceTuple_update_gt m n i _ x s hgt u,
                  braceTuple_update_gt m n i _ x s hgt v, f.map_update_add]
          map_update_smul' := fun x s r u => by
            by_cases hlt : s.val < i.val
            · rw [subBlockTuple_update_lt n i x s hlt (r • u),
                subBlockTuple_update_lt n i x s hlt u,
                braceTuple_update_lt m n i _ x s hlt (r • u),
                braceTuple_update_lt m n i _ x s hlt u, f.map_update_smul]
            · by_cases hmid : s.val ≤ i.val + n
              · have hge : i.val ≤ s.val := by omega
                rw [subBlockTuple_update_mid n i x s hge hmid (r • u),
                  subBlockTuple_update_mid n i x s hge hmid u,
                  braceTuple_update_mid m n i (g (subBlockTuple n i x)) _ x s hge hmid (r • u),
                  braceTuple_update_mid m n i (g (subBlockTuple n i x)) _ x s hge hmid u,
                  g.map_update_smul, f.map_update_smul]
              · have hgt : i.val + n < s.val := by omega
                rw [subBlockTuple_update_gt n i x s hgt (r • u),
                  subBlockTuple_update_gt n i x s hgt u,
                  braceTuple_update_gt m n i _ x s hgt (r • u),
                  braceTuple_update_gt m n i _ x s hgt u, f.map_update_smul] }
      map_add' := fun g1 g2 => by
        ext x
        simp only [MultilinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk,
          MultilinearMap.coe_mk, LinearMap.add_apply]
        have h1 : braceTuple m n i (g1 (subBlockTuple n i x) + g2 (subBlockTuple n i x)) x =
            Function.update (braceTuple m n i 0 x) i
              (g1 (subBlockTuple n i x) + g2 (subBlockTuple n i x)) := by
          funext k; simp only [braceTuple, Function.update_apply, Fin.ext_iff]
          split_ifs <;> first | rfl | omega
        have h2 : braceTuple m n i (g1 (subBlockTuple n i x)) x =
            Function.update (braceTuple m n i 0 x) i (g1 (subBlockTuple n i x)) := by
          funext k; simp only [braceTuple, Function.update_apply, Fin.ext_iff]
          split_ifs <;> first | rfl | omega
        have h3 : braceTuple m n i (g2 (subBlockTuple n i x)) x =
            Function.update (braceTuple m n i 0 x) i (g2 (subBlockTuple n i x)) := by
          funext k; simp only [braceTuple, Function.update_apply, Fin.ext_iff]
          split_ifs <;> first | rfl | omega
        rw [h1, h2, h3, f.map_update_add]
      map_smul' := fun r g => by
        ext x
        simp only [MultilinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk,
          MultilinearMap.coe_mk, RingHom.id_apply, LinearMap.smul_apply]
        have h1 : braceTuple m n i (r • g (subBlockTuple n i x)) x =
            Function.update (braceTuple m n i 0 x) i (r • g (subBlockTuple n i x)) := by
          funext k; simp only [braceTuple, Function.update_apply, Fin.ext_iff]
          split_ifs <;> first | rfl | omega
        have h2 : braceTuple m n i (g (subBlockTuple n i x)) x =
            Function.update (braceTuple m n i 0 x) i (g (subBlockTuple n i x)) := by
          funext k; simp only [braceTuple, Function.update_apply, Fin.ext_iff]
          split_ifs <;> first | rfl | omega
        rw [h1, h2, f.map_update_smul] }
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

private def braceStream {A : Type*} (i n : ℕ) (val : A) (y : ℕ → A) : ℕ → A :=
  fun k =>
    if k < i then y k
    else if k = i then val
    else y (k + n)

private theorem braceStream_of_lt {A : Type*} (i n : ℕ) (val : A) (y : ℕ → A)
    {k : ℕ} (hk : k < i) : braceStream i n val y k = y k := by
  dsimp only [braceStream]; rw [if_pos hk]

private theorem braceStream_of_eq {A : Type*} (i n : ℕ) (val : A) (y : ℕ → A)
    {k : ℕ} (hk : k = i) : braceStream i n val y k = val := by
  dsimp only [braceStream]; rw [if_neg (by omega), if_pos hk]

private theorem braceStream_of_gt {A : Type*} (i n : ℕ) (val : A) (y : ℕ → A)
    {k : ℕ} (hk : i < k) : braceStream i n val y k = y (k + n) := by
  dsimp only [braceStream]; rw [if_neg (by omega), if_neg (by omega)]

private theorem evalNat_braceInsert {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (i : Fin (m + 1))
    (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1)) (y : ℕ → A) :
    evalNat (braceInsert R A m n i f g) y =
      evalNat f (braceStream i.val n (evalNat g (fun l => y (i.val + l))) y) :=
  rfl

private theorem evalNat_braceInsert_nested {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (i : Fin (m + 1)) (k : Fin (n + 1))
    (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) (y : ℕ → A) :
    evalNat (braceInsert R A (m + n) p ⟨i.val + k.val, by omega⟩ (braceInsert R A m n i f g) h) y =
      evalNat (braceInsert R A m (n + p) i f (braceInsert R A n p k g h)) y := by
  rw [evalNat_braceInsert, evalNat_braceInsert, evalNat_braceInsert, evalNat_braceInsert]
  dsimp only
  have hg_eq :
      evalNat g (fun l =>
        braceStream (i.val + k.val) p (evalNat h (fun t => y (i.val + k.val + t))) y (i.val + l)) =
      evalNat g (braceStream k.val p (evalNat h (fun t => y (i.val + (k.val + t))))
        (fun l => y (i.val + l))) := by
    unfold evalNat
    congr 1
    funext l
    dsimp only
    by_cases hlt : l.val < k.val
    · rw [braceStream_of_lt (i.val + k.val) p _ y (by omega), braceStream_of_lt k.val p _ _ hlt]
    · by_cases heq : l.val = k.val
      · rw [braceStream_of_eq (i.val + k.val) p _ y (by omega), braceStream_of_eq k.val p _ _ heq]
        congr 1
        funext t
        (try dsimp only)
        congr 1
        omega
      · rw [braceStream_of_gt (i.val + k.val) p _ y (by omega),
          braceStream_of_gt k.val p _ _ (by omega)]
        congr 1
        omega
  rw [hg_eq]
  unfold evalNat
  congr 1
  funext r
  dsimp only
  by_cases hlt : r.val < i.val
  · rw [braceStream_of_lt i.val n _ _ hlt, braceStream_of_lt (i.val + k.val) p _ y (by omega),
      braceStream_of_lt i.val (n + p) _ y hlt]
  · by_cases heq : r.val = i.val
    · rw [braceStream_of_eq i.val n _ _ heq, braceStream_of_eq i.val (n + p) _ y heq]
    · have hgt : i.val < r.val := by omega
      have hk_lt : k.val < n + 1 := k.isLt
      rw [braceStream_of_gt i.val n _ _ hgt, braceStream_of_gt (i.val + k.val) p _ y (by omega),
        braceStream_of_gt i.val (n + p) _ y hgt]
      congr 1
      omega

private theorem evalNat_braceInsert_lt {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (i j : Fin (m + 1)) (hji : j.val < i.val)
    (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) (y : ℕ → A) :
    evalNat (braceInsert R A (m + n) p ⟨j.val, by omega⟩ (braceInsert R A m n i f g) h) y =
      evalNat (braceInsert R A (m + p) n ⟨i.val + p, by omega⟩ (braceInsert R A m p j f h) g) y := by
  rw [evalNat_braceInsert, evalNat_braceInsert, evalNat_braceInsert, evalNat_braceInsert]
  dsimp only
  have hg_shift :
      evalNat g (fun l => braceStream j.val p (evalNat h (fun t => y (j.val + t))) y (i.val + l)) =
      evalNat g (fun l => y (i.val + p + l)) := by
    unfold evalNat
    congr 1
    funext l
    dsimp only
    rw [braceStream_of_gt j.val p _ y (by omega)]
    congr 1
    omega
  have hh_shift :
      evalNat h (fun t => braceStream (i.val + p) n (evalNat g (fun l => y (i.val + p + l))) y (j.val + t)) =
      evalNat h (fun t => y (j.val + t)) := by
    unfold evalNat
    congr 1
    funext t
    dsimp only
    have ht : t.val < p + 1 := t.isLt
    exact braceStream_of_lt (i.val + p) n _ y (by omega)
  rw [hg_shift, hh_shift]
  unfold evalNat
  congr 1
  funext r
  dsimp only
  by_cases hrj : r.val < j.val
  · rw [braceStream_of_lt i.val n _ _ (by omega), braceStream_of_lt j.val p _ y hrj,
      braceStream_of_lt j.val p _ _ hrj, braceStream_of_lt (i.val + p) n _ y (by omega)]
  · by_cases hrj_eq : r.val = j.val
    · rw [braceStream_of_lt i.val n _ _ (by omega), braceStream_of_eq j.val p _ y hrj_eq,
        braceStream_of_eq j.val p _ _ hrj_eq]
    · by_cases hri : r.val < i.val
      · rw [braceStream_of_lt i.val n _ _ hri, braceStream_of_gt j.val p _ y (by omega),
          braceStream_of_gt j.val p _ _ (by omega), braceStream_of_lt (i.val + p) n _ y (by omega)]
      · by_cases hri_eq : r.val = i.val
        · rw [braceStream_of_eq i.val n _ _ hri_eq,
            braceStream_of_gt j.val p _ _ (by omega),
            braceStream_of_eq (i.val + p) n _ y (by omega)]
        · rw [braceStream_of_gt i.val n _ _ (by omega),
            braceStream_of_gt j.val p _ y (by omega),
            braceStream_of_gt j.val p _ _ (by omega),
            braceStream_of_gt (i.val + p) n _ y (by omega)]
          congr 1
          omega

private theorem evalNat_braceInsert_gt {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (i l : Fin (m + 1)) (hil : i.val < l.val)
    (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) (y : ℕ → A) :
    evalNat (braceInsert R A (m + n) p ⟨l.val + n, by omega⟩ (braceInsert R A m n i f g) h) y =
      evalNat (braceInsert R A (m + p) n ⟨i.val, by omega⟩ (braceInsert R A m p l f h) g) y := by
  symm
  exact evalNat_braceInsert_lt m p n l i hil f h g y

/-- **Gerstenhaber Circle Product (`gerstenhaberCircle`):**
For `f ∈ C^{m+1}(R, A)` (shifted degree `m`) and `g ∈ C^{n+1}(R, A)` (shifted degree `n`),
`f ∘ g = ∑_{i : Fin (m + 1)} (-1)^{i * n} • (f ∘_i g) ∈ C^{m+n+1}(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Gerstenhaber circle composition `f ∘ g`. -/
def gerstenhaberCircle (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (m n : ℕ) :
    HochschildCochain R A (m + 1) →ₗ[R]
      HochschildCochain R A (n + 1) →ₗ[R]
      HochschildCochain R A (m + n + 1) :=
  ∑ i : Fin (m + 1), ((-1 : R) ^ (i.val * n)) • braceInsert R A m n i

/-- **All-Degree Gerstenhaber Graded Right Pre-Lie Theorem (`gerstenhaberCircle_preLie_evalNat`):**
For **every** `[CommRing R]`, **every** `[Ring A] [Algebra R A]`, and **all** shifted degrees
`m, n, p : ℕ`, the associator `assoc(f, g, h) := (f ∘ g) ∘ h - f ∘ (g ∘ h)` satisfies
`assoc(f, g, h) = (-1)^{n * p} • assoc(f, h, g)`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Gerstenhaber 1963 Theorem 1 (graded pre-Lie). -/
theorem gerstenhaberCircle_preLie_evalNat (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) (y : ℕ → A) :
    evalNat (gerstenhaberCircle R A (m + n) p (gerstenhaberCircle R A m n f g) h) y -
        evalNat (gerstenhaberCircle R A m (n + p) f (gerstenhaberCircle R A n p g h)) y =
      ((-1 : R) ^ (n * p)) •
        (evalNat (gerstenhaberCircle R A (m + p) n (gerstenhaberCircle R A m p f h) g) y -
          evalNat (gerstenhaberCircle R A m (p + n) f (gerstenhaberCircle R A p n h g)) y) := by
  have hexpand : ∀ (n' p' : ℕ) (u : HochschildCochain R A (n' + 1))
      (v : HochschildCochain R A (p' + 1)),
      evalNat (gerstenhaberCircle R A (m + n') p' (gerstenhaberCircle R A m n' f u) v) y -
        evalNat (gerstenhaberCircle R A m (n' + p') f (gerstenhaberCircle R A n' p' u v)) y =
      (∑ i : Fin (m + 1), ∑ j : Fin (m + 1),
          if hji : j.val < i.val then
            ((-1 : R) ^ (i.val * n' + j.val * p')) •
              evalNat (braceInsert R A (m + n') p' ⟨j.val, by omega⟩
                (braceInsert R A m n' i f u) v) y
          else 0) +
      (∑ i : Fin (m + 1), ∑ l : Fin (m + 1),
          if hil : i.val < l.val then
            ((-1 : R) ^ (i.val * n' + (l.val + n') * p')) •
              evalNat (braceInsert R A (m + n') p' ⟨l.val + n', by omega⟩
                (braceInsert R A m n' i f u) v) y
          else 0) := by
    intro n' p' u v
    unfold gerstenhaberCircle
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul,
      evalNat_sum, evalNat_smul, Finset.smul_sum, smul_smul]
    -- In the second double sum `f ∘ (u ∘ v)`, swap `k : Fin (n' + 1)` and `i : Fin (m + 1)`
    rw [Finset.sum_comm (f := fun (k : Fin (n' + 1)) (i : Fin (m + 1)) =>
      ((-1 : R) ^ (k.val * p') * (-1 : R) ^ (i.val * (n' + p'))) •
        evalNat (braceInsert R A m (n' + p') i f (braceInsert R A n' p' k u v)) y)]
    have hpart : ∀ i : Fin (m + 1),
        (∑ j : Fin (m + n' + 1),
            ((-1 : R) ^ (i.val * n') * (-1 : R) ^ (j.val * p')) •
              evalNat (braceInsert R A (m + n') p' j (braceInsert R A m n' i f u) v) y) =
        ((∑ j : Fin (m + 1),
            if hji : j.val < i.val then
              ((-1 : R) ^ (i.val * n' + j.val * p')) •
                evalNat (braceInsert R A (m + n') p' ⟨j.val, by omega⟩
                  (braceInsert R A m n' i f u) v) y
            else 0) +
          (∑ l : Fin (m + 1),
            if hil : i.val < l.val then
              ((-1 : R) ^ (i.val * n' + (l.val + n') * p')) •
                evalNat (braceInsert R A (m + n') p' ⟨l.val + n', by omega⟩
                  (braceInsert R A m n' i f u) v) y
            else 0)) +
        (∑ k : Fin (n' + 1),
            ((-1 : R) ^ (k.val * p') * (-1 : R) ^ (i.val * (n' + p'))) •
              evalNat (braceInsert R A m (n' + p') i f (braceInsert R A n' p' k u v)) y) := by
      intro i
      have hi_lt : i.val < m + 1 := i.isLt
      let G : ℕ → A := fun j =>
        if hj : j < m + n' + 1 then
          ((-1 : R) ^ (i.val * n' + j * p')) •
            evalNat (braceInsert R A (m + n') p' ⟨j, hj⟩ (braceInsert R A m n' i f u) v) y
        else 0
      have hLHS :
          (∑ j : Fin (m + n' + 1),
            ((-1 : R) ^ (i.val * n') * (-1 : R) ^ (j.val * p')) •
              evalNat (braceInsert R A (m + n') p' j (braceInsert R A m n' i f u) v) y) =
          ∑ j ∈ Finset.range (m + n' + 1), G j := by
        rw [← Fin.sum_univ_eq_sum_range]
        refine Finset.sum_congr rfl fun j _ => ?_
        dsimp only [G]
        rw [dif_pos j.isLt, ← pow_add]
      have hG_split :
          ∑ j ∈ Finset.range (m + n' + 1), G j =
            ((∑ j ∈ Finset.range i.val, G j) +
              (∑ k ∈ Finset.range (n' + 1), G (i.val + k))) +
            (∑ r ∈ Finset.range (m - i.val), G (i.val + (n' + 1) + r)) := by
        rw [show m + n' + 1 = (i.val + (n' + 1)) + (m - i.val) by omega,
          Finset.sum_range_add, Finset.sum_range_add]
      rw [hLHS, hG_split]
      have hPiece1 :
          (∑ j ∈ Finset.range i.val, G j) =
          ∑ j : Fin (m + 1),
            if hji : j.val < i.val then
              ((-1 : R) ^ (i.val * n' + j.val * p')) •
                evalNat (braceInsert R A (m + n') p' ⟨j.val, by omega⟩
                  (braceInsert R A m n' i f u) v) y
            else 0 := by
        let F1 : ℕ → A := fun j =>
          if hji : j < i.val then
            ((-1 : R) ^ (i.val * n' + j * p')) •
              evalNat (braceInsert R A (m + n') p' ⟨j, by omega⟩
                (braceInsert R A m n' i f u) v) y
          else 0
        have hF1 :
            (∑ j : Fin (m + 1),
              if hji : j.val < i.val then
                ((-1 : R) ^ (i.val * n' + j.val * p')) •
                  evalNat (braceInsert R A (m + n') p' ⟨j.val, by omega⟩
                    (braceInsert R A m n' i f u) v) y
              else 0) =
            ∑ j ∈ Finset.range (m + 1), F1 j :=
          Fin.sum_univ_eq_sum_range F1 (m + 1)
        have hr1 := Finset.sum_range_add F1 i.val (m + 1 - i.val)
        rw [show i.val + (m + 1 - i.val) = m + 1 by omega] at hr1
        rw [hF1, hr1]
        have htail : (∑ r ∈ Finset.range (m + 1 - i.val), F1 (i.val + r)) = 0 := by
          refine Finset.sum_eq_zero fun r _ => ?_
          dsimp only [F1]
          exact dif_neg (by omega)
        rw [htail, add_zero]
        refine Finset.sum_congr rfl fun j hj => ?_
        have hji : j < i.val := Finset.mem_range.mp hj
        dsimp only [G, F1]
        rw [dif_pos (by omega), dif_pos hji]
      have hPiece2 :
          (∑ k ∈ Finset.range (n' + 1), G (i.val + k)) =
          ∑ k : Fin (n' + 1),
            ((-1 : R) ^ (k.val * p') * (-1 : R) ^ (i.val * (n' + p'))) •
              evalNat (braceInsert R A m (n' + p') i f (braceInsert R A n' p' k u v)) y := by
        rw [← Fin.sum_univ_eq_sum_range (fun k => G (i.val + k)) (n' + 1)]
        refine Finset.sum_congr rfl fun k _ => ?_
        have hk_lt : k.val < n' + 1 := k.isLt
        dsimp only [G]
        rw [dif_pos (by omega), evalNat_braceInsert_nested m n' p' i k f u v y, ← pow_add]
        congr 2
        ring
      have hPiece3 :
          (∑ r ∈ Finset.range (m - i.val), G (i.val + (n' + 1) + r)) =
          ∑ l : Fin (m + 1),
            if hil : i.val < l.val then
              ((-1 : R) ^ (i.val * n' + (l.val + n') * p')) •
                evalNat (braceInsert R A (m + n') p' ⟨l.val + n', by omega⟩
                  (braceInsert R A m n' i f u) v) y
            else 0 := by
        let F3 : ℕ → A := fun l =>
          if hl : i.val < l ∧ l < m + 1 then
            ((-1 : R) ^ (i.val * n' + (l + n') * p')) •
              evalNat (braceInsert R A (m + n') p' ⟨l + n', by omega⟩
                (braceInsert R A m n' i f u) v) y
          else 0
        have hF3 :
            (∑ l : Fin (m + 1),
              if hil : i.val < l.val then
                ((-1 : R) ^ (i.val * n' + (l.val + n') * p')) •
                  evalNat (braceInsert R A (m + n') p' ⟨l.val + n', by omega⟩
                    (braceInsert R A m n' i f u) v) y
              else 0) =
            ∑ l ∈ Finset.range (m + 1), F3 l := by
          rw [← Fin.sum_univ_eq_sum_range F3 (m + 1)]
          refine Finset.sum_congr rfl fun l _ => ?_
          dsimp only [F3]
          by_cases hil : i.val < l.val
          · rw [dif_pos hil, dif_pos ⟨hil, l.isLt⟩]
          · rw [dif_neg hil, dif_neg (fun h => hil h.1)]
        have hr3 := Finset.sum_range_add F3 (i.val + 1) (m - i.val)
        rw [show (i.val + 1) + (m - i.val) = m + 1 by omega] at hr3
        rw [hF3, hr3]
        have hhead : (∑ l ∈ Finset.range (i.val + 1), F3 l) = 0 := by
          refine Finset.sum_eq_zero fun l hl => ?_
          have hle : l < i.val + 1 := Finset.mem_range.mp hl
          dsimp only [F3]
          exact dif_neg (by omega)
        rw [hhead, zero_add]
        refine Finset.sum_congr rfl fun r hr => ?_
        have hr_lt : r < m - i.val := Finset.mem_range.mp hr
        dsimp only [G, F3]
        rw [dif_pos (by omega), dif_pos ⟨by omega, by omega⟩]
        have hidx : i.val + (n' + 1) + r = i.val + 1 + r + n' := by omega
        have hfin : (⟨i.val + (n' + 1) + r, by omega⟩ : Fin (m + n' + 1)) =
            ⟨i.val + 1 + r + n', by omega⟩ := Fin.ext hidx
        rw [hfin, hidx]
      rw [hPiece1, hPiece2, hPiece3]
      abel
    simp_rw [hpart]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, add_sub_cancel_right]
  rw [hexpand n p g h, hexpand p n h g, smul_add]
  have hswap1 :
      (∑ i : Fin (m + 1), ∑ j : Fin (m + 1),
          if hji : j.val < i.val then
            ((-1 : R) ^ (i.val * n + j.val * p)) •
              evalNat (braceInsert R A (m + n) p ⟨j.val, by omega⟩
                (braceInsert R A m n i f g) h) y
          else 0) =
      ((-1 : R) ^ (n * p)) •
        (∑ l : Fin (m + 1), ∑ i : Fin (m + 1),
          if hli : l.val < i.val then
            ((-1 : R) ^ (l.val * p + (i.val + p) * n)) •
              evalNat (braceInsert R A (m + p) n ⟨i.val + p, by omega⟩
                (braceInsert R A m p l f h) g) y
          else 0) := by
    rw [Finset.sum_comm, Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hji : j.val < i.val
    · rw [dif_pos hji, dif_pos hji, smul_smul, ← pow_add,
        evalNat_braceInsert_lt m n p i j hji f g h y]
      have hexp : (-1 : R) ^ (n * p + (j.val * p + (i.val + p) * n)) =
          (-1 : R) ^ (i.val * n + j.val * p) := by
        rw [show n * p + (j.val * p + (i.val + p) * n) =
          (i.val * n + j.val * p) + 2 * (n * p) by ring,
          pow_add, show (-1 : R) ^ (2 * (n * p)) = 1 by rw [pow_mul]; norm_num, mul_one]
      rw [← hexp]
    · rw [dif_neg hji, dif_neg hji, smul_zero]
  have hswap2 :
      (∑ i : Fin (m + 1), ∑ l : Fin (m + 1),
          if hil : i.val < l.val then
            ((-1 : R) ^ (i.val * n + (l.val + n) * p)) •
              evalNat (braceInsert R A (m + n) p ⟨l.val + n, by omega⟩
                (braceInsert R A m n i f g) h) y
          else 0) =
      ((-1 : R) ^ (n * p)) •
        (∑ l : Fin (m + 1), ∑ i : Fin (m + 1),
          if hil : i.val < l.val then
            ((-1 : R) ^ (l.val * p + i.val * n)) •
              evalNat (braceInsert R A (m + p) n ⟨i.val, by omega⟩
                (braceInsert R A m p l f h) g) y
          else 0) := by
    rw [Finset.sum_comm, Finset.smul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hil : i.val < l.val
    · rw [dif_pos hil, dif_pos hil, smul_smul, ← pow_add,
        evalNat_braceInsert_gt m n p i l hil f g h y]
      congr 2
      ring
    · rw [dif_neg hil, dif_neg hil, smul_zero]
  rw [hswap1, hswap2]
  abel

/-- **Cochain-Level Gerstenhaber Graded Pre-Lie Identity (`gerstenhaberCircle_preLie`):**
`((f ∘ g) ∘ h) - f ∘ (g ∘ h) = (-1)^{n * p} • (((f ∘ h) ∘ g) - f ∘ (h ∘ g))` in
`C^{m+n+p+1}(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — cochain Gerstenhaber pre-Lie law. -/
theorem gerstenhaberCircle_preLie (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) :
    gerstenhaberCircle R A (m + n) p (gerstenhaberCircle R A m n f g) h -
        castCochain R A (by omega)
          (gerstenhaberCircle R A m (n + p) f (gerstenhaberCircle R A n p g h)) =
      ((-1 : R) ^ (n * p)) •
        (castCochain R A (by omega)
            (gerstenhaberCircle R A (m + p) n (gerstenhaberCircle R A m p f h) g) -
          castCochain R A (by omega)
            (gerstenhaberCircle R A m (p + n) f (gerstenhaberCircle R A p n h g))) := by
  apply cochain_ext_evalNat
  intro y
  simp only [evalNat_sub, evalNat_smul, evalNat_castCochain]
  exact gerstenhaberCircle_preLie_evalNat R A m n p f g h y

/-- **Gerstenhaber Graded Lie Bracket (`gerstenhaberBracket`):**
For `f ∈ C^{m+1}(R, A)` (shifted degree `m`) and `g ∈ C^{n+1}(R, A)` (shifted degree `n`),
`[f, g]_G = f ∘ g - (-1)^{m * n} • (g ∘ f) ∈ C^{m+n+1}(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Gerstenhaber bracket `[f, g]_G`. -/
def gerstenhaberBracket (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (m n : ℕ) :
    HochschildCochain R A (m + 1) →ₗ[R]
      HochschildCochain R A (n + 1) →ₗ[R]
      HochschildCochain R A (m + n + 1) where
  toFun f :=
    { toFun := fun g =>
        gerstenhaberCircle R A m n f g -
          ((-1 : R) ^ (m * n)) •
            castCochain R A (by omega) (gerstenhaberCircle R A n m g f)
      map_add' := fun g1 g2 => by
        simp only [map_add, LinearMap.add_apply, smul_add]
        abel
      map_smul' := fun r g => by
        simp only [map_smul, LinearMap.smul_apply, RingHom.id_apply, smul_sub]
        rw [smul_comm] }
  map_add' f1 f2 := by
    ext g x
    simp only [map_add, LinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk,
      MultilinearMap.sub_apply, MultilinearMap.add_apply, MultilinearMap.smul_apply, smul_add]
    abel
  map_smul' r f := by
    ext g x
    simp only [map_smul, LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk,
      MultilinearMap.sub_apply, MultilinearMap.smul_apply, RingHom.id_apply]
    rw [smul_sub, smul_comm]

@[simp] theorem evalNat_gerstenhaberBracket {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (y : ℕ → A) :
    evalNat (gerstenhaberBracket R A m n f g) y =
      evalNat (gerstenhaberCircle R A m n f g) y -
        ((-1 : R) ^ (m * n)) • evalNat (gerstenhaberCircle R A n m g f) y :=
  rfl

private theorem neg_one_pow_even_mul {R : Type*} [CommRing R] (k : ℕ) :
    (-1 : R) ^ (2 * k) = 1 := by
  rw [pow_mul]
  norm_num

/-- **Graded Skew-Symmetry of the Gerstenhaber Bracket (`gerstenhaberBracket_swap`):**
`[f, g]_G = -(-1)^{m * n} • [g, f]_G` for all `m, n : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — graded skew-symmetry of `[f, g]_G`. -/
theorem gerstenhaberBracket_swap (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1)) :
    gerstenhaberBracket R A m n f g =
      -((-1 : R) ^ (m * n)) •
        castCochain R A (by omega) (gerstenhaberBracket R A n m g f) := by
  apply cochain_ext_evalNat
  intro y
  simp only [evalNat_gerstenhaberBracket, evalNat_smul, evalNat_castCochain,
    smul_sub, smul_smul, neg_mul, ← pow_add, neg_smul, sub_neg_eq_add]
  have hpow : (-1 : R) ^ (m * n + n * m) = 1 := by
    rw [show m * n + n * m = 2 * (m * n) by ring]
    exact neg_one_pow_even_mul (m * n)
  rw [hpow, one_smul]
  abel

/-- **Graded Jacobi Identity for the Gerstenhaber Bracket (`gerstenhaberBracket_jacobi`):**
For **every** `[CommRing R]`, **every** `[Ring A] [Algebra R A]`, and **all** `m, n, p : ℕ`,
`(-1)^{m p} [[f, g]_G, h]_G + (-1)^{n m} [[g, h]_G, f]_G + (-1)^{p n} [[h, f]_G, g]_G = 0`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Gerstenhaber 1963 graded Jacobi identity. -/
theorem gerstenhaberBracket_jacobi (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1))
    (h : HochschildCochain R A (p + 1)) :
    ((-1 : R) ^ (m * p)) •
        gerstenhaberBracket R A (m + n) p (gerstenhaberBracket R A m n f g) h +
      ((-1 : R) ^ (n * m)) •
        castCochain R A (by omega)
          (gerstenhaberBracket R A (n + p) m (gerstenhaberBracket R A n p g h) f) +
      ((-1 : R) ^ (p * n)) •
        castCochain R A (by omega)
          (gerstenhaberBracket R A (p + m) n (gerstenhaberBracket R A p m h f) g) = 0 := by
  apply cochain_ext_evalNat
  intro y
  have hcast_circle_left : ∀ {a a' b : ℕ} (hc : a + 1 = a' + 1)
      (u : HochschildCochain R A (a + 1)) (v : HochschildCochain R A (b + 1)),
      evalNat (gerstenhaberCircle R A a' b (castCochain R A hc u) v) y =
        evalNat (gerstenhaberCircle R A a b u v) y := by
    intro a a' b hc u v
    have ha : a = a' := by omega
    subst ha
    have hid : castCochain R A hc u = u := by apply cochain_ext_evalNat; intro _; rfl
    rw [hid]
  have hcast_circle_right : ∀ {a b b' : ℕ} (hc : b + 1 = b' + 1)
      (u : HochschildCochain R A (a + 1)) (v : HochschildCochain R A (b + 1)),
      evalNat (gerstenhaberCircle R A a b' u (castCochain R A hc v)) y =
        evalNat (gerstenhaberCircle R A a b u v) y := by
    intro a b b' hc u v
    have hb : b = b' := by omega
    subst hb
    have hid : castCochain R A hc v = v := by apply cochain_ext_evalNat; intro _; rfl
    rw [hid]
  simp only [evalNat_add, evalNat_smul, evalNat_castCochain, evalNat_gerstenhaberBracket,
    evalNat_zero]
  simp only [gerstenhaberBracket, LinearMap.coe_mk, AddHom.coe_mk, map_sub, map_smul,
    LinearMap.sub_apply, LinearMap.smul_apply, evalNat_sub, evalNat_smul,
    hcast_circle_left, hcast_circle_right]
  set A_fgh := evalNat (gerstenhaberCircle R A (m + n) p (gerstenhaberCircle R A m n f g) h) y
  set B_fgh := evalNat (gerstenhaberCircle R A m (n + p) f (gerstenhaberCircle R A n p g h)) y
  set A_fhg := evalNat (gerstenhaberCircle R A (m + p) n (gerstenhaberCircle R A m p f h) g) y
  set B_fhg := evalNat (gerstenhaberCircle R A m (p + n) f (gerstenhaberCircle R A p n h g)) y
  set A_ghf := evalNat (gerstenhaberCircle R A (n + p) m (gerstenhaberCircle R A n p g h) f) y
  set B_ghf := evalNat (gerstenhaberCircle R A n (p + m) g (gerstenhaberCircle R A p m h f)) y
  set A_gfh := evalNat (gerstenhaberCircle R A (n + m) p (gerstenhaberCircle R A n m g f) h) y
  set B_gfh := evalNat (gerstenhaberCircle R A n (m + p) g (gerstenhaberCircle R A m p f h)) y
  set A_hfg := evalNat (gerstenhaberCircle R A (p + m) n (gerstenhaberCircle R A p m h f) g) y
  set B_hfg := evalNat (gerstenhaberCircle R A p (m + n) h (gerstenhaberCircle R A m n f g)) y
  set A_hgf := evalNat (gerstenhaberCircle R A (p + n) m (gerstenhaberCircle R A p n h g) f) y
  set B_hgf := evalNat (gerstenhaberCircle R A p (n + m) h (gerstenhaberCircle R A n m g f)) y
  have hPL1 : A_fgh - B_fgh = ((-1 : R) ^ (n * p)) • (A_fhg - B_fhg) :=
    gerstenhaberCircle_preLie_evalNat R A m n p f g h y
  have hPL2 : A_ghf - B_ghf = ((-1 : R) ^ (p * m)) • (A_gfh - B_gfh) :=
    gerstenhaberCircle_preLie_evalNat R A n p m g h f y
  have hPL3 : A_hfg - B_hfg = ((-1 : R) ^ (m * n)) • (A_hgf - B_hgf) :=
    gerstenhaberCircle_preLie_evalNat R A p m n h f g y
  simp only [smul_sub, smul_smul, ← pow_add]
  -- Normalize exponents modulo `2`
  have he1 : (-1 : R) ^ (n * m + (n + p) * m) = (-1 : R) ^ (m * p) := by
    rw [show n * m + (n + p) * m = m * p + 2 * (n * m) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he2 : (-1 : R) ^ (n * m + ((n + p) * m + n * p)) = (-1 : R) ^ (m * p + n * p) := by
    rw [show n * m + ((n + p) * m + n * p) = (m * p + n * p) + 2 * (n * m) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he3 : (-1 : R) ^ (p * n + p * m) = (-1 : R) ^ (m * p + n * p) := by
    congr 1; ring
  have he4 : (-1 : R) ^ (p * n + (p + m) * n) = (-1 : R) ^ (n * m) := by
    rw [show p * n + (p + m) * n = n * m + 2 * (p * n) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he5 : (-1 : R) ^ (p * n + ((p + m) * n + p * m)) = (-1 : R) ^ (n * m + p * m) := by
    rw [show p * n + ((p + m) * n + p * m) = (n * m + p * m) + 2 * (p * n) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he6 : (-1 : R) ^ (m * p + m * n) = (-1 : R) ^ (n * m + p * m) := by
    congr 1; ring
  have he7 : (-1 : R) ^ (m * p + (m + n) * p) = (-1 : R) ^ (p * n) := by
    rw [show m * p + (m + n) * p = p * n + 2 * (m * p) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he8 : (-1 : R) ^ (m * p + ((m + n) * p + m * n)) = (-1 : R) ^ (p * n + m * n) := by
    rw [show m * p + ((m + n) * p + m * n) = (p * n + m * n) + 2 * (m * p) by ring, pow_add,
      neg_one_pow_even_mul, mul_one]
  have he9 : (-1 : R) ^ (n * m + n * p) = (-1 : R) ^ (p * n + m * n) := by
    congr 1; ring
  rw [he1, he2, he3, he4, he5, he6, he7, he8, he9]
  have hgroup :
      (((-1 : R) ^ (m * p) • A_fgh - (-1 : R) ^ (n * m + p * m) • A_gfh) -
        ((-1 : R) ^ (p * n) • B_hfg - (-1 : R) ^ (p * n + m * n) • B_hgf)) +
      (((-1 : R) ^ (n * m) • A_ghf - (-1 : R) ^ (p * n + m * n) • A_hgf) -
        ((-1 : R) ^ (m * p) • B_fgh - (-1 : R) ^ (m * p + n * p) • B_fhg)) +
      (((-1 : R) ^ (p * n) • A_hfg - (-1 : R) ^ (m * p + n * p) • A_fhg) -
        ((-1 : R) ^ (n * m) • B_ghf - (-1 : R) ^ (n * m + p * m) • B_gfh)) =
      ((-1 : R) ^ (m * p) • (A_fgh - B_fgh) - (-1 : R) ^ (m * p + n * p) • (A_fhg - B_fhg)) +
      ((-1 : R) ^ (n * m) • (A_ghf - B_ghf) - (-1 : R) ^ (n * m + p * m) • (A_gfh - B_gfh)) +
      ((-1 : R) ^ (p * n) • (A_hfg - B_hfg) - (-1 : R) ^ (p * n + m * n) • (A_hgf - B_hgf)) := by
    simp only [smul_sub]
    abel
  rw [hgroup, hPL1, hPL2, hPL3, smul_smul, smul_smul, smul_smul,
    ← pow_add, ← pow_add, ← pow_add, sub_self, sub_self, sub_self, add_zero, add_zero]

/-! ### Multiplication 2-Cochain `μ`, Maurer–Cartan `μ ∘ μ = 0`, `δ = -[·, μ]_G`, & Cartan Formula -/

/-- Canonical multiplication `2`-cochain `μ ∈ C^2(R, A)` given by `μ(x_0, x_1) = x_0 * x_1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — multiplication `2`-cochain `μ`. -/
def mulCochain (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildCochain R A 2 where
  toFun x := x 0 * x 1
  map_update_add' x m u v := by
    rcases m with ⟨_ | _ | m, hm⟩
    · simp [add_mul]
    · simp [mul_add]
    · omega
  map_update_smul' x m r u := by
    rcases m with ⟨_ | _ | m, hm⟩
    · simp
    · simp
    · omega

@[simp] theorem evalNat_mulCochain {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (y : ℕ → A) : evalNat (mulCochain R A) y = y 0 * y 1 :=
  rfl

/-- **Maurer–Cartan Associativity Theorem (`mulCochain_circle_self_eq_zero`):**
Associativity of `A` is equivalent to `μ ∘ μ = 0` in `C^3(R, A)` (valid in every characteristic,
including `char 2` without dividing `[μ, μ]_G = 2(μ ∘ μ)` by `2`!).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `μ ∘ μ = 0` for associative rings. -/
theorem mulCochain_circle_self_eq_zero (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    gerstenhaberCircle R A 1 1 (mulCochain R A) (mulCochain R A) = 0 := by
  apply cochain_ext_evalNat
  intro y
  unfold gerstenhaberCircle
  rw [Fin.sum_univ_two]
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one,
    Nat.zero_mul, Nat.one_mul, pow_zero, pow_one, one_smul, neg_one_smul,
    evalNat_add, evalNat_neg, evalNat_zero, evalNat_braceInsert]
  have h0 : evalNat (mulCochain R A)
      (braceStream 0 1 (evalNat (mulCochain R A) (fun l => y (0 + l))) y) =
      (y 0 * y 1) * y 2 := by
    rw [evalNat_mulCochain, braceStream_of_eq 0 1 _ y rfl, braceStream_of_gt 0 1 _ y (by omega),
      evalNat_mulCochain]
  have h1 : evalNat (mulCochain R A)
      (braceStream 1 1 (evalNat (mulCochain R A) (fun l => y (1 + l))) y) =
      y 0 * (y 1 * y 2) := by
    rw [evalNat_mulCochain, braceStream_of_lt 1 1 _ y (by omega), braceStream_of_eq 1 1 _ y rfl,
      evalNat_mulCochain]
  rw [h0, h1, mul_assoc, add_neg_cancel]

/-- **Hochschild Coboundary as Inner Gerstenhaber Derivation (`hochschildCoboundary_eq_neg_bracket_mul`):**
For every `m : ℕ` and `f ∈ C^{m+1}(R, A)`, `δ^{m+1}(f) = -[f, μ]_G`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `δ^{m+1}(f) = -[f, μ]_G`. -/
theorem hochschildCoboundary_eq_neg_bracket_mul (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m : ℕ) (f : HochschildCochain R A (m + 1)) :
    hochschildCoboundary R A (m + 1) f =
      -gerstenhaberBracket R A m 1 f (mulCochain R A) := by
  apply cochain_ext_evalNat
  intro y
  rw [evalNat_neg, evalNat_gerstenhaberBracket]
  unfold gerstenhaberCircle
  rw [Fin.sum_univ_two]
  simp only [LinearMap.sum_apply, LinearMap.add_apply, LinearMap.smul_apply,
    Fin.val_zero, Fin.val_one, Nat.zero_mul, Nat.one_mul, Nat.mul_one,
    pow_zero, one_smul, evalNat_sum, evalNat_add, evalNat_smul]
  have hμ0 : evalNat (braceInsert R A 1 m 0 (mulCochain R A) f) y =
      evalNat f y * y (m + 1) := by
    rw [evalNat_braceInsert, evalNat_mulCochain]
    dsimp only [Fin.val_zero]
    rw [braceStream_of_eq 0 m _ y rfl, braceStream_of_gt 0 m _ y (by omega)]
    have hshift : (fun l => y (0 + l)) = y := by funext l; rw [Nat.zero_add]
    have hidx : 1 + m = m + 1 := by omega
    rw [hshift, hidx]
  have hμ1 : evalNat (braceInsert R A 1 m 1 (mulCochain R A) f) y =
      y 0 * evalNat f (fun l => y (l + 1)) := by
    rw [evalNat_braceInsert, evalNat_mulCochain]
    dsimp only [Fin.val_one]
    rw [braceStream_of_lt 1 m _ y (by omega), braceStream_of_eq 1 m _ y rfl]
    congr 2
    funext l
    (try dsimp only)
    congr 1
    omega
  rw [hμ0, hμ1]
  have hfμ : ∀ k : Fin (m + 1),
      evalNat (braceInsert R A m 1 k f (mulCochain R A)) y =
        evalNat (hochschildCoface R A (m + 1) k.succ.castSucc f) y := by
    intro k
    have hk_lt : k.val < m + 1 := k.isLt
    rw [evalNat_coface_inner (m + 1) k.succ.castSucc
      (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega)
      (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega),
      evalNat_braceInsert, evalNat_mulCochain]
    have hks : k.succ.castSucc.val - 1 = k.val := by
      dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega
    rw [hks]
    rfl
  simp_rw [hfμ]
  unfold hochschildCoboundary
  rw [Fin.sum_univ_castSucc (n := m + 2), Fin.sum_univ_succ (n := m + 1)]
  simp only [LinearMap.add_apply, LinearMap.sum_apply, LinearMap.smul_apply,
    evalNat_add, evalNat_sum, evalNat_smul, Fin.castSucc_zero, Fin.val_zero, Fin.val_succ,
    Fin.coe_castSucc, Fin.val_last, pow_zero, one_smul]
  rw [evalNat_coface_zero (m + 1) 0 rfl f y,
    evalNat_coface_last (m + 1) (Fin.last (m + 2)) (by simp) f y]
  have h2m : ((-1 : R) ^ m) • (((-1 : R) ^ m) • (y 0 * evalNat f (fun t => y (t + 1)))) =
      y 0 * evalNat f (fun t => y (t + 1)) := by
    rw [smul_smul, ← pow_add, show m + m = 2 * m by omega, neg_one_pow_even_mul, one_smul]
  have hm2 : (-1 : R) ^ (m + 1 + 1) = (-1 : R) ^ m := by
    rw [show m + 1 + 1 = m + 2 * 1 by omega, pow_add, neg_one_pow_even_mul, mul_one]
  have hsum_neg :
      -(∑ x : Fin (m + 1), ((-1 : R) ^ x.val) •
        evalNat (hochschildCoface R A (m + 1) x.succ.castSucc f) y) =
      ∑ x : Fin (m + 1), ((-1 : R) ^ (x.val + 1)) •
        evalNat (hochschildCoface R A (m + 1) x.succ.castSucc f) y := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [pow_succ, mul_neg, mul_one, neg_smul]
  rw [smul_add, h2m, hm2, sub_eq_add_neg, neg_add_rev, neg_neg, hsum_neg]
  abel

private theorem evalNat_gerstenhaberBracket_cast_left {R A : Type*}
    [CommRing R] [Ring A] [Algebra R A]
    {a a' b : ℕ} (ha : a = a') (hc : a + 1 = a' + 1)
    (u : HochschildCochain R A (a + 1)) (v : HochschildCochain R A (b + 1)) (y : ℕ → A) :
    evalNat (gerstenhaberBracket R A a' b (castCochain R A hc u) v) y =
      evalNat (gerstenhaberBracket R A a b u v) y := by
  subst ha
  have hid : castCochain R A hc u = u := by apply cochain_ext_evalNat; intro _; rfl
  rw [hid]

/-- **DG-Lie Derivation Law (`hochschildCoboundary_gerstenhaberBracket`):**
For **every** `[CommRing R]`, **every** `[Ring A] [Algebra R A]`, and **all** `m, n : ℕ`,
`δ([f, g]_G) = [f, δ g]_G + (-1)^n • [δ f, g]_G` (proved directly from `gerstenhaberBracket_jacobi`
and `δ = -[·, μ]_G`, with zero `1/2` division)!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `δ([f, g]_G) = [f, δ g]_G + (-1)^n [δ f, g]_G`. -/
theorem hochschildCoboundary_gerstenhaberBracket (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (f : HochschildCochain R A (m + 1)) (g : HochschildCochain R A (n + 1)) :
    hochschildCoboundary R A (m + n + 1) (gerstenhaberBracket R A m n f g) =
      gerstenhaberBracket R A m (n + 1) f (hochschildCoboundary R A (n + 1) g) +
        ((-1 : R) ^ n) •
          castCochain R A (by omega)
            (gerstenhaberBracket R A (m + 1) n (hochschildCoboundary R A (m + 1) f) g) := by
  apply cochain_ext_evalNat
  intro y
  have hjac := congrArg (fun φ => evalNat φ y)
    (gerstenhaberBracket_jacobi R A m n 1 f g (mulCochain R A))
  simp only [evalNat_add, evalNat_smul, evalNat_castCochain, evalNat_zero,
    Nat.mul_one, Nat.one_mul] at hjac
  have hfg : gerstenhaberBracket R A (m + n) 1 (gerstenhaberBracket R A m n f g) (mulCochain R A) =
      -hochschildCoboundary R A (m + n + 1) (gerstenhaberBracket R A m n f g) := by
    rw [hochschildCoboundary_eq_neg_bracket_mul, neg_neg]
  have hg : gerstenhaberBracket R A n 1 g (mulCochain R A) =
      -hochschildCoboundary R A (n + 1) g := by
    rw [hochschildCoboundary_eq_neg_bracket_mul, neg_neg]
  have hμfg_eq :
      evalNat (gerstenhaberBracket R A (1 + m) n
        (gerstenhaberBracket R A 1 m (mulCochain R A) f) g) y =
      ((-1 : R) ^ m) •
        evalNat (gerstenhaberBracket R A (m + 1) n (hochschildCoboundary R A (m + 1) f) g) y := by
    have hsub : gerstenhaberBracket R A 1 m (mulCochain R A) f =
        ((-1 : R) ^ m) • castCochain R A (by omega) (hochschildCoboundary R A (m + 1) f) := by
      apply cochain_ext_evalNat
      intro z
      rw [evalNat_smul, evalNat_castCochain]
      have hsw := congrArg (fun φ => evalNat φ z)
        (gerstenhaberBracket_swap R A 1 m (mulCochain R A) f)
      simp only [evalNat_smul, evalNat_castCochain, Nat.one_mul] at hsw
      have hdf := congrArg (fun φ => evalNat φ z)
        (hochschildCoboundary_eq_neg_bracket_mul R A m f)
      simp only [evalNat_neg] at hdf
      rw [hsw, neg_smul, ← smul_neg, ← hdf]
    rw [hsub, map_smul, LinearMap.smul_apply, evalNat_smul,
      evalNat_gerstenhaberBracket_cast_left (by omega : m + 1 = 1 + m) _
        (hochschildCoboundary R A (m + 1) f) g y]
  have hg_f :
      evalNat (gerstenhaberBracket R A (n + 1) m
        (gerstenhaberBracket R A n 1 g (mulCochain R A)) f) y =
      ((-1 : R) ^ ((n + 1) * m)) •
        evalNat (gerstenhaberBracket R A m (n + 1) f (hochschildCoboundary R A (n + 1) g)) y := by
    rw [hg, map_neg, LinearMap.neg_apply, evalNat_neg]
    have hsw := congrArg (fun φ => evalNat φ y)
      (gerstenhaberBracket_swap R A (n + 1) m (hochschildCoboundary R A (n + 1) g) f)
    simp only [evalNat_smul, evalNat_castCochain] at hsw
    rw [hsw, neg_smul, neg_neg]
  rw [hfg, hg_f, hμfg_eq] at hjac
  simp only [evalNat_neg, smul_neg, smul_smul, ← pow_add] at hjac
  have hmul := congrArg (((-1 : R) ^ m) • ·) hjac
  simp only [smul_add, smul_neg, smul_zero, smul_smul, ← pow_add] at hmul
  have hp1 : (-1 : R) ^ (m + m) = 1 := by
    rw [show m + m = 2 * m by omega, neg_one_pow_even_mul]
  have hp2 : (-1 : R) ^ (m + (n * m + (n + 1) * m)) = 1 := by
    rw [show m + (n * m + (n + 1) * m) = 2 * ((n + 1) * m) by ring, neg_one_pow_even_mul]
  have hp3 : (-1 : R) ^ (m + (n + m)) = (-1 : R) ^ n := by
    rw [show m + (n + m) = n + 2 * m by ring, pow_add, neg_one_pow_even_mul, mul_one]
  rw [hp1, hp2, hp3, one_smul, one_smul] at hmul
  simp only [evalNat_add, evalNat_smul]
  have hlin : ∀ u v w : A, -u + v + w = 0 → u = v + w := by
    intro u v w h
    calc
      u = u + (-u + v + w) := by rw [h, add_zero]
      _ = v + w := by abel
  exact hlin _ _ _ hmul

/-! ### Degree-0 Constant Cochains & Cartan's Homotopy Formula for Inner `B^1` Coboundaries -/

/-- Constant `0`-cochain `f_a ∈ C^0(R, A)` taking value `a : A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — constant `0`-cochain `f_a`. -/
def constZeroCochain (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (a : A) :
    HochschildCochain R A 0 where
  toFun _ := a
  map_update_add' _ m := Fin.elim0 m
  map_update_smul' _ m := Fin.elim0 m

private def insertConstTuple {A : Type*} (n : ℕ) (a : A) (k : Fin (n + 1)) (x : Fin n → A) :
    Fin (n + 1) → A :=
  fun r =>
    if hr : r.val < k.val then x ⟨r.val, by omega⟩
    else if hreq : r.val = k.val then a
    else x ⟨r.val - 1, by have := r.isLt; omega⟩

private theorem insertConstTuple_update_lt {A : Type*} (n : ℕ)
    [DecidableEq (Fin n)] [DecidableEq (Fin (n + 1))]
    (a : A) (k : Fin (n + 1)) (x : Fin n → A) (m : Fin n) (hm : m.val < k.val) (u : A) :
    insertConstTuple n a k (Function.update x m u) =
      Function.update (insertConstTuple n a k x) ⟨m.val, by omega⟩ u := by
  funext r
  have hr : r.val < n + 1 := r.isLt
  have hk : k.val < n + 1 := k.isLt
  simp only [insertConstTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem insertConstTuple_update_ge {A : Type*} (n : ℕ)
    [DecidableEq (Fin n)] [DecidableEq (Fin (n + 1))]
    (a : A) (k : Fin (n + 1)) (x : Fin n → A) (m : Fin n) (hm : k.val ≤ m.val) (u : A) :
    insertConstTuple n a k (Function.update x m u) =
      Function.update (insertConstTuple n a k x) ⟨m.val + 1, by omega⟩ u := by
  funext r
  have hr : r.val < n + 1 := r.isLt
  have hm_lt : m.val < n := m.isLt
  simp only [insertConstTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

/-- `k`-th slot contraction `ι_{a, k} : C^{n+1}(R, A) →ₗ[R] C^n(R, A)` inserting `a : A` into slot `k`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — slot contraction by `a ∈ A`. -/
def contractZeroAt (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (a : A) (k : Fin (n + 1)) :
    HochschildCochain R A (n + 1) →ₗ[R] HochschildCochain R A n where
  toFun g :=
    { toFun := fun x => g (insertConstTuple n a k x)
      map_update_add' := fun x m u v => by
        by_cases hm : m.val < k.val
        · rw [insertConstTuple_update_lt n a k x m hm (u + v),
            insertConstTuple_update_lt n a k x m hm u,
            insertConstTuple_update_lt n a k x m hm v, g.map_update_add]
        · have hge : k.val ≤ m.val := by omega
          rw [insertConstTuple_update_ge n a k x m hge (u + v),
            insertConstTuple_update_ge n a k x m hge u,
            insertConstTuple_update_ge n a k x m hge v, g.map_update_add]
      map_update_smul' := fun x m r u => by
        by_cases hm : m.val < k.val
        · rw [insertConstTuple_update_lt n a k x m hm (r • u),
            insertConstTuple_update_lt n a k x m hm u, g.map_update_smul]
        · have hge : k.val ≤ m.val := by omega
          rw [insertConstTuple_update_ge n a k x m hge (r • u),
            insertConstTuple_update_ge n a k x m hge u, g.map_update_smul] }
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

/-- Alternating degree-`(-1)` Cartan contraction `ι_a : C^{n+1}(R, A) →ₗ[R] C^n(R, A)`,
`(ι_a g)(x_0, …, x_{n-1}) = ∑_{k=0}^n (-1)^k g(x_0, …, x_{k-1}, a, x_k, …, x_{n-1})`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Cartan contraction `ι_a`. -/
def contractZero (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) (a : A) :
    HochschildCochain R A (n + 1) →ₗ[R] HochschildCochain R A n :=
  ∑ k : Fin (n + 1), ((-1 : R) ^ k.val) • contractZeroAt R A n a k

private def insertStream {A : Type*} (k : ℕ) (a : A) (y : ℕ → A) : ℕ → A :=
  fun r =>
    if r < k then y r
    else if r = k then a
    else y (r - 1)

private theorem insertStream_of_lt {A : Type*} (k : ℕ) (a : A) (y : ℕ → A)
    {r : ℕ} (hr : r < k) : insertStream k a y r = y r := by
  dsimp only [insertStream]; rw [if_pos hr]

private theorem insertStream_of_eq {A : Type*} (k : ℕ) (a : A) (y : ℕ → A)
    {r : ℕ} (hr : r = k) : insertStream k a y r = a := by
  dsimp only [insertStream]; rw [if_neg (by omega), if_pos hr]

private theorem insertStream_of_gt {A : Type*} (k : ℕ) (a : A) (y : ℕ → A)
    {r : ℕ} (hr : k < r) : insertStream k a y r = y (r - 1) := by
  dsimp only [insertStream]; rw [if_neg (by omega), if_neg (by omega)]

private theorem evalNat_contractZeroAt {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (a : A) (k : Fin (n + 1)) (g : HochschildCochain R A (n + 1)) (y : ℕ → A) :
    evalNat (contractZeroAt R A n a k g) y = evalNat g (insertStream k.val a y) := by
  unfold evalNat contractZeroAt
  dsimp only [LinearMap.coe_mk, AddHom.coe_mk, MultilinearMap.coe_mk]
  rfl

/-- **Cartan's Homotopy Formula on Hochschild Cochains (`cartan_homotopy_cochain`):**
For **every** `[CommRing R]`, **every** `[Ring A] [Algebra R A]`, every `n : ℕ`, `a : A`, and
`g ∈ C^{n+1}(R, A)`,
`δ^n(ι_a g) + ι_a(δ^{n+1} g) = -[δ^0 f_a, g]_G`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — Cartan magic formula `[L_a, g] = (δ ι_a + ι_a δ) g`. -/
theorem cartan_homotopy_cochain (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (a : A) (g : HochschildCochain R A (n + 1)) :
    hochschildCoboundary R A n (contractZero R A n a g) +
        contractZero R A (n + 1) a (hochschildCoboundary R A (n + 1) g) =
      castCochain R A (by omega)
        (-gerstenhaberBracket R A 0 n (hochschildCoboundary R A 0 (constZeroCochain R A a)) g) := by
  apply cochain_ext_evalNat
  intro y
  rw [evalNat_castCochain]
  -- Evaluate RHS `-[δ^0 f_a, g]_G`
  have hd0 : ∀ z : ℕ → A,
      evalNat (hochschildCoboundary R A 0 (constZeroCochain R A a)) z = z 0 * a - a * z 0 := by
    intro z
    unfold hochschildCoboundary
    rw [Fin.sum_univ_two]
    simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one,
      pow_zero, pow_one, one_smul, neg_one_smul, evalNat_add, evalNat_neg]
    rw [evalNat_coface_zero 0 0 rfl _ z, evalNat_coface_last 0 1 rfl _ z]
    change z 0 * a + -(a * z 0) = z 0 * a - a * z 0
    abel
  have hRHS :
      evalNat (-gerstenhaberBracket R A 0 n
        (hochschildCoboundary R A 0 (constZeroCochain R A a)) g) y =
      (a * evalNat g y - evalNat g y * a) +
        ∑ m : Fin (n + 1),
          (evalNat g (braceStream m.val 0 (y m.val * a) y) -
            evalNat g (braceStream m.val 0 (a * y m.val) y)) := by
    rw [evalNat_neg, evalNat_gerstenhaberBracket]
    simp only [Nat.zero_mul, pow_zero, one_smul]
    unfold gerstenhaberCircle
    rw [Fin.sum_univ_one]
    simp only [LinearMap.sum_apply, Fin.val_zero, Nat.zero_mul, Nat.mul_zero,
      pow_zero, one_smul, evalNat_sum, evalNat_braceInsert]
    have h0 : evalNat (hochschildCoboundary R A 0 (constZeroCochain R A a))
        (braceStream 0 n (evalNat g (fun l => y (0 + l))) y) =
        evalNat g y * a - a * evalNat g y := by
      rw [hd0, braceStream_of_eq 0 n _ y rfl]
      have hsh : (fun l => y (0 + l)) = y := by funext l; rw [Nat.zero_add]
      rw [hsh]
    rw [h0]
    have h1 : ∀ m : Fin (n + 1),
        evalNat g (braceStream m.val 0
          (evalNat (hochschildCoboundary R A 0 (constZeroCochain R A a))
            (fun l => y (m.val + l))) y) =
        evalNat g (braceStream m.val 0 (y m.val * a) y) -
          evalNat g (braceStream m.val 0 (a * y m.val) y) := by
      intro m
      rw [hd0]
      simp only [Nat.add_zero]
      unfold evalNat
      have hu1 : (fun k : Fin (n + 1) => (braceStream m.val 0 (y m.val * a - a * y m.val) y) k.val) =
          Function.update (fun k : Fin (n + 1) => (braceStream m.val 0 0 y) k.val) m
            (y m.val * a + -(a * y m.val)) := by
        funext k; simp only [braceStream, Function.update_apply, Fin.ext_iff]
        split_ifs <;> first | omega | abel
      have hu2 : (fun k : Fin (n + 1) => (braceStream m.val 0 (y m.val * a) y) k.val) =
          Function.update (fun k : Fin (n + 1) => (braceStream m.val 0 0 y) k.val) m (y m.val * a) := by
        funext k; simp only [braceStream, Function.update_apply, Fin.ext_iff]
        split_ifs <;> first | rfl | omega
      have hu3 : (fun k : Fin (n + 1) => (braceStream m.val 0 (a * y m.val) y) k.val) =
          Function.update (fun k : Fin (n + 1) => (braceStream m.val 0 0 y) k.val) m (a * y m.val) := by
        funext k; simp only [braceStream, Function.update_apply, Fin.ext_iff]
        split_ifs <;> first | rfl | omega
      have hu3_neg : Function.update (fun k : Fin (n + 1) => (braceStream m.val 0 0 y) k.val) m
            (-(a * y m.val)) =
          Function.update (fun k : Fin (n + 1) => (braceStream m.val 0 0 y) k.val) m
            ((-1 : R) • (a * y m.val)) := by
        rw [neg_one_smul]
      rw [hu1, g.map_update_add, hu3_neg, g.map_update_smul, neg_one_smul, ← hu2, ← hu3,
        sub_eq_add_neg]
    simp_rw [h1]
    abel
  rw [hRHS, evalNat_add]
  have hLHS1 :
      evalNat (hochschildCoboundary R A n (contractZero R A n a g)) y =
      ∑ i : Fin (n + 2), ((-1 : R) ^ i.val) •
        evalNat (hochschildCoface R A n i
          (∑ k : Fin (n + 1), ((-1 : R) ^ k.val) • contractZeroAt R A n a k g)) y := by
    unfold hochschildCoboundary contractZero
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, evalNat_sum, evalNat_smul]
  have hLHS2 :
      evalNat (contractZero R A (n + 1) a (hochschildCoboundary R A (n + 1) g)) y =
      ∑ k : Fin (n + 2), ((-1 : R) ^ k.val) •
        ∑ j : Fin (n + 3), ((-1 : R) ^ j.val) •
          evalNat (hochschildCoface R A (n + 1) j g) (insertStream k.val a y) := by
    unfold contractZero
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, evalNat_sum, evalNat_smul,
      evalNat_contractZeroAt]
    refine Finset.sum_congr rfl fun k _ => ?_
    congr 1
    unfold hochschildCoboundary
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, evalNat_sum, evalNat_smul]
  rw [hLHS1, hLHS2]
  -- Split `j : Fin (n + 3)` as `0`, `s.succ` (`s : Fin (n + 1)`), and `Fin.last (n + 2)`
  have hexp_second :
      (∑ k : Fin (n + 2), ((-1 : R) ^ k.val) •
        ∑ j : Fin (n + 3), ((-1 : R) ^ j.val) •
          evalNat (hochschildCoface R A (n + 1) j g) (insertStream k.val a y)) =
      (a * evalNat g y -
        y 0 * ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
          evalNat g (insertStream r.val a (fun t => y (t + 1)))) +
      (-(evalNat g y * a) -
        ((-1 : R) ^ (n + 1)) •
          ((∑ r : Fin (n + 1), ((-1 : R) ^ r.val) • evalNat g (insertStream r.val a y)) * y n)) +
      (∑ m : Fin (n + 1),
          (evalNat g (braceStream m.val 0 (y m.val * a) y) -
            evalNat g (braceStream m.val 0 (a * y m.val) y))) -
      (∑ j : Fin n, ((-1 : R) ^ (j.val + 1)) •
          ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
            evalNat g (insertStream r.val a (prodStream j.val y))) := by
    -- Split `j : Fin (n + 3)` into `0`, `s.succ.castSucc` (`s : Fin (n + 1)`), and `Fin.last (n + 2)`
    have hj_split : ∀ k : Fin (n + 2),
        (∑ j : Fin (n + 3), ((-1 : R) ^ j.val) •
          evalNat (hochschildCoface R A (n + 1) j g) (insertStream k.val a y)) =
        evalNat (hochschildCoface R A (n + 1) 0 g) (insertStream k.val a y) +
        (∑ s : Fin (n + 1), ((-1 : R) ^ (s.val + 1)) •
          evalNat (hochschildCoface R A (n + 1) s.succ.castSucc g) (insertStream k.val a y)) +
        ((-1 : R) ^ (n + 2)) •
          evalNat (hochschildCoface R A (n + 1) (Fin.last (n + 2)) g) (insertStream k.val a y) := by
      intro k
      rw [Fin.sum_univ_castSucc (n := n + 2), Fin.sum_univ_succ (n := n + 1)]
      simp only [Fin.castSucc_zero, Fin.coe_castSucc, Fin.val_zero, Fin.val_succ, Fin.val_last,
        pow_zero, one_smul]
    simp_rw [hj_split, smul_add, Finset.sum_add_distrib]
    -- Part A: `j = 0`
    have hPartA :
        (∑ k : Fin (n + 2), ((-1 : R) ^ k.val) •
          evalNat (hochschildCoface R A (n + 1) 0 g) (insertStream k.val a y)) =
        a * evalNat g y -
          y 0 * ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
            evalNat g (insertStream r.val a (fun t => y (t + 1))) := by
      rw [Fin.sum_univ_succ (n := n + 1)]
      simp only [Fin.val_zero, Fin.val_succ, pow_zero, one_smul]
      rw [evalNat_coface_zero (n + 1) 0 rfl g (insertStream 0 a y),
        insertStream_of_eq 0 a y rfl]
      have hsh0 : (fun t => insertStream 0 a y (t + 1)) = y := by
        funext t; rw [insertStream_of_gt 0 a y (by omega), Nat.add_sub_cancel]
      rw [hsh0, Finset.mul_sum, sub_eq_add_neg, ← Finset.sum_neg_distrib]
      congr 1
      refine Finset.sum_congr rfl fun r _ => ?_
      rw [evalNat_coface_zero (n + 1) 0 rfl g (insertStream (r.val + 1) a y),
        insertStream_of_lt (r.val + 1) a y (by omega), pow_succ, mul_neg, mul_one,
        neg_smul, mul_smul_comm]
      have hshr : (fun t => insertStream (r.val + 1) a y (t + 1)) =
          insertStream r.val a (fun t => y (t + 1)) := by
        funext t
        by_cases hlt : t < r.val
        · rw [insertStream_of_lt (r.val + 1) a y (by omega), insertStream_of_lt r.val a _ hlt]
        · by_cases heq : t = r.val
          · rw [insertStream_of_eq (r.val + 1) a y (by omega), insertStream_of_eq r.val a _ heq]
          · rw [insertStream_of_gt (r.val + 1) a y (by omega), insertStream_of_gt r.val a _ (by omega)]
            congr 1; omega
      rw [hshr]
    -- Part C: `j = n + 2`
    have hPartC :
        (∑ k : Fin (n + 2), ((-1 : R) ^ k.val) •
          (((-1 : R) ^ (n + 2)) •
            evalNat (hochschildCoface R A (n + 1) (Fin.last (n + 2)) g)
              (insertStream k.val a y))) =
        -(evalNat g y * a) -
          ((-1 : R) ^ (n + 1)) •
            ((∑ r : Fin (n + 1), ((-1 : R) ^ r.val) • evalNat g (insertStream r.val a y)) * y n) := by
      rw [Fin.sum_univ_castSucc (n := n + 1)]
      simp only [Fin.coe_castSucc, Fin.val_last]
      rw [evalNat_coface_last (n + 1) (Fin.last (n + 2)) (by simp) g (insertStream (n + 1) a y),
        insertStream_of_eq (n + 1) a y rfl]
      have hpre : evalNat g (insertStream (n + 1) a y) = evalNat g y := by
        unfold evalNat; congr 1; funext r
        exact insertStream_of_lt (n + 1) a y r.isLt
      have hpow_last : (-1 : R) ^ (n + 1) * (-1 : R) ^ (n + 2) = -1 := by
        rw [← pow_add, show (n + 1) + (n + 2) = 2 * (n + 1) + 1 by omega,
          pow_succ, neg_one_pow_even_mul, one_mul]
      rw [hpre, smul_smul, hpow_last, neg_one_smul]
      rw [Finset.sum_mul, Finset.smul_sum]
      have hsumC :
          (∑ x : Fin (n + 1), ((-1 : R) ^ x.val) •
            (((-1 : R) ^ (n + 2)) •
              evalNat (hochschildCoface R A (n + 1) (Fin.last (n + 2)) g)
                (insertStream x.val a y))) =
          -(∑ x : Fin (n + 1), ((-1 : R) ^ (n + 1)) •
            ((((-1 : R) ^ x.val) • evalNat g (insertStream x.val a y)) * y n)) := by
        rw [← Finset.sum_neg_distrib]
        refine Finset.sum_congr rfl fun x _ => ?_
        have hx_lt : x.val < n + 1 := x.isLt
        rw [evalNat_coface_last (n + 1) (Fin.last (n + 2)) (by simp) g (insertStream x.val a y),
          insertStream_of_gt x.val a y (by omega), Nat.add_sub_cancel,
          smul_mul_assoc, smul_smul, smul_smul, ← pow_add, ← pow_add]
        have hp : (-1 : R) ^ (x.val + (n + 2)) = -((-1 : R) ^ (n + 1 + x.val)) := by
          rw [show x.val + (n + 2) = (n + 1 + x.val) + 1 by omega, pow_succ, mul_neg, mul_one]
        rw [hp, neg_smul]
      rw [hsumC]
      abel
    -- Part B: interior `s : Fin (n + 1)` vs `k : Fin (n + 2)`
    have hPartB :
        (∑ k : Fin (n + 2), ((-1 : R) ^ k.val) •
          ∑ s : Fin (n + 1), ((-1 : R) ^ (s.val + 1)) •
            evalNat (hochschildCoface R A (n + 1) s.succ.castSucc g) (insertStream k.val a y)) =
        (∑ m : Fin (n + 1),
          (evalNat g (braceStream m.val 0 (y m.val * a) y) -
            evalNat g (braceStream m.val 0 (a * y m.val) y))) -
        (∑ j : Fin n, ((-1 : R) ^ (j.val + 1)) •
          ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
            evalNat g (insertStream r.val a (prodStream j.val y))) := by
      simp_rw [Finset.smul_sum]
      rw [Finset.sum_comm]
      -- For each `s : Fin (n + 1)`, split `k : Fin (n + 2)` into `k ≤ s`, `k = s + 1`, `k > s + 1`
      -- Simpler: split `k ≤ s` (`k = s` vs `k < s`) and `k ≥ s + 1` (`k = s + 1` vs `k > s + 1`)!
      have hinner_eval : ∀ (s : Fin (n + 1)) (k : Fin (n + 2)),
          evalNat (hochschildCoface R A (n + 1) s.succ.castSucc g) (insertStream k.val a y) =
            evalNat g (prodStream s.val (insertStream k.val a y)) := by
        intro s k
        have hs : s.val < n + 1 := s.isLt
        rw [evalNat_coface_inner (n + 1) s.succ.castSucc
          (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega)
          (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega)]
        dsimp only [Fin.coe_castSucc, Fin.val_succ]
        rw [Nat.add_sub_cancel]
      simp_rw [hinner_eval, smul_smul, ← pow_add]
      -- Split `(s, k)` into: (1) `k = s`, (2) `k = s + 1`, (3) `k < s` (`s = j + 1`), (4) `k > s + 1` (`k = r + 1, s = j`)
      have hk_split : ∀ s : Fin (n + 1),
          (∑ k : Fin (n + 2),
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))) =
          (evalNat g (braceStream s.val 0 (y s.val * a) y) -
            evalNat g (braceStream s.val 0 (a * y s.val) y)) +
          (∑ k : Fin (n + 2),
              if k.val < s.val ∨ s.val + 1 < k.val then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) := by
        intro s
        have hs_lt : s.val < n + 1 := s.isLt
        have hdecomp :
            (∑ k : Fin (n + 2),
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))) =
            (∑ k : Fin (n + 2),
              if k.val = s.val then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) +
            (∑ k : Fin (n + 2),
              if k.val = s.val + 1 then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) +
            (∑ k : Fin (n + 2),
              if k.val < s.val ∨ s.val + 1 < k.val then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) := by
          rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun k _ => ?_
          by_cases h1 : k.val = s.val
          · have h2 : ¬ k.val = s.val + 1 := by omega
            have h3 : ¬ (k.val < s.val ∨ s.val + 1 < k.val) := by omega
            rw [if_pos h1, if_neg h2, if_neg h3]; abel
          · by_cases h2 : k.val = s.val + 1
            · have h3 : ¬ (k.val < s.val ∨ s.val + 1 < k.val) := by omega
              rw [if_neg h1, if_pos h2, if_neg h3]; abel
            · have h3 : k.val < s.val ∨ s.val + 1 < k.val := by omega
              rw [if_neg h1, if_neg h2, if_pos h3]; abel
        rw [hdecomp]
        have heq1 :
            (∑ k : Fin (n + 2),
              if k.val = s.val then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) =
            -evalNat g (braceStream s.val 0 (a * y s.val) y) := by
          rw [Finset.sum_eq_single (⟨s.val, by omega⟩ : Fin (n + 2))]
          · dsimp only
            rw [if_pos rfl, show s.val + (s.val + 1) = 2 * s.val + 1 by omega,
              pow_succ, neg_one_pow_even_mul, one_mul, neg_one_smul]
            congr 1
            unfold evalNat; congr 1; funext r
            by_cases hlt : r.val < s.val
            · rw [prodStream_of_lt s.val _ hlt, insertStream_of_lt s.val a y hlt,
                braceStream_of_lt s.val 0 _ y hlt]
            · by_cases heq : r.val = s.val
              · rw [prodStream_of_eq s.val _ heq, insertStream_of_eq s.val a y rfl,
                  insertStream_of_gt s.val a y (by omega), Nat.add_sub_cancel,
                  braceStream_of_eq s.val 0 _ y heq]
              · rw [prodStream_of_gt s.val _ (by omega), insertStream_of_gt s.val a y (by omega),
                  Nat.add_sub_cancel, braceStream_of_gt s.val 0 _ y (by omega)]
                rfl
          · intro k _ hk
            rw [if_neg (fun hv => hk (Fin.ext hv))]
          · intro ha'; exact absurd (Finset.mem_univ _) ha'
        have heq2 :
            (∑ k : Fin (n + 2),
              if k.val = s.val + 1 then
                ((-1 : R) ^ (k.val + (s.val + 1))) •
                  evalNat g (prodStream s.val (insertStream k.val a y))
              else 0) =
            evalNat g (braceStream s.val 0 (y s.val * a) y) := by
          rw [Finset.sum_eq_single (⟨s.val + 1, by omega⟩ : Fin (n + 2))]
          · dsimp only
            rw [if_pos rfl, show (s.val + 1) + (s.val + 1) = 2 * (s.val + 1) by omega,
              neg_one_pow_even_mul, one_smul]
            congr 1
            funext k
            by_cases hlt : k < s.val
            · rw [prodStream_of_lt s.val _ hlt, insertStream_of_lt (s.val + 1) a y (by omega),
                braceStream_of_lt s.val 0 _ y hlt]
            · by_cases heq : k = s.val
              · rw [prodStream_of_eq s.val _ heq, insertStream_of_lt (s.val + 1) a y (by omega),
                  insertStream_of_eq (s.val + 1) a y rfl, braceStream_of_eq s.val 0 _ y heq]
              · rw [prodStream_of_gt s.val _ (by omega),
                  insertStream_of_gt (s.val + 1) a y (by omega), Nat.add_sub_cancel,
                  braceStream_of_gt s.val 0 _ y (by omega)]
                rfl
          · intro k _ hk
            rw [if_neg (fun hv => hk (Fin.ext hv))]
          · intro ha'; exact absurd (Finset.mem_univ _) ha'
        rw [heq1, heq2]
        abel
      simp_rw [hk_split]
      rw [Finset.sum_add_distrib]
      suffices hdisj :
          (∑ s : Fin (n + 1), ∑ k : Fin (n + 2),
            if k.val < s.val ∨ s.val + 1 < k.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) =
          -(∑ j : Fin n, ((-1 : R) ^ (j.val + 1)) •
            ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
              evalNat g (insertStream r.val a (prodStream j.val y))) by
        rw [hdisj, sub_eq_add_neg]
        simp_rw [Finset.smul_sum, smul_smul, ← pow_add]
      -- Split `k < s` (`s = j.succ`, `k = r.castSucc` with `r ≤ j`) and `s + 1 < k` (`s = j.castSucc`, `k = r.succ` with `j < r`)
      have hor_split : ∀ (s : Fin (n + 1)) (k : Fin (n + 2)),
          (if k.val < s.val ∨ s.val + 1 < k.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) =
          (if k.val < s.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) +
          (if s.val + 1 < k.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) := by
        intro s k
        by_cases h1 : k.val < s.val
        · have h2 : ¬ s.val + 1 < k.val := by omega
          simp [h1, h2]
        · by_cases h2 : s.val + 1 < k.val
          · simp [h1, h2]
          · simp [h1, h2]
      simp_rw [hor_split, Finset.sum_add_distrib]
      -- First sum (`k < s`): peel `s = 0` (`Fin.sum_univ_succ`) and `k = last` (`Fin.sum_univ_castSucc`)
      have hLowDisj :
          (∑ s : Fin (n + 1), ∑ k : Fin (n + 2),
            if k.val < s.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) =
          ∑ j : Fin n, ∑ r : Fin (n + 1),
            if r.val ≤ j.val then
              -((-1 : R) ^ (j.val + 1 + r.val) •
                evalNat g (insertStream r.val a (prodStream j.val y)))
            else 0 := by
        rw [Fin.sum_univ_succ (n := n)]
        have hs0 : (∑ k : Fin (n + 2),
            if k.val < (0 : Fin (n + 1)).val then
              ((-1 : R) ^ (k.val + ((0 : Fin (n + 1)).val + 1))) •
                evalNat g (prodStream (0 : Fin (n + 1)).val (insertStream k.val a y))
            else 0) = 0 := by
          refine Finset.sum_eq_zero fun k _ => ?_
          simp
        rw [hs0, zero_add]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Fin.sum_univ_castSucc (n := n + 1)]
        have hklast : ¬ (Fin.last (n + 1)).val < j.succ.val := by
          have := j.isLt; simp only [Fin.val_last, Fin.val_succ]; omega
        rw [if_neg hklast, add_zero]
        refine Finset.sum_congr rfl fun r _ => ?_
        simp only [Fin.val_succ, Fin.coe_castSucc]
        have hiff : (r.val < j.val + 1) ↔ (r.val ≤ j.val) := by omega
        rw [if_congr hiff rfl rfl]
        by_cases hrj : r.val ≤ j.val
        · rw [if_pos hrj, if_pos hrj]
          have hp : (-1 : R) ^ (r.val + (j.val + 1 + 1)) = -((-1 : R) ^ (j.val + 1 + r.val)) := by
            rw [show r.val + (j.val + 1 + 1) = (j.val + 1 + r.val) + 1 by omega,
              pow_succ, mul_neg, mul_one]
          rw [hp, neg_smul]
          congr 2
          unfold evalNat; congr 1; funext t
          by_cases htr : t.val < r.val
          · rw [prodStream_of_lt (j.val + 1) _ (by omega), insertStream_of_lt r.val a y htr,
              insertStream_of_lt r.val a _ htr, prodStream_of_lt j.val y (by omega)]
          · by_cases htr_eq : t.val = r.val
            · rw [prodStream_of_lt (j.val + 1) _ (by omega), insertStream_of_eq r.val a y htr_eq,
                insertStream_of_eq r.val a _ htr_eq]
            · by_cases htj : t.val ≤ j.val
              · rw [prodStream_of_lt (j.val + 1) _ (by omega),
                  insertStream_of_gt r.val a y (by omega),
                  insertStream_of_gt r.val a _ (by omega),
                  prodStream_of_lt j.val y (by omega)]
              · by_cases htj_eq : t.val = j.val + 1
                · rw [prodStream_of_eq (j.val + 1) _ htj_eq,
                    insertStream_of_gt r.val a y (by omega),
                    insertStream_of_gt r.val a y (by omega),
                    insertStream_of_gt r.val a _ (by omega),
                    prodStream_of_eq j.val y (by omega)]
                  have h1 : j.val + 1 - 1 = j.val := by omega
                  have h2 : j.val + 1 + 1 - 1 = j.val + 1 := by omega
                  rw [h1, h2]
                · rw [prodStream_of_gt (j.val + 1) _ (by omega),
                    insertStream_of_gt r.val a y (by omega),
                    insertStream_of_gt r.val a _ (by omega),
                    prodStream_of_gt j.val y (by omega)]
                  congr 1; omega
        · rw [if_neg hrj, if_neg hrj]
      -- Second sum (`s + 1 < k`): peel `s = last` (`Fin.sum_univ_castSucc`) and `k = 0` (`Fin.sum_univ_succ`)
      have hHighDisj :
          (∑ s : Fin (n + 1), ∑ k : Fin (n + 2),
            if s.val + 1 < k.val then
              ((-1 : R) ^ (k.val + (s.val + 1))) •
                evalNat g (prodStream s.val (insertStream k.val a y))
            else 0) =
          ∑ j : Fin n, ∑ r : Fin (n + 1),
            if j.val < r.val then
              -((-1 : R) ^ (j.val + 1 + r.val) •
                evalNat g (insertStream r.val a (prodStream j.val y)))
            else 0 := by
        rw [Fin.sum_univ_castSucc (n := n)]
        have hslast : (∑ k : Fin (n + 2),
            if (Fin.last n).val + 1 < k.val then
              ((-1 : R) ^ (k.val + ((Fin.last n).val + 1))) •
                evalNat g (prodStream (Fin.last n).val (insertStream k.val a y))
            else 0) = 0 := by
          refine Finset.sum_eq_zero fun k _ => ?_
          have hk_lt : k.val < n + 2 := k.isLt
          simp only [Fin.val_last]
          exact if_neg (by omega)
        rw [hslast, add_zero]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Fin.sum_univ_succ (n := n + 1)]
        have hk0 : ¬ j.castSucc.val + 1 < (0 : Fin (n + 2)).val := by simp
        rw [if_neg hk0, zero_add]
        refine Finset.sum_congr rfl fun r _ => ?_
        simp only [Fin.coe_castSucc, Fin.val_succ]
        have hiff : (j.val + 1 < r.val + 1) ↔ (j.val < r.val) := by omega
        rw [if_congr hiff rfl rfl]
        by_cases hjr : j.val < r.val
        · rw [if_pos hjr, if_pos hjr]
          have hp : (-1 : R) ^ (r.val + 1 + (j.val + 1)) = -((-1 : R) ^ (j.val + 1 + r.val)) := by
            rw [show r.val + 1 + (j.val + 1) = (j.val + 1 + r.val) + 1 by omega,
              pow_succ, mul_neg, mul_one]
          rw [hp, neg_smul]
          congr 2
          unfold evalNat; congr 1; funext t
          by_cases htj : t.val < j.val
          · rw [prodStream_of_lt j.val _ htj, insertStream_of_lt (r.val + 1) a y (by omega),
              insertStream_of_lt r.val a _ (by omega), prodStream_of_lt j.val y htj]
          · by_cases htj_eq : t.val = j.val
            · rw [prodStream_of_eq j.val _ htj_eq,
                insertStream_of_lt (r.val + 1) a y (by omega),
                insertStream_of_lt (r.val + 1) a y (by omega),
                insertStream_of_lt r.val a _ (by omega),
                prodStream_of_eq j.val y htj_eq]
            · by_cases htr : t.val < r.val
              · rw [prodStream_of_gt j.val _ (by omega),
                  insertStream_of_lt (r.val + 1) a y (by omega),
                  insertStream_of_lt r.val a _ htr,
                  prodStream_of_gt j.val y (by omega)]
              · by_cases htr_eq : t.val = r.val
                · rw [prodStream_of_gt j.val _ (by omega),
                    insertStream_of_eq (r.val + 1) a y (by omega),
                    insertStream_of_eq r.val a _ htr_eq]
                · rw [prodStream_of_gt j.val _ (by omega),
                    insertStream_of_gt (r.val + 1) a y (by omega),
                    insertStream_of_gt r.val a _ (by omega),
                    prodStream_of_gt j.val y (by omega)]
                  congr 1; omega
        · rw [if_neg hjr, if_neg hjr]
      rw [hLowDisj, hHighDisj, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.smul_sum, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun r _ => ?_
      rw [smul_smul, ← pow_add]
      by_cases hrj : r.val ≤ j.val
      · have hnot : ¬ j.val < r.val := by omega
        simp [hrj, hnot]
      · have hlt : j.val < r.val := by omega
        simp [hrj, hlt]
    rw [hPartA, hPartB, hPartC]
    abel
  -- Expand `δ^n(ι_a g)` on `y`
  have hexp_first :
      (∑ i : Fin (n + 2), ((-1 : R) ^ i.val) •
        evalNat (hochschildCoface R A n i
          (∑ k : Fin (n + 1), ((-1 : R) ^ k.val) • contractZeroAt R A n a k g)) y) =
      (y 0 * ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
          evalNat g (insertStream r.val a (fun t => y (t + 1)))) +
      (∑ j : Fin n, ((-1 : R) ^ (j.val + 1)) •
          ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
            evalNat g (insertStream r.val a (prodStream j.val y))) +
      ((-1 : R) ^ (n + 1)) •
        ((∑ r : Fin (n + 1), ((-1 : R) ^ r.val) • evalNat g (insertStream r.val a y)) * y n) := by
    rw [Fin.sum_univ_castSucc (n := n + 1), Fin.sum_univ_succ (n := n)]
    simp only [Fin.castSucc_zero, Fin.coe_castSucc, Fin.val_zero, Fin.val_succ, Fin.val_last,
      pow_zero, one_smul]
    rw [evalNat_coface_zero n 0 rfl _ y,
      evalNat_coface_last n (Fin.last (n + 1)) (by simp) _ y]
    simp only [evalNat_sum, evalNat_smul, evalNat_contractZeroAt]
    have hmid : ∀ j : Fin n,
        evalNat (hochschildCoface R A n j.succ.castSucc
          (∑ k : Fin (n + 1), ((-1 : R) ^ k.val) • contractZeroAt R A n a k g)) y =
        ∑ r : Fin (n + 1), ((-1 : R) ^ r.val) •
          evalNat g (insertStream r.val a (prodStream j.val y)) := by
      intro j
      have hj : j.val < n := j.isLt
      rw [evalNat_coface_inner n j.succ.castSucc
        (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega)
        (by dsimp only [Fin.coe_castSucc, Fin.val_succ]; omega)]
      simp only [Fin.coe_castSucc, Fin.val_succ, Nat.add_sub_cancel,
        evalNat_sum, evalNat_smul, evalNat_contractZeroAt]
    simp_rw [hmid]
  rw [hexp_first, hexp_second]
  abel

/-! ### Cohomology Descent of the Gerstenhaber Graded Lie Bracket -/

/-- Cocycle closure under the Gerstenhaber bracket: `[Z^{m+1}, Z^{n+1}]_G ⊆ Z^{m+n+1}`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — cocycle closure under `[·, ·]_G`. -/
theorem cocycles_gerstenhaber_mem_cocycles {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {m n : ℕ} {f : HochschildCochain R A (m + 1)} {g : HochschildCochain R A (n + 1)}
    (hf : f ∈ hochschildCocycles R A (m + 1)) (hg : g ∈ hochschildCocycles R A (n + 1)) :
    gerstenhaberBracket R A m n f g ∈ hochschildCocycles R A (m + n + 1) := by
  rw [hochschildCocycles, LinearMap.mem_ker] at hf hg ⊢
  rw [hochschildCoboundary_gerstenhaberBracket, hf, hg]
  simp

/-- Left coboundary ideal property for Gerstenhaber bracket: `[B^{m+1}, Z^{n+1}]_G ⊆ B^{m+n+1}`
for **all** `m, n : ℕ` (combining Cartan's homotopy formula at `m = 0` with the DG-Lie law at `m ≥ 1`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `[B^{m+1}, Z^{n+1}]_G ⊆ B^{m+n+1}`. -/
theorem coboundaries_gerstenhaber_cocycles_mem {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) {f : HochschildCochain R A (m + 1)} {g : HochschildCochain R A (n + 1)}
    (hf : f ∈ hochschildCoboundaries R A (m + 1)) (hg : g ∈ hochschildCocycles R A (n + 1)) :
    gerstenhaberBracket R A m n f g ∈ hochschildCoboundaries R A (m + n + 1) := by
  rw [hochschildCocycles, LinearMap.mem_ker] at hg
  cases m with
  | zero =>
    rcases hf with ⟨u0, rfl⟩
    have hu0 : u0 = constZeroCochain R A (u0 Fin.elim0) := by
      ext x
      have hx : x = Fin.elim0 := funext fun r => Fin.elim0 r
      rw [hx]
      rfl
    rw [hu0]
    have hcart := cartan_homotopy_cochain R A n (u0 Fin.elim0) g
    rw [hg, map_zero, add_zero] at hcart
    have heval : ∀ y : ℕ → A,
        evalNat (gerstenhaberBracket R A 0 n
          (hochschildCoboundary R A 0 (constZeroCochain R A (u0 Fin.elim0))) g) y =
        evalNat (hochschildCoboundary R A n (-contractZero R A n (u0 Fin.elim0) g)) y := by
      intro y
      have hy := congrArg (fun φ => evalNat φ y) hcart
      simp only [evalNat_castCochain, evalNat_neg] at hy
      rw [map_neg, evalNat_neg, hy, neg_neg]
    have hcast : n + 1 = 0 + n + 1 := by omega
    have hw : hochschildCoboundary R A n (-contractZero R A n (u0 Fin.elim0) g) ∈
        hochschildCoboundaries R A (n + 1) := ⟨_, rfl⟩
    have hmem := castCochain_mem_coboundaries hcast hw
    have hid : castCochain R A hcast
        (hochschildCoboundary R A n (-contractZero R A n (u0 Fin.elim0) g)) =
        gerstenhaberBracket R A 0 n
          (hochschildCoboundary R A 0 (constZeroCochain R A (u0 Fin.elim0))) g := by
      apply cochain_ext_evalNat
      intro y
      rw [evalNat_castCochain, heval y]
    rwa [hid] at hmem
  | succ k =>
    rcases hf with ⟨u, rfl⟩
    have hcast : (k + n + 1) + 1 = k + 1 + n + 1 := by omega
    have hw : hochschildCoboundary R A (k + n + 1)
        (((-1 : R) ^ n) • gerstenhaberBracket R A k n u g) ∈
        hochschildCoboundaries R A ((k + n + 1) + 1) := ⟨_, rfl⟩
    have hmem := castCochain_mem_coboundaries hcast hw
    have heq : castCochain R A hcast
        (hochschildCoboundary R A (k + n + 1)
          (((-1 : R) ^ n) • gerstenhaberBracket R A k n u g)) =
        gerstenhaberBracket R A (k + 1) n (hochschildCoboundary R A (k + 1) u) g := by
      apply cochain_ext_evalNat
      intro y
      simp only [evalNat_castCochain, map_smul,
        hochschildCoboundary_gerstenhaberBracket R A k n u g,
        hg, map_zero, evalNat_smul, zero_add,
        smul_smul, ← pow_add]
      rw [show n + n = 2 * n by omega, neg_one_pow_even_mul, one_smul]
      rfl
    rwa [heq] at hmem

/-- Right coboundary ideal property for Gerstenhaber bracket: `[Z^{m+1}, B^{n+1}]_G ⊆ B^{m+n+1}`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `[Z^{m+1}, B^{n+1}]_G ⊆ B^{m+n+1}`. -/
theorem cocycles_gerstenhaber_coboundaries_mem {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) {f : HochschildCochain R A (m + 1)} {g : HochschildCochain R A (n + 1)}
    (hf : f ∈ hochschildCocycles R A (m + 1)) (hg : g ∈ hochschildCoboundaries R A (n + 1)) :
    gerstenhaberBracket R A m n f g ∈ hochschildCoboundaries R A (m + n + 1) := by
  have hmem := coboundaries_gerstenhaber_cocycles_mem n m hg hf
  have hsmul : -((-1 : R) ^ (m * n)) •
      castCochain R A (by omega : n + m + 1 = m + n + 1) (gerstenhaberBracket R A n m g f) ∈
      hochschildCoboundaries R A (m + n + 1) :=
    Submodule.smul_mem _ (-((-1 : R) ^ (m * n))) (castCochain_mem_coboundaries _ hmem)
  rwa [← gerstenhaberBracket_swap R A m n f g] at hsmul

/-- **Hochschild Cohomology Gerstenhaber Bracket (`hhGerstenhaberBracket`):**
Induced `R`-bilinear graded Lie bracket `HH^{m+1}(R, A) →ₗ[R] HH^{n+1}(R, A) →ₗ[R] HH^{m+n+1}(R, A)`
for **all** `m, n : ℕ` over arbitrary `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — cohomology Gerstenhaber bracket. -/
noncomputable def hhGerstenhaberBracket (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) :
    HHCohom R A (m + 1) →ₗ[R] HHCohom R A (n + 1) →ₗ[R] HHCohom R A (m + n + 1) :=
  liftHHCohomBilinear (gerstenhaberBracket R A m n)
    (fun hf hg => cocycles_gerstenhaber_mem_cocycles hf hg)
    (fun hf hg => coboundaries_gerstenhaber_cocycles_mem m n hf hg)
    (fun hf hg => cocycles_gerstenhaber_coboundaries_mem m n hf hg)

@[simp] theorem hhGerstenhaberBracket_mk (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (f : HochschildCochain R A (m + 1)) (hf : f ∈ hochschildCocycles R A (m + 1))
    (g : HochschildCochain R A (n + 1)) (hg : g ∈ hochschildCocycles R A (n + 1)) :
    hhGerstenhaberBracket R A m n (mkHHCohom f hf) (mkHHCohom g hg) =
      mkHHCohom (gerstenhaberBracket R A m n f g) (cocycles_gerstenhaber_mem_cocycles hf hg) :=
  liftHHCohomBilinear_mk _ _ _ _ f hf g hg

/-- Cohomology degree cast `HH^a(R, A) →ₗ[R] HH^b(R, A)` induced by `h : a = b`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — degree cast on `HH^•(R, A)`. -/
noncomputable def castHHCohom (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    {a b : ℕ} (h : a = b) : HHCohom R A a →ₗ[R] HHCohom R A b :=
  LinearMap.codRestrict
    ((hochschildCocycles R A b).map (hochschildCoboundaries R A b).mkQ)
    ((Submodule.mapQ (hochschildCoboundaries R A a) (hochschildCoboundaries R A b)
      (castCochain R A h) (fun _ hφ => castCochain_mem_coboundaries h hφ)).comp
      ((hochschildCocycles R A a).map (hochschildCoboundaries R A a).mkQ).subtype)
    (by
      rintro ⟨_, ⟨f, hf, rfl⟩⟩
      exact Submodule.mem_map_of_mem (castCochain_mem_cocycles h hf))

@[simp] theorem castHHCohom_mk (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    {a b : ℕ} (h : a = b) (f : HochschildCochain R A a) (hf : f ∈ hochschildCocycles R A a) :
    castHHCohom R A h (mkHHCohom f hf) =
      mkHHCohom (castCochain R A h f) (castCochain_mem_cocycles h hf) :=
  rfl

/-- **Cohomology Graded Skew-Symmetry (`hhGerstenhaberBracket_swap`):**
`[α, β]_G = -(-1)^{m * n} • [β, α]_G` in `HH^{m+n+1}(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — graded skew-symmetry on `HH^{•+1}(R, A)`. -/
theorem hhGerstenhaberBracket_swap (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n : ℕ) (α : HHCohom R A (m + 1)) (β : HHCohom R A (n + 1)) :
    hhGerstenhaberBracket R A m n α β =
      -((-1 : R) ^ (m * n)) •
        castHHCohom R A (by omega) (hhGerstenhaberBracket R A n m β α) := by
  rcases exists_mkHHCohom α with ⟨f, hf, rfl⟩
  rcases exists_mkHHCohom β with ⟨g, hg, rfl⟩
  rw [hhGerstenhaberBracket_mk, hhGerstenhaberBracket_mk, castHHCohom_mk]
  apply Subtype.ext
  rw [SetLike.val_smul, coe_mkHHCohom, coe_mkHHCohom,
    gerstenhaberBracket_swap R A m n f g, map_smul]

private theorem smul_mkHHCohom {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {k : ℕ}
    (r : R) (u : HochschildCochain R A k) (hu : u ∈ hochschildCocycles R A k) :
    r • mkHHCohom u hu = mkHHCohom (r • u) (Submodule.smul_mem _ r hu) := by
  apply Subtype.ext
  exact (map_smul (hochschildCoboundaries R A k).mkQ r u).symm

private theorem hhGerstenhaber_nested_mk {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a b c : ℕ) (u : HochschildCochain R A (a + 1)) (hu : u ∈ hochschildCocycles R A (a + 1))
    (v : HochschildCochain R A (b + 1)) (hv : v ∈ hochschildCocycles R A (b + 1))
    (w : HochschildCochain R A (c + 1)) (hw : w ∈ hochschildCocycles R A (c + 1)) :
    hhGerstenhaberBracket R A (a + b) c
        (hhGerstenhaberBracket R A a b (mkHHCohom u hu) (mkHHCohom v hv))
        (mkHHCohom w hw) =
      mkHHCohom (gerstenhaberBracket R A (a + b) c (gerstenhaberBracket R A a b u v) w)
        (cocycles_gerstenhaber_mem_cocycles (cocycles_gerstenhaber_mem_cocycles hu hv) hw) := by
  rw [hhGerstenhaberBracket_mk R A a b u hu v hv,
    hhGerstenhaberBracket_mk R A (a + b) c _ _ w hw]

private theorem hhGerstenhaber_cast_nested_mk {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a b c d : ℕ) (hd : a + b + c + 1 = d)
    (u : HochschildCochain R A (a + 1)) (hu : u ∈ hochschildCocycles R A (a + 1))
    (v : HochschildCochain R A (b + 1)) (hv : v ∈ hochschildCocycles R A (b + 1))
    (w : HochschildCochain R A (c + 1)) (hw : w ∈ hochschildCocycles R A (c + 1)) :
    ((-1 : R) ^ (a * c)) •
        castHHCohom R A hd
          (hhGerstenhaberBracket R A (a + b) c
            (hhGerstenhaberBracket R A a b (mkHHCohom u hu) (mkHHCohom v hv))
            (mkHHCohom w hw)) =
      mkHHCohom
        (((-1 : R) ^ (a * c)) •
          castCochain R A hd
            (gerstenhaberBracket R A (a + b) c (gerstenhaberBracket R A a b u v) w))
        (Submodule.smul_mem _ _
          (castCochain_mem_cocycles hd
            (cocycles_gerstenhaber_mem_cocycles
              (cocycles_gerstenhaber_mem_cocycles hu hv) hw))) := by
  rw [hhGerstenhaber_nested_mk a b c u hu v hv w hw, castHHCohom_mk, smul_mkHHCohom]

private theorem mkHHCohom_add3_eq_zero {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {k : ℕ} {u1 u2 u3 : HochschildCochain R A k}
    (hu1 : u1 ∈ hochschildCocycles R A k)
    (hu2 : u2 ∈ hochschildCocycles R A k)
    (hu3 : u3 ∈ hochschildCocycles R A k)
    (hsum : u1 + u2 + u3 = 0) :
    mkHHCohom u1 hu1 + mkHHCohom u2 hu2 + mkHHCohom u3 hu3 = 0 := by
  apply Subtype.ext
  change (hochschildCoboundaries R A k).mkQ u1 +
      (hochschildCoboundaries R A k).mkQ u2 +
      (hochschildCoboundaries R A k).mkQ u3 = 0
  rw [← map_add, ← map_add, hsum, map_zero]

/-- **Cohomology Graded Jacobi Identity (`hhGerstenhaberBracket_jacobi`):**
`(-1)^{m p} [[α, β]_G, γ]_G + (-1)^{n m} [[β, γ]_G, α]_G + (-1)^{p n} [[γ, α]_G, β]_G = 0`
in `HH^{m+n+p+1}(R, A)` for **all** `m, n, p : ℕ`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — graded Jacobi identity on `HH^{•+1}(R, A)`. -/
theorem hhGerstenhaberBracket_jacobi (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (m n p : ℕ) (α : HHCohom R A (m + 1)) (β : HHCohom R A (n + 1))
    (γ : HHCohom R A (p + 1)) :
    ((-1 : R) ^ (m * p)) •
        hhGerstenhaberBracket R A (m + n) p (hhGerstenhaberBracket R A m n α β) γ +
      ((-1 : R) ^ (n * m)) •
        castHHCohom R A (by omega : n + p + m + 1 = m + n + p + 1)
          (hhGerstenhaberBracket R A (n + p) m (hhGerstenhaberBracket R A n p β γ) α) +
      ((-1 : R) ^ (p * n)) •
        castHHCohom R A (by omega : p + m + n + 1 = m + n + p + 1)
          (hhGerstenhaberBracket R A (p + m) n (hhGerstenhaberBracket R A p m γ α) β) = 0 := by
  rcases exists_mkHHCohom α with ⟨f, hf, rfl⟩
  rcases exists_mkHHCohom β with ⟨g, hg, rfl⟩
  rcases exists_mkHHCohom γ with ⟨h, hh, rfl⟩
  have h1 : ((-1 : R) ^ (m * p)) •
      hhGerstenhaberBracket R A (m + n) p
        (hhGerstenhaberBracket R A m n (mkHHCohom f hf) (mkHHCohom g hg)) (mkHHCohom h hh) =
      mkHHCohom (((-1 : R) ^ (m * p)) •
        gerstenhaberBracket R A (m + n) p (gerstenhaberBracket R A m n f g) h)
        (Submodule.smul_mem _ _
          (cocycles_gerstenhaber_mem_cocycles
            (cocycles_gerstenhaber_mem_cocycles hf hg) hh)) := by
    rw [hhGerstenhaber_nested_mk m n p f hf g hg h hh, smul_mkHHCohom]
  have h2 := hhGerstenhaber_cast_nested_mk n p m (m + n + p + 1)
    (by omega : n + p + m + 1 = m + n + p + 1) g hg h hh f hf
  have h3 := hhGerstenhaber_cast_nested_mk p m n (m + n + p + 1)
    (by omega : p + m + n + 1 = m + n + p + 1) h hh f hf g hg
  rw [h1, h2, h3]
  exact mkHHCohom_add3_eq_zero _ _ _ (gerstenhaberBracket_jacobi R A m n p f g h)

end GerstenhaberAlgebra

/-! ## §4. `HH^0 ≃ Z(A)` & Morita Invariance, `HH^1 ≃ OuterDer` & Degree-1 HKR, and `HH^2` Deformations -/

section LowDegreeAndMorita

/-- Canonical `R`-linear equivalence `cochain0Equiv : C^0(R, A) ≃ₗ[R] A` (`f ↦ f Fin.elim0`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `C^0(R, A) ≃ₗ[R] A`. -/
def cochain0Equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildCochain R A 0 ≃ₗ[R] A where
  toFun f := f Fin.elim0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun a := constZeroCochain R A a
  left_inv f := by
    ext x
    dsimp only [constZeroCochain, MultilinearMap.coe_mk]
    congr 1
    funext k
    exact Fin.elim0 k
  right_inv _ := rfl

/-- Canonical `R`-linear equivalence `cochain1Equiv : C^1(R, A) ≃ₗ[R] (A →ₗ[R] A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `C^1(R, A) ≃ₗ[R] (A →ₗ[R] A)`. -/
def cochain1Equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildCochain R A 1 ≃ₗ[R] (A →ₗ[R] A) :=
  { toFun := fun f =>
      { toFun := fun a => f (fun _ => a)
        map_add' := fun a b => by
          have h : (fun _ : Fin 1 => a + b) = Function.update (fun _ : Fin 1 => a) 0 (a + b) := by
            funext k; rw [Fin.eq_zero k]; simp
          have ha : (fun _ : Fin 1 => a) = Function.update (fun _ : Fin 1 => a) 0 a := by
            funext k; rw [Fin.eq_zero k]; simp
          have hb : (fun _ : Fin 1 => b) = Function.update (fun _ : Fin 1 => a) 0 b := by
            funext k; rw [Fin.eq_zero k]; simp
          rw [h, f.map_update_add, ← ha, ← hb]
        map_smul' := fun r a => by
          have h : (fun _ : Fin 1 => r • a) = Function.update (fun _ : Fin 1 => a) 0 (r • a) := by
            funext k; rw [Fin.eq_zero k]; simp
          have ha : (fun _ : Fin 1 => a) = Function.update (fun _ : Fin 1 => a) 0 a := by
            funext k; rw [Fin.eq_zero k]; simp
          rw [h, f.map_update_smul, ← ha, RingHom.id_apply] }
    map_add' := fun _ _ => by ext; rfl
    map_smul' := fun _ _ => by ext; rfl
    invFun := fun D =>
      { toFun := fun x => D (x 0)
        map_update_add' := fun x m u v => by
          rw [Fin.eq_zero m]
          simp [map_add]
        map_update_smul' := fun x m r u => by
          rw [Fin.eq_zero m]
          simp [map_smul] }
    left_inv := fun f => by
      ext x
      dsimp only [LinearMap.coe_mk, AddHom.coe_mk, MultilinearMap.coe_mk]
      congr 1
      funext k
      rw [Fin.eq_zero k]
    right_inv := fun _ => by ext; rfl }

/-- Explicit formula for `δ^0` under `cochain0Equiv` and `cochain1Equiv`:
`cochain1Equiv (δ^0 f) x = x * (cochain0Equiv f) - (cochain0Equiv f) * x`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `(δ^0 a)(x) = x a - a x`. -/
theorem cochain1Equiv_coboundary_zero (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (f : HochschildCochain R A 0) (x : A) :
    cochain1Equiv R A (hochschildCoboundary R A 0 f) x =
      x * cochain0Equiv R A f - cochain0Equiv R A f * x := by
  have hev : cochain1Equiv R A (hochschildCoboundary R A 0 f) x =
      evalNat (hochschildCoboundary R A 0 f) (fun _ => x) := rfl
  rw [hev]
  unfold hochschildCoboundary
  rw [Fin.sum_univ_two]
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one,
    pow_zero, pow_one, one_smul, neg_one_smul, evalNat_add, evalNat_neg]
  rw [evalNat_coface_zero 0 0 rfl f (fun _ => x), evalNat_coface_last 0 1 rfl f (fun _ => x)]
  have hf0 : evalNat f (fun _ => x) = cochain0Equiv R A f := by
    change f (fun k : Fin 0 => (fun _ : ℕ => x) k.val) = f Fin.elim0
    congr 1
    funext k
    exact Fin.elim0 k
  rw [hf0, sub_eq_add_neg]

/-- Characterization of `Z^0(R, A)`: `f ∈ Z^0(R, A) ↔ cochain0Equiv R A f ∈ Subalgebra.center R A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `Z^0(R, A) = Z(A)`. -/
theorem mem_hochschildCocycles_zero_iff (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (f : HochschildCochain R A 0) :
    f ∈ hochschildCocycles R A 0 ↔ cochain0Equiv R A f ∈ Subalgebra.center R A := by
  rw [hochschildCocycles, LinearMap.mem_ker, Subalgebra.mem_center_iff]
  constructor
  · intro hf x
    have hx := congrArg (fun D => cochain1Equiv R A D x) hf
    (try dsimp only at hx)
    rw [map_zero, LinearMap.zero_apply, cochain1Equiv_coboundary_zero, sub_eq_zero] at hx
    exact hx
  · intro hcenter
    apply (cochain1Equiv R A).injective
    rw [map_zero]
    ext x
    rw [LinearMap.zero_apply, cochain1Equiv_coboundary_zero, hcenter x, sub_self]

/-- **Degree-0 Cohomology Center Isomorphism (`hh0CohomEquivCenter`):**
`HH^0(R, A) ≃ₗ[R] Subalgebra.center R A` over every `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `HH^0(R, A) ≃ₗ[R] Z(A)`. -/
noncomputable def hh0CohomEquivCenter (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HHCohom R A 0 ≃ₗ[R] Subalgebra.center R A :=
  { toFun := fun ⟨q, hq⟩ =>
      ⟨Submodule.liftQ (hochschildCoboundaries R A 0) (cochain0Equiv R A).toLinearMap
          (by dsimp only [hochschildCoboundaries]; exact bot_le) q,
        by
          rcases hq with ⟨f, hf, rfl⟩
          exact (mem_hochschildCocycles_zero_iff R A f).mp hf⟩
    map_add' := fun ⟨q1, _⟩ ⟨q2, _⟩ => by
      apply Subtype.ext
      exact map_add _ q1 q2
    map_smul' := fun r ⟨q, _⟩ => by
      apply Subtype.ext
      exact map_smul _ r q
    invFun := fun ⟨z, hz⟩ =>
      mkHHCohom ((cochain0Equiv R A).symm z) (by
        rw [mem_hochschildCocycles_zero_iff, LinearEquiv.apply_symm_apply]
        exact hz)
    left_inv := fun ⟨_, ⟨f, hf, rfl⟩⟩ => by
      apply Subtype.ext
      change (hochschildCoboundaries R A 0).mkQ ((cochain0Equiv R A).symm (cochain0Equiv R A f)) =
        (hochschildCoboundaries R A 0).mkQ f
      rw [LinearEquiv.symm_apply_apply]
    right_inv := fun ⟨z, _⟩ => by
      apply Subtype.ext
      exact (cochain0Equiv R A).apply_symm_apply z }

/-! ### Degree-0 Cohomology Morita Matrix Invariance (`HH^0(R, M_k(A)) ≃ₗ[R] HH^0(R, A)`) -/

private def elemMat {k : ℕ} {A : Type*} [Zero A] (i j : Fin k) (a : A) :
    Matrix (Fin k) (Fin k) A :=
  fun r c => if r = i ∧ c = j then a else 0

private def scalarDiagMatrix {k : ℕ} {A : Type*} [Zero A] (a : A) :
    Matrix (Fin k) (Fin k) A :=
  fun r c => if r = c then a else 0

/-- **Center of a Matrix Ring (`centerMatrixEquiv`):**
For every `[CommRing R] [Ring A] [Algebra R A]` and `k ≥ 1` (`[NeZero k]`),
`Subalgebra.center R (Matrix (Fin k) (Fin k) A) ≃ₗ[R] Subalgebra.center R A` via `M ↦ M 0 0`
and `z ↦ z · I_k`.

    TODO upstream: `Mathlib.Data.Matrix.Basic` — `Z(M_k(A)) ≃ₗ[R] Z(A)` for `k ≥ 1`. -/
def centerMatrixEquiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] :
    Subalgebra.center R (Matrix (Fin k) (Fin k) A) ≃ₗ[R] Subalgebra.center R A where
  toFun := fun ⟨M, hM⟩ =>
    ⟨M 0 0, by
      rw [Subalgebra.mem_center_iff] at hM ⊢
      intro a
      have hcomm := congrFun (congrFun (hM (elemMat 0 0 a)) 0) 0
      simp only [Matrix.mul_apply, elemMat] at hcomm
      rw [Finset.sum_eq_single (0 : Fin k)] at hcomm
      · symm at hcomm
        rw [Finset.sum_eq_single (0 : Fin k)] at hcomm
        · simpa using hcomm.symm
        · intro x _ hx0; simp [hx0]
        · intro h0; exact absurd (Finset.mem_univ (0 : Fin k)) h0
      · intro x _ hx0; simp [hx0]
      · intro h0; exact absurd (Finset.mem_univ (0 : Fin k)) h0⟩
  map_add' := fun _ _ => rfl
  map_smul' := fun _ _ => rfl
  invFun := fun ⟨z, hz⟩ =>
    ⟨scalarDiagMatrix z, by
      rw [Subalgebra.mem_center_iff] at hz ⊢
      intro N
      ext r c
      simp only [Matrix.mul_apply, scalarDiagMatrix]
      rw [Finset.sum_eq_single c, Finset.sum_eq_single r]
      · simp [hz (N r c)]
      · intro x _ hxr; simp [Ne.symm hxr]
      · intro hr; exact absurd (Finset.mem_univ r) hr
      · intro x _ hxc; simp [hxc]
      · intro hc; exact absurd (Finset.mem_univ c) hc⟩
  left_inv := fun ⟨M, hM⟩ => by
    apply Subtype.ext
    rw [Subalgebra.mem_center_iff] at hM
    ext r c
    dsimp only [scalarDiagMatrix]
    by_cases hrc : r = c
    · subst hrc
      rw [if_pos rfl]
      -- Commute `M` with `elemMat 0 r 1` at `(0, r)`
      have hcomm := congrFun (congrFun (hM (elemMat 0 r 1)) 0) r
      simp only [Matrix.mul_apply, elemMat] at hcomm
      rw [Finset.sum_eq_single r] at hcomm
      · symm at hcomm
        rw [Finset.sum_eq_single (0 : Fin k)] at hcomm
        · simpa using hcomm
        · intro x _ hx0; simp [hx0]
        · intro h0; exact absurd (Finset.mem_univ (0 : Fin k)) h0
      · intro x _ hxr; simp [hxr]
      · intro hr; exact absurd (Finset.mem_univ r) hr
    · rw [if_neg hrc]
      -- Commute `M` with `elemMat r r 1` at `(r, c)`
      have hcomm := congrFun (congrFun (hM (elemMat r r 1)) r) c
      simp only [Matrix.mul_apply, elemMat] at hcomm
      rw [Finset.sum_eq_single r] at hcomm
      · symm at hcomm
        have hzero : (∑ x : Fin k, M r x * (if x = r ∧ c = r then (1 : A) else 0)) = 0 := by
          refine Finset.sum_eq_zero fun x _ => ?_
          simp [Ne.symm hrc]
        rw [hzero] at hcomm
        simpa using hcomm
      · intro x _ hxr; simp [hxr]
      · intro hr; exact absurd (Finset.mem_univ r) hr
  right_inv := fun ⟨z, _⟩ => by
    apply Subtype.ext
    dsimp only [scalarDiagMatrix]
    rw [if_pos rfl]

/-- **Degree-0 Cohomology Morita Matrix Invariance (`morita_HH0Cohom_matrix_equiv`):**
For every `[CommRing R]`, every `[Ring A] [Algebra R A]`, and every `k ≥ 1` (`[NeZero k]`),
`HH^0(R, M_k(A)) ≃ₗ[R] HH^0(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Morita` — `HH^0(R, M_k(A)) ≃ₗ[R] HH^0(R, A)`. -/
noncomputable def morita_HH0Cohom_matrix_equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] :
    HHCohom R (Matrix (Fin k) (Fin k) A) 0 ≃ₗ[R] HHCohom R A 0 :=
  (hh0CohomEquivCenter R (Matrix (Fin k) (Fin k) A)).trans
    ((centerMatrixEquiv R A k).trans (hh0CohomEquivCenter R A).symm)

/-! ### `HH^1(R, A) ≃ OuterBimoduleDer` & Characteristic-Free Commutative Degree-1 HKR -/

/-- Associative bimodule `R`-derivations `Der_R(A, A) ⊆ A →ₗ[R] A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — associative bimodule derivation submodule. -/
def bimoduleDerSubmodule (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    Submodule R (A →ₗ[R] A) where
  carrier := {D : A →ₗ[R] A | ∀ a b : A, D (a * b) = D a * b + a * D b}
  zero_mem' := fun _ _ => by simp
  add_mem' := fun {D1 D2} h1 h2 a b => by
    simp only [LinearMap.add_apply, h1 a b, h2 a b, add_mul, mul_add]
    abel
  smul_mem' := fun r {D} hD a b => by
    simp only [LinearMap.smul_apply, hD a b, smul_add, smul_mul_assoc, mul_smul_comm]

/-- Inner derivations `Inn_R(A) = {x ↦ x * z - z * x | z ∈ A} ⊆ A →ₗ[R] A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — inner derivation submodule. -/
def innerDerSubmodule (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    Submodule R (A →ₗ[R] A) :=
  (hochschildCoboundaries R A 1).map (cochain1Equiv R A).toLinearMap

/-- Outer bimodule derivations `Der_R(A, A) / Inn_R(A)` as an `R`-module.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — outer derivation module `Der(A)/Inn(A)`. -/
abbrev OuterBimoduleDer (R A : Type*) [CommRing R] [Ring A] [Algebra R A] : Type _ :=
  ↥((bimoduleDerSubmodule R A).map (innerDerSubmodule R A).mkQ)

/-- Explicit formula for `δ^1` on `C^1(R, A)`:
`(δ^1 f)(a, b) = a * D(b) - D(a * b) + D(a) * b` where `D = cochain1Equiv R A f`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `(δ^1 D)(a, b) = a D(b) - D(a b) + D(a) b`. -/
theorem evalNat_coboundary_one (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (f : HochschildCochain R A 1) (y : ℕ → A) :
    evalNat (hochschildCoboundary R A 1 f) y =
      y 0 * cochain1Equiv R A f (y 1) -
        cochain1Equiv R A f (y 0 * y 1) +
        cochain1Equiv R A f (y 0) * y 1 := by
  unfold hochschildCoboundary
  rw [Fin.sum_univ_three]
  have hp2 : (-1 : R) ^ (2 : ℕ) = 1 := by ring
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one, Fin.val_two,
    pow_zero, pow_one, hp2, one_smul, neg_one_smul, evalNat_add, evalNat_neg]
  rw [evalNat_coface_zero 1 0 rfl f y,
    evalNat_coface_inner 1 1 (by decide) (by decide) f y,
    evalNat_coface_last 1 2 rfl f y]
  have hf_eq : ∀ z : ℕ → A, evalNat f z = cochain1Equiv R A f (z 0) := by
    intro z
    change f (fun k : Fin 1 => z k.val) = f (fun _ : Fin 1 => z 0)
    congr 1; funext k; rw [Fin.eq_zero k]; rfl
  rw [hf_eq, hf_eq, hf_eq]
  dsimp only [Fin.val_one, Nat.sub_self, Nat.zero_add]
  rw [prodStream_of_eq 0 y rfl]
  abel

/-- `f ∈ Z^1(R, A) ↔ cochain1Equiv R A f ∈ bimoduleDerSubmodule R A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `Z^1(R, A) = Der_R(A, A)`. -/
theorem map_hochschildCocycles_one_eq_bimoduleDer
    (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    (hochschildCocycles R A 1).map (cochain1Equiv R A).toLinearMap =
      bimoduleDerSubmodule R A := by
  apply le_antisymm
  · rintro _ ⟨f, hf, rfl⟩
    intro a b
    change hochschildCoboundary R A 1 f = 0 at hf
    let z : ℕ → A
      | 0 => a
      | _ => b
    have hab := congrArg (fun φ => evalNat φ z) hf
    (try dsimp only at hab)
    rw [evalNat_zero, evalNat_coboundary_one] at hab
    simp only [z] at hab
    calc
      cochain1Equiv R A f (a * b)
        = cochain1Equiv R A f (a * b) +
            (a * cochain1Equiv R A f b - cochain1Equiv R A f (a * b) +
              cochain1Equiv R A f a * b) := by rw [hab, add_zero]
      _ = cochain1Equiv R A f a * b + a * cochain1Equiv R A f b := by abel
  · intro D hD
    refine ⟨(cochain1Equiv R A).symm D, ?_, (cochain1Equiv R A).apply_symm_apply D⟩
    change hochschildCoboundary R A 1 ((cochain1Equiv R A).symm D) = 0
    apply cochain_ext_evalNat
    intro y
    rw [evalNat_zero, evalNat_coboundary_one, LinearEquiv.apply_symm_apply, hD (y 0) (y 1)]
    abel

/-- **Degree-1 Cohomology Isomorphism (`hh1CohomEquivOuterDer`):**
`HH^1(R, A) ≃ₗ[R] Der_R(A, A) / Inn_R(A)` over every `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Cochain` — `HH^1(R, A) ≃ₗ[R] Der(A)/Inn(A)`. -/
noncomputable def hh1CohomEquivOuterDer (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HHCohom R A 1 ≃ₗ[R] OuterBimoduleDer R A := by
  let qEquiv : (HochschildCochain R A 1 ⧸ hochschildCoboundaries R A 1) ≃ₗ[R]
      ((A →ₗ[R] A) ⧸ innerDerSubmodule R A) :=
    Submodule.Quotient.equiv (hochschildCoboundaries R A 1) (innerDerSubmodule R A)
      (cochain1Equiv R A) rfl
  exact Submodule.equivMapOfInjective qEquiv.toLinearMap qEquiv.injective
    ((hochschildCocycles R A 1).map (hochschildCoboundaries R A 1).mkQ) ≪≫ₗ
    LinearEquiv.ofEq _ _ (by
      ext x
      simp only [Submodule.mem_map]
      constructor
      · rintro ⟨_, ⟨f, hf, rfl⟩, rfl⟩
        refine ⟨cochain1Equiv R A f, ?_, rfl⟩
        rw [← map_hochschildCocycles_one_eq_bimoduleDer R A]
        exact ⟨f, hf, rfl⟩
      · rintro ⟨D, hD, rfl⟩
        rw [← map_hochschildCocycles_one_eq_bimoduleDer R A] at hD
        rcases hD with ⟨f, hf, rfl⟩
        exact ⟨(hochschildCoboundaries R A 1).mkQ f, ⟨f, hf, rfl⟩, rfl⟩)

/-- Under `cochain1Equiv`, the degree-`(0, 0)` Gerstenhaber bracket `[f, g]_G` on `C^1(R, A)` is the
commutator of `R`-linear maps `D_f ∘ₗ D_g - D_g ∘ₗ D_f`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Gerstenhaber` — `[D_1, D_2]_G = D_1 ∘ D_2 - D_2 ∘ D_1` on `C^1`. -/
theorem cochain1Equiv_gerstenhaberBracket (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (f g : HochschildCochain R A 1) :
    cochain1Equiv R A (gerstenhaberBracket R A 0 0 f g) =
      (cochain1Equiv R A f).comp (cochain1Equiv R A g) -
        (cochain1Equiv R A g).comp (cochain1Equiv R A f) := by
  ext a
  have hev : ∀ φ : HochschildCochain R A 1,
      cochain1Equiv R A φ a = evalNat φ (fun _ => a) := fun _ => rfl
  rw [hev, evalNat_gerstenhaberBracket]
  simp only [Nat.zero_mul, pow_zero, one_smul, LinearMap.sub_apply, LinearMap.comp_apply]
  unfold gerstenhaberCircle
  rw [Fin.sum_univ_one]
  simp only [Fin.val_zero, Nat.zero_mul, pow_zero, one_smul, evalNat_braceInsert]
  have hb : ∀ (u v : HochschildCochain R A 1),
      evalNat u (braceStream 0 0 (evalNat v (fun _ => a)) (fun _ => a)) =
        cochain1Equiv R A u (cochain1Equiv R A v a) := by
    intro u v
    rw [← hev v]
    change u (fun k : Fin 1 => braceStream 0 0 (cochain1Equiv R A v a) (fun _ => a) k.val) =
      u (fun _ : Fin 1 => cochain1Equiv R A v a)
    congr 1; funext k; rw [Fin.eq_zero k]; exact braceStream_of_eq 0 0 _ _ rfl
  rw [hb f g, hb g f]

/-- For commutative `A` (`[CommRing A]`), `δ^0 = 0` (`innerDerSubmodule R A = ⊥`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `δ^0 = 0` for commutative algebras. -/
theorem hochschildCoboundary_zero_of_commRing (R A : Type*) [CommRing R] [CommRing A]
    [Algebra R A] : hochschildCoboundary R A 0 = 0 := by
  apply LinearMap.ext
  intro f
  apply (cochain1Equiv R A).injective
  rw [LinearMap.zero_apply, map_zero]
  ext x
  rw [LinearMap.zero_apply, cochain1Equiv_coboundary_zero, mul_comm x _, sub_self]

/-- Equivalence between `bimoduleDerSubmodule R A` and Mathlib's `Derivation R A A` for
commutative `[CommRing A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `bimoduleDerSubmodule R A ≃ₗ[R] Derivation R A A`. -/
def bimoduleDerEquivDerivation (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    bimoduleDerSubmodule R A ≃ₗ[R] Derivation R A A where
  toFun := fun ⟨D, hD⟩ =>
    Derivation.mk D
      (by
        have h11 := hD 1 1
        rw [mul_one, mul_one, one_mul] at h11
        exact add_eq_left.mp h11.symm)
      (fun a b => by
        rw [hD a b, smul_eq_mul, smul_eq_mul, mul_comm (D a) b, add_comm])
  map_add' := fun _ _ => by ext; rfl
  map_smul' := fun _ _ => by ext; rfl
  invFun := fun D =>
    ⟨D.toLinearMap, fun a b => by
      change D (a * b) = D a * b + a * D b
      rw [D.leibniz a b, smul_eq_mul, smul_eq_mul, mul_comm b (D a), add_comm]⟩
  left_inv := fun ⟨_, _⟩ => by ext; rfl
  right_inv := fun _ => by ext; rfl

/-- **Characteristic-Free Cohomological Degree-1 HKR (`hkr_cohom_deg1_derivation_equiv`):**
For **every** `[CommRing R]` and **every** commutative `R`-algebra `[CommRing A] [Algebra R A]`,
`HH^1(R, A) ≃ₗ[R] Derivation R A A`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `HH^1(R, A) ≃ₗ[R] Der_R(A, A)`. -/
noncomputable def hkr_cohom_deg1_derivation_equiv (R A : Type*)
    [CommRing R] [CommRing A] [Algebra R A] :
    HHCohom R A 1 ≃ₗ[R] Derivation R A A := by
  have hB0 : hochschildCoboundaries R A 1 = ⊥ := by
    dsimp only [hochschildCoboundaries]
    rw [hochschildCoboundary_zero_of_commRing R A, LinearMap.range_zero]
  let z1ToHH : ↥(hochschildCocycles R A 1) ≃ₗ[R] HHCohom R A 1 :=
    { toFun := fun ⟨f, hf⟩ => mkHHCohom f hf
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      invFun := fun ⟨q, hq⟩ =>
        ⟨Submodule.liftQ (hochschildCoboundaries R A 1)
            (LinearMap.id : HochschildCochain R A 1 →ₗ[R] HochschildCochain R A 1)
            (by rw [hB0]; exact bot_le) q,
          by
            rcases hq with ⟨f, hf, rfl⟩
            exact hf⟩
      left_inv := fun ⟨_, _⟩ => rfl
      right_inv := fun ⟨_, ⟨_, _, rfl⟩⟩ => rfl }
  let z1ToBim : ↥(hochschildCocycles R A 1) ≃ₗ[R] ↥(bimoduleDerSubmodule R A) :=
    (Submodule.equivMapOfInjective (cochain1Equiv R A).toLinearMap (cochain1Equiv R A).injective
      (hochschildCocycles R A 1)).trans
      (LinearEquiv.ofEq _ _ (map_hochschildCocycles_one_eq_bimoduleDer R A))
  exact z1ToHH.symm.trans (z1ToBim.trans (bimoduleDerEquivDerivation R A))

/-- **Characteristic-Free Kähler-Dual Degree-1 HKR (`hkr_cohom_deg1_kaehlerDual_equiv`):**
For every `[CommRing R] [CommRing A] [Algebra R A]`, `HH^1(R, A) ≃ₗ[R] (Ω[A⁄R] →ₗ[A] A)`
(identifying `HH^1(R, A)` with algebraic vector fields `Hom_A(Ω¹_{A/R}, A)`)!

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `HH^1(R, A) ≃ₗ[R] Hom_A(Ω¹_{A/R}, A)`. -/
noncomputable def hkr_cohom_deg1_kaehlerDual_equiv (R A : Type*)
    [CommRing R] [CommRing A] [Algebra R A] :
    HHCohom R A 1 ≃ₗ[R] (Ω[A⁄R] →ₗ[A] A) :=
  (hkr_cohom_deg1_derivation_equiv R A).trans
    { toFun := fun D => D.liftKaehlerDifferential
      map_add' := fun D1 D2 => by
        apply LinearMap.ext
        intro ω
        change (D1 + D2).liftKaehlerDifferential ω =
          D1.liftKaehlerDifferential ω + D2.liftKaehlerDifferential ω
        have htop : ω ∈ (⊤ : Submodule A (Ω[A⁄R])) := Submodule.mem_top
        rw [← KaehlerDifferential.span_range_derivation R A] at htop
        refine Submodule.span_induction
          (p := fun w _ => (D1 + D2).liftKaehlerDifferential w =
            D1.liftKaehlerDifferential w + D2.liftKaehlerDifferential w)
          ?_ ?_ ?_ ?_ htop
        · rintro _ ⟨a, rfl⟩
          simp only [Derivation.liftKaehlerDifferential_comp_D, Derivation.add_apply]
        · simp
        · intro x y _ _ hx hy
          simp only [map_add, hx, hy]; abel
        · intro c x _ hx
          simp only [map_smul, hx, smul_add]
      map_smul' := fun r D => by
        apply LinearMap.ext
        intro ω
        change (r • D).liftKaehlerDifferential ω = r • D.liftKaehlerDifferential ω
        have htop : ω ∈ (⊤ : Submodule A (Ω[A⁄R])) := Submodule.mem_top
        rw [← KaehlerDifferential.span_range_derivation R A] at htop
        refine Submodule.span_induction
          (p := fun w _ => (r • D).liftKaehlerDifferential w = r • D.liftKaehlerDifferential w)
          ?_ ?_ ?_ ?_ htop
        · rintro _ ⟨a, rfl⟩
          simp only [Derivation.liftKaehlerDifferential_comp_D, Derivation.smul_apply]
        · simp
        · intro x y _ _ hx hy
          simp only [map_add, hx, hy, smul_add]
        · intro c x _ hx
          simp only [map_smul, hx, smul_comm r c]
      invFun := fun φ => φ.compDer (KaehlerDifferential.D R A)
      left_inv := fun D => by
        ext a
        exact Derivation.liftKaehlerDifferential_comp_D D a
      right_inv := fun φ => by
        apply LinearMap.ext
        intro ω
        have htop : ω ∈ (⊤ : Submodule A (Ω[A⁄R])) := Submodule.mem_top
        rw [← KaehlerDifferential.span_range_derivation R A] at htop
        refine Submodule.span_induction
          (p := fun w _ => (φ.compDer (KaehlerDifferential.D R A)).liftKaehlerDifferential w = φ w)
          ?_ ?_ ?_ ?_ htop
        · rintro _ ⟨a, rfl⟩
          rw [Derivation.liftKaehlerDifferential_comp_D]
          rfl
        · simp
        · intro x y _ _ hx hy
          simp only [map_add, hx, hy]
        · intro c x _ hx
          simp only [map_smul, hx] }

/-! ### `HH^2(R, A)` & Square-Zero Infinitesimal Deformation Classification on `A × A` -/

/-- Deformed product `⋆_c` on `A × A` (`A[ε]/(ε²)`) determined by a `2`-cochain `c ∈ C^2(R, A)`:
`(a_1, b_1) ⋆_c (a_2, b_2) = (a_1 * a_2, a_1 * b_2 + b_1 * a_2 + c(a_1, a_2))`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Deformation` — square-zero deformed product `⋆_c`. -/
def starMul {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (c : HochschildCochain R A 2) (x y : A × A) : A × A :=
  (x.1 * y.1, x.1 * y.2 + x.2 * y.1 + c (fun i => if i.val = 0 then x.1 else y.1))

private theorem evalNat_coboundary_two {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (c : HochschildCochain R A 2) (y : ℕ → A) :
    evalNat (hochschildCoboundary R A 2 c) y =
      y 0 * c (fun i => if i.val = 0 then y 1 else y 2) -
        c (fun i => if i.val = 0 then y 0 * y 1 else y 2) +
        c (fun i => if i.val = 0 then y 0 else y 1 * y 2) -
        c (fun i => if i.val = 0 then y 0 else y 1) * y 2 := by
  unfold hochschildCoboundary
  rw [Fin.sum_univ_four]
  have hp0 : (-1 : R) ^ ((0 : Fin 4) : ℕ) = 1 := by norm_num
  have hp1 : (-1 : R) ^ ((1 : Fin 4) : ℕ) = -1 := by norm_num
  have hp2 : (-1 : R) ^ ((2 : Fin 4) : ℕ) = 1 := by norm_num
  have hp3 : (-1 : R) ^ ((3 : Fin 4) : ℕ) = -1 := by norm_num
  simp only [LinearMap.add_apply, LinearMap.smul_apply, hp0, hp1, hp2, hp3,
    one_smul, neg_one_smul, evalNat_add, evalNat_neg]
  rw [evalNat_coface_zero 2 0 rfl c y,
    evalNat_coface_inner 2 1 (by decide) (by decide) c y,
    evalNat_coface_inner 2 2 (by decide) (by decide) c y,
    evalNat_coface_last 2 3 rfl c y]
  have hc_pair : ∀ z : ℕ → A, evalNat c z = c (fun i => if i.val = 0 then z 0 else z 1) := by
    intro z
    unfold evalNat
    congr 1; funext ⟨k, hk⟩
    rcases k with _ | _ | k
    · rfl
    · rfl
    · omega
  rw [hc_pair, hc_pair, hc_pair, hc_pair]
  change y 0 * c (fun i => if i.val = 0 then y 1 else y 2) +
      -(c (fun i => if i.val = 0 then prodStream 0 y 0 else prodStream 0 y 1)) +
      c (fun i => if i.val = 0 then prodStream 1 y 0 else prodStream 1 y 1) +
      -(c (fun i => if i.val = 0 then y 0 else y 1) * y 2) = _
  rw [prodStream_of_eq 0 y rfl, prodStream_of_gt 0 y (by omega),
    prodStream_of_lt 1 y (by omega), prodStream_of_eq 1 y rfl]
  abel

/-- **Gerstenhaber Square-Zero Deformation Associativity Theorem (`starMul_assoc_iff_cocycle2`):**
Over **every** `[CommRing R] [Ring A] [Algebra R A]`, the deformed product `starMul c` on `A × A`
is associative if and only if `c ∈ Z^2(R, A)` (`δ^2 c = 0`)!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Deformation` — associativity of `⋆_c` iff `δ^2 c = 0`. -/
theorem starMul_assoc_iff_cocycle2 (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (c : HochschildCochain R A 2) :
    (∀ u v w : A × A, starMul c (starMul c u v) w = starMul c u (starMul c v w)) ↔
      c ∈ hochschildCocycles R A 2 := by
  rw [hochschildCocycles, LinearMap.mem_ker]
  constructor
  · intro hassoc
    apply cochain_ext_evalNat
    intro y
    rw [evalNat_zero, evalNat_coboundary_two]
    have h := congrArg Prod.snd (hassoc (y 0, 0) (y 1, 0) (y 2, 0))
    dsimp only [starMul] at h
    simp only [mul_zero, zero_mul, zero_add, add_zero] at h
    -- `h : c(y0 * y1, y2) = y0 * c(y1, y2) + c(y0, y1) * y2 + c(y0, y1 * y2)` -> check!
    -- Wait: `(starMul c (y0, 0) (y1, 0)) = (y0 * y1, c(y0, y1))`, so LHS.snd = `c(y0, y1) * y2 + c(y0 * y1, y2)`,
    -- RHS.snd = `y0 * c(y1, y2) + c(y0, y1 * y2)`!
    calc
      y 0 * c (fun i => if i.val = 0 then y 1 else y 2) -
          c (fun i => if i.val = 0 then y 0 * y 1 else y 2) +
          c (fun i => if i.val = 0 then y 0 else y 1 * y 2) -
          c (fun i => if i.val = 0 then y 0 else y 1) * y 2
        = (y 0 * c (fun i => if i.val = 0 then y 1 else y 2) +
            c (fun i => if i.val = 0 then y 0 else y 1 * y 2)) -
          (c (fun i => if i.val = 0 then y 0 else y 1) * y 2 +
            c (fun i => if i.val = 0 then y 0 * y 1 else y 2)) := by abel
      _ = 0 := by rw [← h, sub_self]
  · intro hc u v w
    ext
    · dsimp only [starMul]
      exact mul_assoc u.1 v.1 w.1
    · dsimp only [starMul]
      let y : ℕ → A
        | 0 => u.1
        | 1 => v.1
        | _ => w.1
      have hy := congrArg (fun φ => evalNat φ y) hc
      (try dsimp only at hy)
      rw [evalNat_zero, evalNat_coboundary_two] at hy
      simp only [y] at hy
      -- `hy : u.1 * c(v.1, w.1) - c(u.1 * v.1, w.1) + c(u.1, v.1 * w.1) - c(u.1, v.1) * w.1 = 0`
      calc
        (u.1 * v.1) * w.2 + (u.1 * v.2 + u.2 * v.1 +
            c (fun i => if i.val = 0 then u.1 else v.1)) * w.1 +
            c (fun i => if i.val = 0 then u.1 * v.1 else w.1)
          = ((u.1 * v.1) * w.2 + (u.1 * v.2 + u.2 * v.1 +
              c (fun i => if i.val = 0 then u.1 else v.1)) * w.1 +
              c (fun i => if i.val = 0 then u.1 * v.1 else w.1)) +
            (u.1 * c (fun i => if i.val = 0 then v.1 else w.1) -
              c (fun i => if i.val = 0 then u.1 * v.1 else w.1) +
              c (fun i => if i.val = 0 then u.1 else v.1 * w.1) -
              c (fun i => if i.val = 0 then u.1 else v.1) * w.1) := by rw [hy, add_zero]
        _ = u.1 * (v.1 * w.2 + v.2 * w.1 +
              c (fun i => if i.val = 0 then v.1 else w.1)) + u.2 * (v.1 * w.1) +
            c (fun i => if i.val = 0 then u.1 else v.1 * w.1) := by noncomm_ring

/-- Gauge shear `(a, b) ↦ (a, b + φ(a))` on `A × A` associated to `φ ∈ C^1(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Deformation` — deformation gauge shear. -/
def gaugeShear {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (φ : HochschildCochain R A 1) (x : A × A) : A × A :=
  (x.1, x.2 + cochain1Equiv R A φ x.1)

/-- **Deformation Gauge Equivalence Theorem (`starMul_gaugeEquiv_iff_coboundary2`):**
`gaugeShear φ` intertwines `starMul c'` and `starMul c`
(`∀ x y, gaugeShear φ (starMul c' x y) = starMul c (gaugeShear φ x) (gaugeShear φ y)`)
if and only if `c' - c = hochschildCoboundary R A 1 φ`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Deformation` — gauge equivalence iff `c' - c = δ^1 φ`. -/
theorem starMul_gaugeEquiv_iff_coboundary2 (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (c c' : HochschildCochain R A 2) (φ : HochschildCochain R A 1) :
    (∀ x y : A × A,
        gaugeShear φ (starMul c' x y) = starMul c (gaugeShear φ x) (gaugeShear φ y)) ↔
      c' - c = hochschildCoboundary R A 1 φ := by
  constructor
  · intro hgauge
    apply cochain_ext_evalNat
    intro y
    rw [evalNat_sub, evalNat_coboundary_one]
    have hc_pair : ∀ (w : HochschildCochain R A 2),
        evalNat w y = w (fun i => if i.val = 0 then y 0 else y 1) := by
      intro w
      unfold evalNat
      congr 1; funext ⟨k, hk⟩
      rcases k with _ | _ | k
      · rfl
      · rfl
      · omega
    rw [hc_pair c', hc_pair c]
    have h := congrArg Prod.snd (hgauge (y 0, 0) (y 1, 0))
    dsimp only [gaugeShear, starMul] at h
    simp only [mul_zero, zero_mul, zero_add] at h
    -- `h : c'(y0, y1) + φ(y0 * y1) = y0 * φ(y1) + φ(y0) * y1 + c(y0, y1)`
    calc
      c' (fun i => if i.val = 0 then y 0 else y 1) -
          c (fun i => if i.val = 0 then y 0 else y 1)
        = (c' (fun i => if i.val = 0 then y 0 else y 1) +
            cochain1Equiv R A φ (y 0 * y 1)) -
          (cochain1Equiv R A φ (y 0 * y 1) +
            c (fun i => if i.val = 0 then y 0 else y 1)) := by abel
      _ = y 0 * cochain1Equiv R A φ (y 1) -
            cochain1Equiv R A φ (y 0 * y 1) +
            cochain1Equiv R A φ (y 0) * y 1 := by rw [h]; abel
  · intro hdiff x y
    ext
    · rfl
    · dsimp only [gaugeShear, starMul]
      let z : ℕ → A
        | 0 => x.1
        | _ => y.1
      have hz := congrArg (fun ψ => evalNat ψ z) hdiff
      (try dsimp only at hz)
      rw [evalNat_sub, evalNat_coboundary_one] at hz
      have hc_pair : ∀ (w : HochschildCochain R A 2),
          evalNat w z = w (fun i => if i.val = 0 then x.1 else y.1) := by
        intro w
        unfold evalNat
        congr 1; funext ⟨k, hk⟩
        rcases k with _ | _ | k
        · rfl
        · rfl
        · omega
      rw [hc_pair c', hc_pair c] at hz
      simp only [z] at hz
      calc
        x.1 * y.2 + x.2 * y.1 + c' (fun i => if i.val = 0 then x.1 else y.1) +
            cochain1Equiv R A φ (x.1 * y.1)
          = x.1 * y.2 + x.2 * y.1 +
              ((c' (fun i => if i.val = 0 then x.1 else y.1) -
                  c (fun i => if i.val = 0 then x.1 else y.1)) +
                c (fun i => if i.val = 0 then x.1 else y.1)) +
              cochain1Equiv R A φ (x.1 * y.1) := by abel
        _ = x.1 * (y.2 + cochain1Equiv R A φ y.1) +
              (x.2 + cochain1Equiv R A φ x.1) * y.1 +
              c (fun i => if i.val = 0 then x.1 else y.1) := by
            rw [hz]; noncomm_ring

end LowDegreeAndMorita

/-! ## §5. Polynomial Cohomological HKR & Witt / Schouten Vector-Field Bracket on `R[X]` -/

section PolynomialCohomHKR

/-- Algebraic `R`-derivation `∂_X = Polynomial.derivative` packaged as `Derivation R R[X] R[X]`.

    TODO upstream: `Mathlib.RingTheory.Kaehler.Polynomial` — `Polynomial.derivative` as `Derivation`. -/
noncomputable def polyDerivativeDer (R : Type*) [CommRing R] :
    Derivation R (Polynomial R) (Polynomial R) :=
  Derivation.mk Polynomial.derivative Polynomial.derivative_one
    (fun f g => by
      rw [Polynomial.derivative_mul]
      simp only [smul_eq_mul]
      ring)

private theorem derivation_polynomial_ext {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] [Module (Polynomial R) M] [IsScalarTower R (Polynomial R) M]
    {D1 D2 : Derivation R (Polynomial R) M} (hX : D1 Polynomial.X = D2 Polynomial.X) :
    D1 = D2 := by
  ext p
  refine Polynomial.induction_on' p ?_ ?_
  · intro f g hf hg
    rw [map_add, map_add, hf, hg]
  · intro m c
    have hmon : Polynomial.monomial m c = c • (Polynomial.X ^ m) := by
      rw [Algebra.smul_def, Polynomial.algebraMap_eq, Polynomial.C_mul_X_pow_eq_monomial]
    rw [hmon, D1.map_smul, D2.map_smul]
    clear hmon
    congr 1
    induction m with
    | zero =>
      simp only [pow_zero, D1.map_one_eq_zero, D2.map_one_eq_zero]
    | succ k ih =>
      rw [pow_succ, D1.leibniz, D2.leibniz, ih, hX]

/-- `R[X]`-linear equivalence `Derivation R R[X] R[X] ≃ₗ[R[X]] R[X]` sending `D ↦ D(X)` and
`p ↦ p • ∂_X`.

    TODO upstream: `Mathlib.RingTheory.Derivation.Polynomial` — `Der_R(R[X], R[X]) ≃ₗ[R[X]] R[X]`. -/
noncomputable def derivationPolynomialEquiv (R : Type*) [CommRing R] :
    Derivation R (Polynomial R) (Polynomial R) ≃ₗ[Polynomial R] Polynomial R where
  toFun D := D Polynomial.X
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun p := p • polyDerivativeDer R
  left_inv D := by
    apply derivation_polynomial_ext
    change D Polynomial.X * Polynomial.derivative Polynomial.X = D Polynomial.X
    rw [Polynomial.derivative_X, mul_one]
  right_inv p := by
    change p * Polynomial.derivative Polynomial.X = p
    rw [Polynomial.derivative_X, mul_one]

/-- **Polynomial Degree-0 Cohomological HKR (`hh0Cohom_polynomial_equiv`):**
`HH^0(R, R[X]) ≃ₗ[R] R[X]` over every `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH^0(R, R[X]) ≃ₗ[R] R[X]`. -/
noncomputable def hh0Cohom_polynomial_equiv (R : Type*) [CommRing R] :
    HHCohom R (Polynomial R) 0 ≃ₗ[R] Polynomial R :=
  (hh0CohomEquivCenter R (Polynomial R)).trans
    { toFun := fun ⟨p, _⟩ => p
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      invFun := fun p => ⟨p, by rw [Subalgebra.mem_center_iff]; intro q; exact mul_comm q p⟩
      left_inv := fun ⟨_, _⟩ => rfl
      right_inv := fun _ => rfl }

/-- **Polynomial Degree-1 Cohomological HKR (`hh1Cohom_polynomial_equiv`):**
`HH^1(R, R[X]) ≃ₗ[R] R[X]` over **every** `[CommRing R]`, identifying `⟦p ∂_X⟧ ↦ p`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH^1(R, R[X]) ≃ₗ[R] R[X]`. -/
noncomputable def hh1Cohom_polynomial_equiv (R : Type*) [CommRing R] :
    HHCohom R (Polynomial R) 1 ≃ₗ[R] Polynomial R :=
  (hkr_cohom_deg1_derivation_equiv R (Polynomial R)).trans
    ((derivationPolynomialEquiv R).restrictScalars R)

/-- Dual Koszul cochain module `KoszulCochain R n := Hom_{R[X]^e}(Koszul_n, R[X])` (`R[X]` in
degrees `0, 1` and `PUnit` for `n ≥ 2`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — dual Koszul cochain module of `R[X]`. -/
@[reducible] def KoszulCochain (R : Type*) [CommRing R] : ℕ → Type _
  | 0 => Polynomial R
  | 1 => Polynomial R
  | _ + 2 => PUnit

noncomputable instance instAddCommGroupKoszulCochain (R : Type*) [CommRing R] :
    ∀ n : ℕ, AddCommGroup (KoszulCochain R n)
  | 0 => inferInstanceAs (AddCommGroup (Polynomial R))
  | 1 => inferInstanceAs (AddCommGroup (Polynomial R))
  | _ + 2 => inferInstanceAs (AddCommGroup PUnit)

noncomputable instance instModuleKoszulCochain (R : Type*) [CommRing R] :
    ∀ n : ℕ, Module R (KoszulCochain R n)
  | 0 => inferInstanceAs (Module R (Polynomial R))
  | 1 => inferInstanceAs (Module R (Polynomial R))
  | _ + 2 => inferInstanceAs (Module R PUnit)

/-- Dual Koszul coboundary `koszulCochainDiff R n : KoszulCochain R n →ₗ[R] KoszulCochain R (n + 1)`
induced by `X ⊗ 1 - 1 ⊗ X` (`p ↦ X * p - p * X = 0` in degree `0 → 1`, and `0` in higher degrees).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — vanishing dual Koszul coboundary on `R[X]`. -/
noncomputable def koszulCochainDiff (R : Type*) [CommRing R] :
    ∀ n : ℕ, KoszulCochain R n →ₗ[R] KoszulCochain R (n + 1)
  | 0 =>
      { toFun := fun (p : Polynomial R) => (Polynomial.X * p - p * Polynomial.X : Polynomial R)
        map_add' := fun (p q : Polynomial R) => by
          change Polynomial.X * (p + q) - (p + q) * Polynomial.X =
            (Polynomial.X * p - p * Polynomial.X) + (Polynomial.X * q - q * Polynomial.X)
          ring
        map_smul' := fun r (p : Polynomial R) => by
          change Polynomial.X * (r • p) - (r • p) * Polynomial.X =
            r • (Polynomial.X * p - p * Polynomial.X)
          simp only [smul_sub, mul_smul_comm, smul_mul_assoc] }
  | _ + 1 => 0

theorem koszulCochainDiff_eq_zero (R : Type*) [CommRing R] :
    ∀ n : ℕ, koszulCochainDiff R n = 0
  | 0 => by
      apply LinearMap.ext
      intro (p : Polynomial R)
      change Polynomial.X * p - p * Polynomial.X = 0
      ring
  | _ + 1 => rfl

/-- Dual Koszul `n`-coboundaries `KoszulCoboundaries R n ⊆ KoszulCochain R n`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — dual Koszul coboundary submodule. -/
noncomputable def KoszulCoboundaries (R : Type*) [CommRing R] :
    ∀ n : ℕ, Submodule R (KoszulCochain R n)
  | 0 => ⊥
  | m + 1 => LinearMap.range (koszulCochainDiff R m)

/-- Dual Koszul cohomology `KoszulHHCohom R n` of `R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — dual Koszul cohomology of `R[X]`. -/
abbrev KoszulHHCohom (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  ↥((LinearMap.ker (koszulCochainDiff R n)).map (KoszulCoboundaries R n).mkQ)

/-- **Vanishing Higher Dual Koszul Cohomology (`koszulHHCohom_higher_subsingleton`):**
For all `n : ℕ`, `KoszulHHCohom R (n + 2)` is a `Subsingleton` (`∧^n T_{R[X]/R} = 0` for `n ≥ 2`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH^n(R, R[X]) = 0` for `n ≥ 2`. -/
theorem koszulHHCohom_higher_subsingleton (R : Type*) [CommRing R] (n : ℕ) :
    Subsingleton (KoszulHHCohom R (n + 2)) :=
  ⟨fun a b => Subtype.ext <|
    Quotient.inductionOn₂' a.val b.val fun x y =>
      congrArg (Quotient.mk'' ·) (Subsingleton.elim x y)⟩

/-- **Polynomial Witt / Schouten Vector-Field Bracket Theorem (`polynomial_gerstenhaber_witt_bracket`):**
Under `hh1Cohom_polynomial_equiv : HH^1(R, R[X]) ≃ₗ[R] R[X]`, the cohomology Gerstenhaber bracket
`hhGerstenhaberBracket R R[X] 0 0` corresponds identically to the algebraic Witt / vector-field
Lie bracket `[p ∂_X, q ∂_X] = (p * q' - q * p') ∂_X` over **every** `[CommRing R]`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — Gerstenhaber bracket on `HH^1(R, R[X])` equals Witt bracket. -/
theorem polynomial_gerstenhaber_witt_bracket (R : Type*) [CommRing R] (p q : Polynomial R) :
    hh1Cohom_polynomial_equiv R
        (hhGerstenhaberBracket R (Polynomial R) 0 0
          ((hh1Cohom_polynomial_equiv R).symm p)
          ((hh1Cohom_polynomial_equiv R).symm q)) =
      p * Polynomial.derivative q - q * Polynomial.derivative p := by
  let fp : HochschildCochain R (Polynomial R) 1 :=
    (cochain1Equiv R (Polynomial R)).symm ((p • polyDerivativeDer R).toLinearMap)
  let fq : HochschildCochain R (Polynomial R) 1 :=
    (cochain1Equiv R (Polynomial R)).symm ((q • polyDerivativeDer R).toLinearMap)
  have hfp_z : fp ∈ hochschildCocycles R (Polynomial R) 1 := by
    have hmem : cochain1Equiv R (Polynomial R) fp ∈ bimoduleDerSubmodule R (Polynomial R) := by
      rw [LinearEquiv.apply_symm_apply]
      exact ((bimoduleDerEquivDerivation R (Polynomial R)).symm (p • polyDerivativeDer R)).property
    rw [← map_hochschildCocycles_one_eq_bimoduleDer R (Polynomial R)] at hmem
    rcases hmem with ⟨f', hf', heq⟩
    rwa [← (cochain1Equiv R (Polynomial R)).injective heq]
  have hfq_z : fq ∈ hochschildCocycles R (Polynomial R) 1 := by
    have hmem : cochain1Equiv R (Polynomial R) fq ∈ bimoduleDerSubmodule R (Polynomial R) := by
      rw [LinearEquiv.apply_symm_apply]
      exact ((bimoduleDerEquivDerivation R (Polynomial R)).symm (q • polyDerivativeDer R)).property
    rw [← map_hochschildCocycles_one_eq_bimoduleDer R (Polynomial R)] at hmem
    rcases hmem with ⟨f', hf', heq⟩
    rwa [← (cochain1Equiv R (Polynomial R)).injective heq]
  have hsymm : ∀ (r : Polynomial R) (fr : HochschildCochain R (Polynomial R) 1)
      (hfr : fr ∈ hochschildCocycles R (Polynomial R) 1),
      cochain1Equiv R (Polynomial R) fr = (r • polyDerivativeDer R).toLinearMap →
      (hh1Cohom_polynomial_equiv R).symm r = mkHHCohom fr hfr := by
    intro r fr hfr hfr_eq
    apply (hh1Cohom_polynomial_equiv R).injective
    rw [LinearEquiv.apply_symm_apply]
    symm
    change (cochain1Equiv R (Polynomial R) fr) Polynomial.X = r
    rw [hfr_eq]
    change r * Polynomial.derivative Polynomial.X = r
    rw [Polynomial.derivative_X, mul_one]
  have hsymm_p : (hh1Cohom_polynomial_equiv R).symm p = mkHHCohom fp hfp_z :=
    hsymm p fp hfp_z (LinearEquiv.apply_symm_apply _ _)
  have hsymm_q : (hh1Cohom_polynomial_equiv R).symm q = mkHHCohom fq hfq_z :=
    hsymm q fq hfq_z (LinearEquiv.apply_symm_apply _ _)
  rw [hsymm_p, hsymm_q, hhGerstenhaberBracket_mk]
  change (cochain1Equiv R (Polynomial R)
      (gerstenhaberBracket R (Polynomial R) 0 0 fp fq)) Polynomial.X =
    p * Polynomial.derivative q - q * Polynomial.derivative p
  rw [cochain1Equiv_gerstenhaberBracket, LinearEquiv.apply_symm_apply,
    LinearEquiv.apply_symm_apply]
  change (p • polyDerivativeDer R) ((q • polyDerivativeDer R) Polynomial.X) -
      (q • polyDerivativeDer R) ((p • polyDerivativeDer R) Polynomial.X) =
    p * Polynomial.derivative q - q * Polynomial.derivative p
  have hqX : (q • polyDerivativeDer R) Polynomial.X = q := by
    change q * Polynomial.derivative Polynomial.X = q
    rw [Polynomial.derivative_X, mul_one]
  have hpX : (p • polyDerivativeDer R) Polynomial.X = p := by
    change p * Polynomial.derivative Polynomial.X = p
    rw [Polynomial.derivative_X, mul_one]
  rw [hqX, hpX]
  rfl

end PolynomialCohomHKR

end MathlibExt.HochschildCochainCupAndGerstenhaber

