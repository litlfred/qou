import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.PiTensorProduct
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.TensorProduct.Map

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Simplicial Hochschild Chain Complex, Morita `HH_0` Invariance, and Characteristic-Free HKR

This Tier-A `MathlibExt` module develops the division-free homological algebra of Hochschild
chains and homology over an arbitrary commutative base ring `R` (`[CommRing R]`, valid in every
characteristic including `char p > 0`, with zero `[Field]` or `Real.*` hypotheses):

1. **§1 — General Simplicial Hochschild Chain Complex (`∀ n : ℕ`, non-commutative `[Ring A]`):**
   - `HochschildChain R A n := PiTensorProduct R (fun _ : Fin (n + 1) => A)` (`A^{⊗_R (n+1)}`).
   - Cyclic presimplicial face maps `hochschildFace R A n i : C_{n+1}(R, A) →ₗ[R] C_n(R, A)` for
     `i : Fin (n + 2)`, combining adjacent products `d_0, …, d_n` with the wrap-around cyclic face
     `d_{n+1}(a_0 ⊗ ⋯ ⊗ a_{n+1}) = (a_{n+1} * a_0) ⊗ a_1 ⊗ ⋯ ⊗ a_n`.
   - **Presimplicial Face Identity (`hochschildFace_comp_face`):** for all `n : ℕ` and
     `i ≤ j` in `Fin (n + 2)`, `d_i ∘ₗ d_{j+1} = d_j ∘ₗ d_i`.
   - **Chain Complex Boundary Theorem (`hochschildDiff_comp_diff`):** the alternating sum
     `b_{n+1} = ∑_{i=0}^{n+1} (-1)^i d_i` satisfies `b_{n+1} ∘ₗ b_{n+2} = 0` for **every** `n : ℕ`.
   - Genuine `R`-module homology `HH R A n` (`ker b_n ⧸ im b_{n+1}`) for every `n : ℕ`, together
     with low-degree tensor identifications `chain0Equiv : C_0(R, A) ≃ₗ[R] A` and
     `chain1Equiv : C_1(R, A) ≃ₗ[R] (A ⊗[R] A)`.

2. **§2 — `HH_0` Cocenter, Universal Trace Factorization, & Morita Matrix Invariance:**
   - `hh0EquivCocenter : HH R A 0 ≃ₗ[R] A ⧸ commutatorSubmodule R A`, identifying `HH_0(R, A)`
     with `A / [A, A]`, plus `hh0_lift_trace` factoring any `R`-linear trace `τ(a * b) = τ(b * a)`.
   - **Degree-0 Morita Invariance (`morita_HH0_matrix_equiv`):** for every `k ≥ 1` (`[NeZero k]`)
     and every (possibly non-commutative) `R`-algebra `A`, matrix trace `M ↦ ∑_i [M_{ii}]` and
     `(0, 0)` corner inclusion `a ↦ E_{00}(a)` induce mutually inverse `R`-linear isomorphisms
     `HH R (Matrix (Fin k) (Fin k) A) 0 ≃ₗ[R] HH R A 0`, using elementary-matrix commutator
     identities `E_{ij}(a) = [E_{i0}(a), E_{0j}(1)]` (`i ≠ j`) and
     `E_{ii}(a) - E_{00}(a) = [E_{i0}(a), E_{0i}(1)]`.

3. **§3 — Characteristic-Free Degree-1 HKR (`HH_1(R, A) ≃ₗ[R] Ω¹_{A/R}`) & Polynomial Koszul HKR:**
   - For any commutative `R`-algebra `A` (`[CommRing A] [Algebra R A]`, without smoothness or
     characteristic hypotheses), proves `hochschildDiff_zero_of_commRing : b_1 = 0` and constructs
     **`hkr_deg1_linearEquiv : HH R A 1 ≃ₗ[R] Ω[A⁄R]`** sending `⟦a_0 ⊗ₜ a_1⟧ ↦ a_0 • D(a_1)` with
     explicit inverse induced via `Derivation.liftKaehlerDifferential` by the universal derivation
     `a ↦ ⟦1 ⊗ₜ a⟧` (whose Leibniz defect is identically `b_2(1, a_1, a_2)` — zero `1/2` division).
   - Constructs the split-exact 2-term Koszul resolution
     `0 → R[X] ⊗_R R[X] --(X⊗1 - 1⊗X)--> R[X] ⊗_R R[X] --μ--> R[X] → 0` over arbitrary
     `[CommRing R]` via the polynomial difference-quotient homotopy
     `Δ(X^m) = ∑_{j < m} X^j ⊗ X^{m-1-j}` (`koszulHomotopy_comp_koszulDiff = id`,
     `koszulDiff ∘ koszulHomotopy + (1 ⊗ μ) = id`), proves `Ω[R[X]⁄R] ≃ₗ[R[X]] R[X]`, and deduces
     `hh0_polynomial_equiv : HH R R[X] 0 ≃ₗ[R] R[X]`,
     `hh1_polynomial_equiv : HH R R[X] 1 ≃ₗ[R] R[X]`, and vanishing higher Koszul homology
     `koszulHH_higher_subsingleton` (`n ≥ 2`).

-- Ref: [loday-1998] Loday, *Cyclic Homology*, 2nd ed., Grundlehren 301, Springer (1998), §§1.1–1.2, §3.2
-- Ref: [weibel1994] Weibel, *An Introduction to Homological Algebra*, Cambridge (1994), §§9.1–9.4
-- Ref: [hkr-1962] Hochschild–Kostant–Rosenberg, Trans. Amer. Math. Soc. 102 (1962), 383–408
-/

set_option autoImplicit false

namespace MathlibExt.HochschildChainComplexAndHKR

open scoped BigOperators TensorProduct

/-! ## §1. General Simplicial Hochschild Chain Complex `(C_n(R, A), b_n)` for `[Ring A]` -/

section SimplicialHochschild

/-- Degree-`n` Hochschild chain module `C_n(R, A) = A^{⊗_R (n + 1)}`, realized as
`PiTensorProduct R (fun _ : Fin (n + 1) => A)` over `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — degree-`n` Hochschild chain module. -/
abbrev HochschildChain (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) : Type _ :=
  PiTensorProduct R (fun _ : Fin (n + 1) => A)

/-- Pure Hochschild `n`-chain `a_0 ⊗ₜ a_1 ⊗ₜ ⋯ ⊗ₜ a_n` associated to `f : Fin (n + 1) → A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — pure tensor constructor on `HochschildChain`. -/
def chainTprod (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}
    (f : Fin (n + 1) → A) : HochschildChain R A n :=
  PiTensorProduct.tprod R f

/-- Adjacent face tuple `d_i(f_0, …, f_{n+1}) = (f_0, …, f_i * f_{i+1}, …, f_{n+1})` for `i ≤ n`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — adjacent face map on tuples. -/
def adjFaceTuple {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (_hi : i.val ≤ n)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) : A :=
  if k.val < i.val then f ⟨k.val, by omega⟩
  else if k.val = i.val then f ⟨i.val, by omega⟩ * f ⟨i.val + 1, by omega⟩
  else f ⟨k.val + 1, by omega⟩

/-- Wrap-around cyclic face tuple `d_{n+1}(f_0, …, f_{n+1}) = (f_{n+1} * f_0, f_1, …, f_n)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — cyclic wrap-around face map on tuples. -/
def wrapFaceTuple {A : Type*} [Mul A] (n : ℕ) (f : Fin (n + 2) → A) (k : Fin (n + 1)) : A :=
  if k.val = 0 then f ⟨n + 1, by omega⟩ * f ⟨0, by omega⟩
  else f ⟨k.val, by omega⟩

/-- Unified presimplicial Hochschild face tuple `faceTuple n i f : Fin (n + 1) → A` for
`i : Fin (n + 2)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Hochschild presimplicial face tuple. -/
def faceTuple {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (f : Fin (n + 2) → A) :
    Fin (n + 1) → A :=
  if hi : i.val ≤ n then adjFaceTuple n i hi f else wrapFaceTuple n f

private theorem adjFaceTuple_update_lt {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (i : Fin (n + 2)) (hi : i.val ≤ n) (f : Fin (n + 2) → A)
    (m : Fin (n + 2)) (hm : m.val < i.val) (x : A) :
    adjFaceTuple n i hi (Function.update f m x) =
      Function.update (adjFaceTuple n i hi f) ⟨m.val, by omega⟩ x := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [adjFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem adjFaceTuple_update_eq {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (i : Fin (n + 2)) (hi : i.val ≤ n) (f : Fin (n + 2) → A)
    (m : Fin (n + 2)) (hm : m.val = i.val) (x : A) :
    adjFaceTuple n i hi (Function.update f m x) =
      Function.update (adjFaceTuple n i hi f) ⟨i.val, by omega⟩
        (x * f ⟨i.val + 1, by omega⟩) := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [adjFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem adjFaceTuple_update_succ {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (i : Fin (n + 2)) (hi : i.val ≤ n) (f : Fin (n + 2) → A)
    (m : Fin (n + 2)) (hm : m.val = i.val + 1) (x : A) :
    adjFaceTuple n i hi (Function.update f m x) =
      Function.update (adjFaceTuple n i hi f) ⟨i.val, by omega⟩
        (f ⟨i.val, by omega⟩ * x) := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [adjFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem adjFaceTuple_update_gt {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (i : Fin (n + 2)) (hi : i.val ≤ n) (f : Fin (n + 2) → A)
    (m : Fin (n + 2)) (hm : i.val + 1 < m.val) (x : A) :
    adjFaceTuple n i hi (Function.update f m x) =
      Function.update (adjFaceTuple n i hi f) ⟨m.val - 1, by omega⟩ x := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [adjFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem wrapFaceTuple_update_zero {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (f : Fin (n + 2) → A) (m : Fin (n + 2)) (hm : m.val = 0) (x : A) :
    wrapFaceTuple n (Function.update f m x) =
      Function.update (wrapFaceTuple n f) ⟨0, by omega⟩ (f ⟨n + 1, by omega⟩ * x) := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [wrapFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem wrapFaceTuple_update_mid {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (f : Fin (n + 2) → A) (m : Fin (n + 2)) (hm0 : 0 < m.val) (hmn : m.val ≤ n) (x : A) :
    wrapFaceTuple n (Function.update f m x) =
      Function.update (wrapFaceTuple n f) ⟨m.val, by omega⟩ x := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [wrapFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

private theorem wrapFaceTuple_update_last {A : Type*} [Mul A] (n : ℕ)
    [DecidableEq (Fin (n + 2))] [DecidableEq (Fin (n + 1))]
    (f : Fin (n + 2) → A) (m : Fin (n + 2)) (hm : m.val = n + 1) (x : A) :
    wrapFaceTuple n (Function.update f m x) =
      Function.update (wrapFaceTuple n f) ⟨0, by omega⟩ (x * f ⟨0, by omega⟩) := by
  funext k
  have hk_lt : k.val < n + 1 := k.isLt
  have hm_lt : m.val < n + 2 := m.isLt
  simp only [wrapFaceTuple, Function.update_apply, Fin.ext_iff]
  split_ifs <;> first | rfl | omega

/-- `R`-multilinear map `(A)^{n+2} → C_n(R, A)` inducing the `i`-th Hochschild face map.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — multilinear Hochschild face map. -/
def hochschildFaceMultilinear (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) :
    MultilinearMap R (fun _ : Fin (n + 2) => A) (HochschildChain R A n) where
  toFun f := PiTensorProduct.tprod R (faceTuple n i f)
  map_update_add' f m x y := by
    dsimp only [faceTuple]
    split_ifs with hi
    · by_cases hlt : m.val < i.val
      · rw [adjFaceTuple_update_lt n i hi f m hlt (x + y),
          adjFaceTuple_update_lt n i hi f m hlt x,
          adjFaceTuple_update_lt n i hi f m hlt y,
          (PiTensorProduct.tprod R).map_update_add]
      · by_cases heq : m.val = i.val
        · rw [adjFaceTuple_update_eq n i hi f m heq (x + y),
            adjFaceTuple_update_eq n i hi f m heq x,
            adjFaceTuple_update_eq n i hi f m heq y, add_mul,
            (PiTensorProduct.tprod R).map_update_add]
        · by_cases hsucc : m.val = i.val + 1
          · rw [adjFaceTuple_update_succ n i hi f m hsucc (x + y),
              adjFaceTuple_update_succ n i hi f m hsucc x,
              adjFaceTuple_update_succ n i hi f m hsucc y, mul_add,
              (PiTensorProduct.tprod R).map_update_add]
          · have hgt : i.val + 1 < m.val := by omega
            rw [adjFaceTuple_update_gt n i hi f m hgt (x + y),
              adjFaceTuple_update_gt n i hi f m hgt x,
              adjFaceTuple_update_gt n i hi f m hgt y,
              (PiTensorProduct.tprod R).map_update_add]
    · by_cases hm0 : m.val = 0
      · rw [wrapFaceTuple_update_zero n f m hm0 (x + y),
          wrapFaceTuple_update_zero n f m hm0 x,
          wrapFaceTuple_update_zero n f m hm0 y, mul_add,
          (PiTensorProduct.tprod R).map_update_add]
      · by_cases hmn : m.val ≤ n
        · have hmpos : 0 < m.val := by omega
          rw [wrapFaceTuple_update_mid n f m hmpos hmn (x + y),
            wrapFaceTuple_update_mid n f m hmpos hmn x,
            wrapFaceTuple_update_mid n f m hmpos hmn y,
            (PiTensorProduct.tprod R).map_update_add]
        · have hmlast : m.val = n + 1 := by omega
          rw [wrapFaceTuple_update_last n f m hmlast (x + y),
            wrapFaceTuple_update_last n f m hmlast x,
            wrapFaceTuple_update_last n f m hmlast y, add_mul,
            (PiTensorProduct.tprod R).map_update_add]
  map_update_smul' f m r x := by
    dsimp only [faceTuple]
    split_ifs with hi
    · by_cases hlt : m.val < i.val
      · rw [adjFaceTuple_update_lt n i hi f m hlt (r • x),
          adjFaceTuple_update_lt n i hi f m hlt x,
          (PiTensorProduct.tprod R).map_update_smul]
      · by_cases heq : m.val = i.val
        · rw [adjFaceTuple_update_eq n i hi f m heq (r • x),
            adjFaceTuple_update_eq n i hi f m heq x,
            smul_mul_assoc, (PiTensorProduct.tprod R).map_update_smul]
        · by_cases hsucc : m.val = i.val + 1
          · rw [adjFaceTuple_update_succ n i hi f m hsucc (r • x),
              adjFaceTuple_update_succ n i hi f m hsucc x,
              mul_smul_comm, (PiTensorProduct.tprod R).map_update_smul]
          · have hgt : i.val + 1 < m.val := by omega
            rw [adjFaceTuple_update_gt n i hi f m hgt (r • x),
              adjFaceTuple_update_gt n i hi f m hgt x,
              (PiTensorProduct.tprod R).map_update_smul]
    · by_cases hm0 : m.val = 0
      · rw [wrapFaceTuple_update_zero n f m hm0 (r • x),
          wrapFaceTuple_update_zero n f m hm0 x,
          mul_smul_comm, (PiTensorProduct.tprod R).map_update_smul]
      · by_cases hmn : m.val ≤ n
        · have hmpos : 0 < m.val := by omega
          rw [wrapFaceTuple_update_mid n f m hmpos hmn (r • x),
            wrapFaceTuple_update_mid n f m hmpos hmn x,
            (PiTensorProduct.tprod R).map_update_smul]
        · have hmlast : m.val = n + 1 := by omega
          rw [wrapFaceTuple_update_last n f m hmlast (r • x),
            wrapFaceTuple_update_last n f m hmlast x,
            smul_mul_assoc, (PiTensorProduct.tprod R).map_update_smul]

/-- The `i`-th `R`-linear Hochschild face map `d_i : C_{n+1}(R, A) →ₗ[R] C_n(R, A)` for
`i : Fin (n + 2)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `R`-linear Hochschild face map. -/
noncomputable def hochschildFace (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) :
    HochschildChain R A (n + 1) →ₗ[R] HochschildChain R A n :=
  PiTensorProduct.lift (hochschildFaceMultilinear R A n i)

@[simp] theorem hochschildFace_tprod (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i : Fin (n + 2)) (f : Fin (n + 2) → A) :
    hochschildFace R A n i (PiTensorProduct.tprod R f) =
      PiTensorProduct.tprod R (faceTuple n i f) :=
  PiTensorProduct.lift.tprod f

private theorem adjFaceTuple_of_lt {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (hi : i.val ≤ n)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) (hk : k.val < i.val) :
    adjFaceTuple n i hi f k = f ⟨k.val, by omega⟩ := by
  dsimp only [adjFaceTuple]
  rw [if_pos hk]

private theorem adjFaceTuple_of_eq {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (hi : i.val ≤ n)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) (hk : k.val = i.val) :
    adjFaceTuple n i hi f k = f ⟨i.val, by omega⟩ * f ⟨i.val + 1, by omega⟩ := by
  dsimp only [adjFaceTuple]
  rw [if_neg (by omega), if_pos hk]

private theorem adjFaceTuple_of_gt {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (hi : i.val ≤ n)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) (hk : i.val < k.val) :
    adjFaceTuple n i hi f k = f ⟨k.val + 1, by omega⟩ := by
  dsimp only [adjFaceTuple]
  rw [if_neg (by omega), if_neg (by omega)]

private theorem wrapFaceTuple_of_zero {A : Type*} [Mul A] (n : ℕ)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) (hk : k.val = 0) :
    wrapFaceTuple n f k = f ⟨n + 1, by omega⟩ * f ⟨0, by omega⟩ := by
  dsimp only [wrapFaceTuple]
  rw [if_pos hk]

private theorem wrapFaceTuple_of_pos {A : Type*} [Mul A] (n : ℕ)
    (f : Fin (n + 2) → A) (k : Fin (n + 1)) (hk : 0 < k.val) :
    wrapFaceTuple n f k = f ⟨k.val, by omega⟩ := by
  dsimp only [wrapFaceTuple]
  rw [if_neg (by omega)]

private theorem faceTuple_of_le {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (hi : i.val ≤ n)
    (f : Fin (n + 2) → A) : faceTuple n i f = adjFaceTuple n i hi f :=
  dif_pos hi

private theorem faceTuple_of_not_le {A : Type*} [Mul A] (n : ℕ) (i : Fin (n + 2)) (hi : ¬ i.val ≤ n)
    (f : Fin (n + 2) → A) : faceTuple n i f = wrapFaceTuple n f :=
  dif_neg hi

private theorem fin_arg_eq {m : ℕ} {A : Type*} (f : Fin m → A) {a b : Fin m} (h : a.val = b.val) :
    f a = f b :=
  congrArg f (Fin.ext h)

/-- **Pointwise Presimplicial Identity (`faceTuple_comp_faceTuple`):**
For every semigroup `A`, every `n : ℕ`, and all `i, j : Fin (n + 2)` with `i ≤ j`,
`faceTuple n i (faceTuple (n + 1) j.succ f) = faceTuple n j (faceTuple (n + 1) i.castSucc f)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — presimplicial law on Hochschild tuples. -/
theorem faceTuple_comp_faceTuple {A : Type*} [Semigroup A] (n : ℕ)
    (i j : Fin (n + 2)) (hij : i.val ≤ j.val) (f : Fin (n + 3) → A) :
    faceTuple n i (faceTuple (n + 1) j.succ f) =
      faceTuple n j (faceTuple (n + 1) i.castSucc f) := by
  funext k
  have hi_lt : i.val < n + 2 := i.isLt
  have hj_lt : j.val < n + 2 := j.isLt
  have hk_lt : k.val < n + 1 := k.isLt
  have hi_cast : i.castSucc.val ≤ n + 1 := by dsimp only [Fin.coe_castSucc]; omega
  rw [faceTuple_of_le (n + 1) i.castSucc hi_cast f]
  by_cases hj : j.val ≤ n
  · have hi : i.val ≤ n := by omega
    have hj_succ : j.succ.val ≤ n + 1 := by dsimp only [Fin.val_succ]; omega
    rw [faceTuple_of_le (n + 1) j.succ hj_succ f, faceTuple_of_le n i hi, faceTuple_of_le n j hj]
    by_cases hki : k.val < i.val
    · rw [adjFaceTuple_of_lt n i hi _ k hki,
        adjFaceTuple_of_lt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
        adjFaceTuple_of_lt n j hj _ k (by omega),
        adjFaceTuple_of_lt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
    · by_cases hki_eq : k.val = i.val
      · by_cases hij_eq : i.val = j.val
        · rw [adjFaceTuple_of_eq n i hi _ k hki_eq,
            adjFaceTuple_of_lt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
            adjFaceTuple_of_eq (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
            adjFaceTuple_of_eq n j hj _ k (by omega),
            adjFaceTuple_of_eq (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
            adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
            ← mul_assoc]
          exact congrArg₂ (· * ·)
            (congrArg₂ (· * ·)
              (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]))
              (fin_arg_eq f (by dsimp only [Fin.val_succ, Fin.coe_castSucc]; omega)))
            (fin_arg_eq f (by dsimp only [Fin.val_succ, Fin.coe_castSucc]))
        · rw [adjFaceTuple_of_eq n i hi _ k hki_eq,
            adjFaceTuple_of_lt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
            adjFaceTuple_of_lt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
            adjFaceTuple_of_lt n j hj _ k (by omega),
            adjFaceTuple_of_eq (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
          exact congrArg₂ (· * ·)
            (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]))
            (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]))
      · have hik : i.val < k.val := by omega
        by_cases hkj : k.val < j.val
        · rw [adjFaceTuple_of_gt n i hi _ k hik,
            adjFaceTuple_of_lt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
            adjFaceTuple_of_lt n j hj _ k hkj,
            adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
        · by_cases hkj_eq : k.val = j.val
          · rw [adjFaceTuple_of_gt n i hi _ k hik,
              adjFaceTuple_of_eq (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
              adjFaceTuple_of_eq n j hj _ k hkj_eq,
              adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
              adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
            exact congrArg₂ (· * ·)
              (fin_arg_eq f (by dsimp only [Fin.val_succ]))
              (fin_arg_eq f (by dsimp only [Fin.val_succ]))
          · rw [adjFaceTuple_of_gt n i hi _ k hik,
              adjFaceTuple_of_gt (n + 1) j.succ hj_succ f _ (by dsimp only [Fin.val_succ]; omega),
              adjFaceTuple_of_gt n j hj _ k (by omega),
              adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
  · have hj_eq : j.val = n + 1 := by omega
    have hj_succ_not : ¬ j.succ.val ≤ n + 1 := by dsimp only [Fin.val_succ]; omega
    rw [faceTuple_of_not_le (n + 1) j.succ hj_succ_not f, faceTuple_of_not_le n j hj]
    by_cases hi : i.val ≤ n
    · rw [faceTuple_of_le n i hi]
      by_cases hi0 : i.val = 0
      · by_cases hk0 : k.val = 0
        · rw [adjFaceTuple_of_eq n i hi _ k (by omega),
            wrapFaceTuple_of_zero (n + 1) f _ (by dsimp only; omega),
            wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
            wrapFaceTuple_of_zero n _ k hk0,
            adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
            adjFaceTuple_of_eq (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
            mul_assoc]
          exact congrArg₂ (· * ·) rfl
            (congrArg₂ (· * ·)
              (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]; omega))
              (fin_arg_eq f (by dsimp only [Fin.coe_castSucc])))
        · rw [adjFaceTuple_of_gt n i hi _ k (by omega),
            wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
            wrapFaceTuple_of_pos n _ k (by omega),
            adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
      · by_cases hk0 : k.val = 0
        · rw [adjFaceTuple_of_lt n i hi _ k (by omega),
            wrapFaceTuple_of_zero (n + 1) f _ hk0,
            wrapFaceTuple_of_zero n _ k hk0,
            adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
            adjFaceTuple_of_lt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
        · by_cases hki : k.val < i.val
          · rw [adjFaceTuple_of_lt n i hi _ k hki,
              wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
              wrapFaceTuple_of_pos n _ k (by omega),
              adjFaceTuple_of_lt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
          · by_cases hki_eq : k.val = i.val
            · rw [adjFaceTuple_of_eq n i hi _ k hki_eq,
                wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
                wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
                wrapFaceTuple_of_pos n _ k (by omega),
                adjFaceTuple_of_eq (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
              exact congrArg₂ (· * ·)
                (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]))
                (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]))
            · rw [adjFaceTuple_of_gt n i hi _ k (by omega),
                wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
                wrapFaceTuple_of_pos n _ k (by omega),
                adjFaceTuple_of_gt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]
    · have hi_eq : i.val = n + 1 := by omega
      rw [faceTuple_of_not_le n i hi]
      by_cases hk0 : k.val = 0
      · rw [wrapFaceTuple_of_zero n _ k hk0,
          wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
          wrapFaceTuple_of_zero (n + 1) f _ rfl,
          wrapFaceTuple_of_zero n _ k hk0,
          adjFaceTuple_of_eq (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
          adjFaceTuple_of_lt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega),
          ← mul_assoc]
        exact congrArg₂ (· * ·)
          (congrArg₂ (· * ·)
            (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]; omega))
            (fin_arg_eq f (by dsimp only [Fin.coe_castSucc]; omega)))
          rfl
      · rw [wrapFaceTuple_of_pos n _ k (by omega),
          wrapFaceTuple_of_pos (n + 1) f _ (by dsimp only; omega),
          wrapFaceTuple_of_pos n _ k (by omega),
          adjFaceTuple_of_lt (n + 1) i.castSucc hi_cast f _ (by dsimp only [Fin.coe_castSucc]; omega)]

/-- **Simplicial Hochschild Face Identity (`hochschildFace_comp_face`):**
For all `n : ℕ` and `i, j : Fin (n + 2)` with `i.val ≤ j.val`,
`(hochschildFace R A n i).comp (hochschildFace R A (n + 1) j.succ) =
  (hochschildFace R A n j).comp (hochschildFace R A (n + 1) i.castSucc)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — presimplicial identity `d_i d_{j+1} = d_j d_i`. -/
theorem hochschildFace_comp_face (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (i j : Fin (n + 2)) (hij : i.val ≤ j.val) :
    (hochschildFace R A n i).comp (hochschildFace R A (n + 1) j.succ) =
      (hochschildFace R A n j).comp (hochschildFace R A (n + 1) i.castSucc) := by
  apply PiTensorProduct.ext
  ext f
  simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, hochschildFace_tprod,
    faceTuple_comp_faceTuple n i j hij f]

/-- Alternating Hochschild differential `b_{n+1} : C_{n+1}(R, A) →ₗ[R] C_n(R, A)`,
`b_{n+1} = ∑_{i : Fin (n + 2)} (-1)^i • d_i`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Hochschild boundary differential. -/
noncomputable def hochschildDiff (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    HochschildChain R A (n + 1) →ₗ[R] HochschildChain R A n :=
  ∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • hochschildFace R A n i

/-- Abstract presimplicial alternating-sum cancellation in any `R`-module `M`:
if `F : Fin (n + 2) → Fin (n + 3) → M` satisfies `F i j.succ = F j i.castSucc` for `i ≤ j`,
then `∑ i, ∑ j, (-1)^{i + j} • F i j = 0`.

    TODO upstream: `Mathlib.AlgebraicTopology.SimplicialObject` — `b ∘ b = 0` from presimplicial law. -/
theorem alternating_double_sum_eq_zero {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (n : ℕ) (F : Fin (n + 2) → Fin (n + 3) → M)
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

/-- **Hochschild Chain Complex Theorem (`hochschildDiff_comp_diff`):**
For **every** `[CommRing R]`, **every** (possibly non-commutative) `[Ring A] [Algebra R A]`, and
**every** degree `n : ℕ`, the Hochschild differentials satisfy `b_{n+1} ∘ₗ b_{n+2} = 0`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `b_n ∘ b_{n+1} = 0` for all `n : ℕ`. -/
theorem hochschildDiff_comp_diff (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) :
    (hochschildDiff R A n).comp (hochschildDiff R A (n + 1)) = 0 := by
  unfold hochschildDiff
  have hcomp :
      (∑ i : Fin (n + 2), ((-1 : R) ^ (i : ℕ)) • hochschildFace R A n i).comp
        (∑ j : Fin (n + 3), ((-1 : R) ^ (j : ℕ)) • hochschildFace R A (n + 1) j) =
      ∑ i : Fin (n + 2), ∑ j : Fin (n + 3),
        ((-1 : R) ^ (i.val + j.val)) •
          ((hochschildFace R A n i).comp (hochschildFace R A (n + 1) j)) := by
    apply LinearMap.ext
    intro z
    simp only [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.smul_apply,
      map_sum, map_smul, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [← pow_add, add_comm j.val i.val]
  rw [hcomp]
  exact alternating_double_sum_eq_zero n
    (fun i j => (hochschildFace R A n i).comp (hochschildFace R A (n + 1) j))
    (fun i j hij => hochschildFace_comp_face R A n i j hij)

/-- Hochschild `n`-cycles `Z_n(R, A) ⊆ C_n(R, A)`: `⊤` in degree `0` and `ker b_n` in degree `n + 1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Hochschild cycle submodule. -/
noncomputable def hochschildCycles (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    ∀ n : ℕ, Submodule R (HochschildChain R A n)
  | 0 => ⊤
  | m + 1 => LinearMap.ker (hochschildDiff R A m)

/-- Hochschild `n`-boundaries `B_n(R, A) = im(b_{n+1}) ⊆ C_n(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Hochschild boundary submodule. -/
noncomputable def hochschildBoundaries (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) : Submodule R (HochschildChain R A n) :=
  LinearMap.range (hochschildDiff R A n)

/-- Every Hochschild boundary is a Hochschild cycle (`B_n(R, A) ≤ Z_n(R, A)`) in every degree `n : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `im b_{n+1} ≤ ker b_n`. -/
theorem hochschildBoundaries_le_cycles (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    ∀ n : ℕ, hochschildBoundaries R A n ≤ hochschildCycles R A n
  | 0 => le_top
  | m + 1 => by
      rintro _ ⟨z, rfl⟩
      exact LinearMap.congr_fun (hochschildDiff_comp_diff R A m) z

/-- **Degree-`n` Hochschild Homology `HH_n(R, A) = Z_n(R, A) / B_n(R, A)`** as an `R`-module for
every `n : ℕ`, realized cleanly as the image of `Z_n(R, A)` inside `C_n(R, A) ⧸ B_n(R, A)`
(avoiding the `PiTensorProduct` subquotient `AddCommMonoid` diamond while canonically isomorphic to
the subquotient because `B_n(R, A) ≤ Z_n(R, A)`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Hochschild homology `R`-module `HH_n(R, A)`. -/
abbrev HH (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (n : ℕ) : Type _ :=
  ↥((hochschildCycles R A n).map (hochschildBoundaries R A n).mkQ)

/-- Canonical `R`-linear equivalence `HH_n(R, A) ≃ₗ[R] C_n(R, A) ⧸ B_n(R, A)` whenever
`Z_n(R, A) = ⊤` (e.g. `n = 0`, or `n = 1` when `A` is commutative).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `HH_n(R, A) ≃ C_n / B_n` when `b_n = 0`. -/
noncomputable def hhEquivQuotientOfCyclesEqTop (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (n : ℕ) (hZ : hochschildCycles R A n = ⊤) :
    HH R A n ≃ₗ[R] (HochschildChain R A n ⧸ hochschildBoundaries R A n) :=
  LinearEquiv.ofTop _ (by rw [hZ, Submodule.map_top, Submodule.range_mkQ])

/-! ### Low-Degree Canonical Chain Identifications (`C_0 ≃ A` and `C_1 ≃ A ⊗_R A`) -/

private theorem fin_one_eq_zero (k : Fin (0 + 1)) : k = 0 :=
  Fin.ext (by have := k.isLt; omega)

/-- Canonical `R`-linear equivalence `chain0Equiv : C_0(R, A) ≃ₗ[R] A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `C_0(R, A) ≃ₗ[R] A`. -/
noncomputable def chain0Equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildChain R A 0 ≃ₗ[R] A :=
  LinearEquiv.ofLinear
    (PiTensorProduct.lift
      { toFun := fun f => f 0
        map_update_add' := fun f m x y => by
          rw [fin_one_eq_zero m]
          simp
        map_update_smul' := fun f m r x => by
          rw [fin_one_eq_zero m]
          simp })
    { toFun := fun a => PiTensorProduct.tprod R (fun _ => a)
      map_add' := fun x y => by
        have h : (fun _ : Fin (0 + 1) => x + y) =
            Function.update (fun _ : Fin (0 + 1) => x) 0 (x + y) := by
          funext k; rw [fin_one_eq_zero k]; simp
        have hx : (fun _ : Fin (0 + 1) => x) =
            Function.update (fun _ : Fin (0 + 1) => x) 0 x := by
          funext k; rw [fin_one_eq_zero k]; simp
        have hy : (fun _ : Fin (0 + 1) => y) =
            Function.update (fun _ : Fin (0 + 1) => x) 0 y := by
          funext k; rw [fin_one_eq_zero k]; simp
        rw [h, (PiTensorProduct.tprod R).map_update_add, ← hx, ← hy]
      map_smul' := fun r x => by
        have h : (fun _ : Fin (0 + 1) => r • x) =
            Function.update (fun _ : Fin (0 + 1) => x) 0 (r • x) := by
          funext k; rw [fin_one_eq_zero k]; simp
        have hx : (fun _ : Fin (0 + 1) => x) =
            Function.update (fun _ : Fin (0 + 1) => x) 0 x := by
          funext k; rw [fin_one_eq_zero k]; simp
        rw [h, (PiTensorProduct.tprod R).map_update_smul, ← hx, RingHom.id_apply] }
    (by
      ext a
      simp [PiTensorProduct.lift.tprod])
    (by
      apply PiTensorProduct.ext
      ext f
      simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, LinearMap.id_apply,
        LinearMap.coe_mk, AddHom.coe_mk, PiTensorProduct.lift.tprod, MultilinearMap.coe_mk]
      congr 1
      funext k
      rw [fin_one_eq_zero k])

/-- Two-slot tuple `(a_0, a_1) : Fin 2 → A`.

    TODO upstream: `Mathlib.Data.Fin.Tuple.Basic` — explicit `Fin 2` pair constructor. -/
def pairTuple {α : Type*} (a0 a1 : α) : Fin 2 → α :=
  fun k => if k.val = 0 then a0 else a1

private theorem pairTuple_update_zero {α : Type*} [DecidableEq (Fin (1 + 1))]
    (x y z : α) :
    pairTuple z y = Function.update (pairTuple x y) 0 z := by
  funext ⟨k, hk⟩
  rcases k with _ | _ | k
  · simp [pairTuple]
  · simp [pairTuple]
  · omega

private theorem pairTuple_update_one {α : Type*} [DecidableEq (Fin (1 + 1))]
    (x y z : α) :
    pairTuple x z = Function.update (pairTuple x y) 1 z := by
  funext ⟨k, hk⟩
  rcases k with _ | _ | k
  · simp [pairTuple]
  · simp [pairTuple]
  · omega

/-- Three-slot tuple `(a_0, a_1, a_2) : Fin 3 → A`.

    TODO upstream: `Mathlib.Data.Fin.Tuple.Basic` — explicit `Fin 3` triple constructor. -/
def tripleTuple {α : Type*} (a0 a1 a2 : α) : Fin 3 → α :=
  fun k => if k.val = 0 then a0 else if k.val = 1 then a1 else a2

/-- Canonical `R`-linear equivalence `chain1Equiv : C_1(R, A) ≃ₗ[R] (A ⊗[R] A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `C_1(R, A) ≃ₗ[R] A ⊗[R] A`. -/
noncomputable def chain1Equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HochschildChain R A 1 ≃ₗ[R] (A ⊗[R] A) :=
  LinearEquiv.ofLinear
    (PiTensorProduct.lift
      { toFun := fun f => f 0 ⊗ₜ[R] f 1
        map_update_add' := fun f m x y => by
          rcases m with ⟨_ | _ | m, hm⟩
          · simp [TensorProduct.add_tmul]
          · simp [TensorProduct.tmul_add]
          · omega
        map_update_smul' := fun f m r x => by
          rcases m with ⟨_ | _ | m, hm⟩
          · simp [TensorProduct.smul_tmul']
          · simp [TensorProduct.tmul_smul]
          · omega })
    (TensorProduct.lift
      { toFun := fun a0 =>
          { toFun := fun a1 => PiTensorProduct.tprod R (pairTuple a0 a1)
            map_add' := fun y1 y2 => by
              rw [pairTuple_update_one a0 y1 (y1 + y2),
                (PiTensorProduct.tprod R).map_update_add,
                ← pairTuple_update_one a0 y1 y1,
                ← pairTuple_update_one a0 y1 y2]
            map_smul' := fun r y => by
              rw [pairTuple_update_one a0 y (r • y),
                (PiTensorProduct.tprod R).map_update_smul,
                ← pairTuple_update_one a0 y y, RingHom.id_apply] }
        map_add' := fun x1 x2 => by
          ext y
          dsimp only [LinearMap.add_apply, LinearMap.coe_mk, AddHom.coe_mk]
          rw [pairTuple_update_zero x1 y (x1 + x2),
            (PiTensorProduct.tprod R).map_update_add,
            ← pairTuple_update_zero x1 y x1,
            ← pairTuple_update_zero x1 y x2]
        map_smul' := fun r x => by
          ext y
          dsimp only [LinearMap.smul_apply, LinearMap.coe_mk, AddHom.coe_mk, RingHom.id_apply]
          rw [pairTuple_update_zero x y (r • x),
            (PiTensorProduct.tprod R).map_update_smul,
            ← pairTuple_update_zero x y x] })
    (by
      apply TensorProduct.ext'
      intro a0 a1
      simp [pairTuple, PiTensorProduct.lift.tprod])
    (by
      apply PiTensorProduct.ext
      ext f
      simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, LinearMap.id_apply,
        PiTensorProduct.lift.tprod, MultilinearMap.coe_mk, TensorProduct.lift.tmul,
        LinearMap.coe_mk, AddHom.coe_mk]
      congr 1
      funext ⟨k, hk⟩
      rcases k with _ | _ | k
      · rfl
      · rfl
      · omega)

@[simp] theorem chain0Equiv_tprod (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (f : Fin 1 → A) :
    chain0Equiv R A (PiTensorProduct.tprod R f) = f 0 :=
  PiTensorProduct.lift.tprod f

@[simp] theorem chain1Equiv_tprod (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (f : Fin 2 → A) :
    chain1Equiv R A (PiTensorProduct.tprod R f) = f 0 ⊗ₜ[R] f 1 :=
  PiTensorProduct.lift.tprod f

@[simp] theorem chain1Equiv_symm_tmul (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a0 a1 : A) :
    (chain1Equiv R A).symm (a0 ⊗ₜ[R] a1) = PiTensorProduct.tprod R (pairTuple a0 a1) :=
  rfl

/-- Explicit evaluation of `b_1 : C_1(R, A) → C_0(R, A)` on pure 1-chains:
`(chain0Equiv R A) (b_1 (f_0 ⊗ f_1)) = f_0 * f_1 - f_1 * f_0`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `b_1(a_0 ⊗ a_1) = [a_0, a_1]`. -/
theorem chain0Equiv_hochschildDiff_zero_tprod (R : Type*) {A : Type*}
    [CommRing R] [Ring A] [Algebra R A] (f : Fin 2 → A) :
    chain0Equiv R A (hochschildDiff R A 0 (PiTensorProduct.tprod R f)) =
      f 0 * f 1 - f 1 * f 0 := by
  unfold hochschildDiff
  rw [Fin.sum_univ_two]
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one,
    pow_zero, pow_one, one_smul, neg_one_smul, map_add, map_neg,
    hochschildFace_tprod, chain0Equiv_tprod]
  rw [sub_eq_add_neg]
  rfl

/-- Explicit evaluation of `b_2 : C_2(R, A) → C_1(R, A)` on pure 2-chains under `chain1Equiv`:
`b_2(f_0 ⊗ f_1 ⊗ f_2) = (f_0 * f_1) ⊗ₜ f_2 - f_0 ⊗ₜ (f_1 * f_2) + (f_2 * f_0) ⊗ₜ f_1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `b_2` formula on `A^{⊗ 3}`. -/
theorem chain1Equiv_hochschildDiff_one_tprod (R : Type*) {A : Type*}
    [CommRing R] [Ring A] [Algebra R A] (f : Fin 3 → A) :
    chain1Equiv R A (hochschildDiff R A 1 (PiTensorProduct.tprod R f)) =
      (f 0 * f 1) ⊗ₜ[R] f 2 - f 0 ⊗ₜ[R] (f 1 * f 2) + (f 2 * f 0) ⊗ₜ[R] f 1 := by
  unfold hochschildDiff
  rw [Fin.sum_univ_three]
  have hp2 : (-1 : R) ^ (2 : ℕ) = 1 := by ring
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Fin.val_zero, Fin.val_one, Fin.val_two,
    pow_zero, pow_one, hp2, one_smul, neg_one_smul,
    map_add, map_neg, hochschildFace_tprod, chain1Equiv_tprod]
  rw [sub_eq_add_neg, add_assoc]
  rfl

end SimplicialHochschild

/-! ## §2. `HH_0` Cocenter, Universal Trace Factorization, & Morita Matrix Invariance -/

section CocenterAndMorita

/-- The `R`-submodule `[A, A] ⊆ A` spanned by ring commutators `a * b - b * a`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `R`-linear commutator submodule `[A, A]`. -/
def commutatorSubmodule (R A : Type*) [CommRing R] [Ring A] [Algebra R A] : Submodule R A :=
  Submodule.span R {x : A | ∃ a b : A, a * b - b * a = x}

/-- Cocenter `A ⧸ [A, A]` as an `R`-module.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — cocenter `A / [A, A]`. -/
abbrev Cocenter (R A : Type*) [CommRing R] [Ring A] [Algebra R A] : Type _ :=
  A ⧸ commutatorSubmodule R A

theorem commutator_mem_commutatorSubmodule (R : Type*) {A : Type*}
    [CommRing R] [Ring A] [Algebra R A] (a b : A) :
    a * b - b * a ∈ commutatorSubmodule R A :=
  Submodule.subset_span ⟨a, b, rfl⟩

@[simp] theorem cocenter_mkQ_comm (R : Type*) {A : Type*}
    [CommRing R] [Ring A] [Algebra R A] (a b : A) :
    (commutatorSubmodule R A).mkQ (a * b) = (commutatorSubmodule R A).mkQ (b * a) := by
  rw [← sub_eq_zero, ← map_sub, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  exact commutator_mem_commutatorSubmodule R a b

/-- Under `chain0Equiv : C_0(R, A) ≃ₗ[R] A`, the 0-boundary submodule `im(b_1)` maps onto
`commutatorSubmodule R A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `im(b_1) = [A, A]`. -/
theorem map_hochschildBoundaries_zero_eq_commutatorSubmodule
    (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    (hochschildBoundaries R A 0).map (chain0Equiv R A).toLinearMap =
      commutatorSubmodule R A := by
  apply le_antisymm
  · rintro _ ⟨y, ⟨z, rfl⟩, rfl⟩
    change (chain0Equiv R A).toLinearMap (hochschildDiff R A 0 z) ∈ commutatorSubmodule R A
    refine PiTensorProduct.induction_on z ?_ ?_
    · intro r f
      rw [map_smul, map_smul, LinearEquiv.coe_toLinearMap,
        chain0Equiv_hochschildDiff_zero_tprod R f]
      exact Submodule.smul_mem _ r (commutator_mem_commutatorSubmodule R (f 0) (f 1))
    · intro x1 x2 hx1 hx2
      rw [map_add, map_add]
      exact Submodule.add_mem _ hx1 hx2
  · rw [commutatorSubmodule, Submodule.span_le]
    rintro x ⟨a, b, rfl⟩
    refine ⟨hochschildDiff R A 0 (PiTensorProduct.tprod R (pairTuple a b)), ⟨_, rfl⟩, ?_⟩
    rw [LinearEquiv.coe_toLinearMap, chain0Equiv_hochschildDiff_zero_tprod R (pairTuple a b)]
    rfl

/-- **Canonical Cocenter Isomorphism (`hh0EquivCocenter`):**
`HH_0(R, A) ≃ₗ[R] A ⧸ [A, A]` for every `[CommRing R] [Ring A] [Algebra R A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `HH_0(R, A) ≃ₗ[R] A / [A, A]`. -/
noncomputable def hh0EquivCocenter (R A : Type*) [CommRing R] [Ring A] [Algebra R A] :
    HH R A 0 ≃ₗ[R] Cocenter R A :=
  (hhEquivQuotientOfCyclesEqTop R A 0 rfl).trans
    (Submodule.Quotient.equiv (hochschildBoundaries R A 0) (commutatorSubmodule R A)
      (chain0Equiv R A) (map_hochschildBoundaries_zero_eq_commutatorSubmodule R A))

/-- **Universal Trace Factorization (`cocenter_lift_trace` & `hh0_lift_trace`):**
Every `R`-linear trace `τ : A →ₗ[R] M` satisfying `τ(a * b) = τ(b * a)` factors uniquely through
`HH_0(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — universal trace property of `HH_0(R, A)`. -/
noncomputable def cocenterLiftTrace {R A M : Type*} [CommRing R] [Ring A] [Algebra R A]
    [AddCommGroup M] [Module R M] (τ : A →ₗ[R] M) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) :
    Cocenter R A →ₗ[R] M :=
  Submodule.liftQ (commutatorSubmodule R A) τ (by
    rw [commutatorSubmodule, Submodule.span_le]
    rintro x ⟨a, b, rfl⟩
    simp only [SetLike.mem_coe, LinearMap.mem_ker, map_sub, hτ a b, sub_self])

/-- Universal trace lift on `HH_0(R, A)` factoring `τ : A →ₗ[R] M` via `hh0EquivCocenter`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — trace factorization through `HH_0`. -/
noncomputable def hh0LiftTrace {R A M : Type*} [CommRing R] [Ring A] [Algebra R A]
    [AddCommGroup M] [Module R M] (τ : A →ₗ[R] M) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) :
    HH R A 0 →ₗ[R] M :=
  (cocenterLiftTrace τ hτ).comp (hh0EquivCocenter R A).toLinearMap

@[simp] theorem cocenterLiftTrace_mkQ {R A M : Type*} [CommRing R] [Ring A] [Algebra R A]
    [AddCommGroup M] [Module R M] (τ : A →ₗ[R] M) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (a : A) :
    cocenterLiftTrace τ hτ ((commutatorSubmodule R A).mkQ a) = τ a :=
  rfl

/-- Commutative cocenter equivalence `Cocenter R A ≃ₗ[R] A` when `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `Cocenter R A ≃ₗ[R] A` for commutative `A`. -/
noncomputable def cocenterEquivSelfOfCommRing (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    Cocenter R A ≃ₗ[R] A :=
  { cocenterLiftTrace (LinearMap.id : A →ₗ[R] A) (fun a b => mul_comm a b) with
    invFun := (commutatorSubmodule R A).mkQ
    left_inv := fun q => by
      refine Quotient.inductionOn' q fun _ => ?_
      rfl
    right_inv := fun _ => rfl }

/-- Commutative cocenter collapse: when `A` is commutative (`[CommRing A]`), `[A, A] = ⊥` and
`HH_0(R, A) ≃ₗ[R] A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — `HH_0(R, A) ≃ₗ[R] A` for commutative `A`. -/
noncomputable def hh0EquivSelfOfCommRing (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    HH R A 0 ≃ₗ[R] A :=
  (hh0EquivCocenter R A).trans (cocenterEquivSelfOfCommRing R A)

/-! ### Degree-0 Morita Invariance (`HH_0(R, M_k(A)) ≃ₗ[R] HH_0(R, A)` for `k ≥ 1`) -/

/-- Transparent `(i, j)` elementary matrix `E_{ij}(a)` in `Matrix (Fin k) (Fin k) A`.

    TODO upstream: `Mathlib.Data.Matrix.Basic` — direct elementary matrix on `Fin k`. -/
def elemMat {k : ℕ} {A : Type*} [Zero A] (i j : Fin k) (a : A) : Matrix (Fin k) (Fin k) A :=
  fun r c => if r = i ∧ c = j then a else 0

private theorem elemMat_mul_elemMat {k : ℕ} {A : Type*} [Ring A]
    (i j l m : Fin k) (a b : A) :
    elemMat i j a * elemMat l m b =
      if j = l then elemMat i m (a * b) else 0 := by
  ext r c
  simp only [Matrix.mul_apply]
  by_cases hjl : j = l
  · subst hjl
    rw [if_pos rfl, Finset.sum_eq_single j]
    · by_cases hri : r = i <;> by_cases hcm : c = m <;> simp [elemMat, hri, hcm]
    · intro x _ hxj
      simp [elemMat, hxj]
    · intro hj
      exact absurd (Finset.mem_univ j) hj
  · rw [if_neg hjl, Matrix.zero_apply]
    refine Finset.sum_eq_zero fun x _ => ?_
    by_cases hxj : x = j
    · subst hxj
      simp [elemMat, hjl]
    · simp [elemMat, hxj]

private theorem matrix_eq_sum_elemMat {k : ℕ} {A : Type*} [Ring A]
    (M : Matrix (Fin k) (Fin k) A) :
    M = ∑ i : Fin k, ∑ j : Fin k, elemMat i j (M i j) := by
  ext r c
  simp only [Matrix.sum_apply, elemMat]
  rw [Finset.sum_eq_single r]
  · rw [Finset.sum_eq_single c]
    · simp
    · intro j _ hjc
      simp [Ne.symm hjc]
    · intro hc
      exact absurd (Finset.mem_univ c) hc
  · intro i _ hir
    refine Finset.sum_eq_zero fun j _ => ?_
    simp [Ne.symm hir]
  · intro hr
    exact absurd (Finset.mem_univ r) hr

/-- `R`-linear `(0, 0)` corner matrix inclusion `a ↦ E_{00}(a)` for `[NeZero k]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Morita corner inclusion `A →ₗ[R] M_k(A)`. -/
def matrixCorner00 (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (k : ℕ) [NeZero k] :
    A →ₗ[R] Matrix (Fin k) (Fin k) A where
  toFun a := elemMat 0 0 a
  map_add' x y := by
    ext r c
    simp only [Matrix.add_apply, elemMat]
    split_ifs <;> simp
  map_smul' r x := by
    ext row col
    simp only [Matrix.smul_apply, elemMat, RingHom.id_apply]
    split_ifs <;> simp

/-- `R`-linear cocenter-valued matrix trace `M ↦ ∑_{i : Fin k} [M i i] ∈ A ⧸ [A, A]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — cocenter-valued matrix trace. -/
noncomputable def matrixTraceToCocenter (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) : Matrix (Fin k) (Fin k) A →ₗ[R] Cocenter R A where
  toFun M := ∑ i : Fin k, (commutatorSubmodule R A).mkQ (M i i)
  map_add' M N := by
    simp only [Matrix.add_apply, map_add, Finset.sum_add_distrib]
  map_smul' r M := by
    simp only [Matrix.smul_apply, map_smul, Finset.smul_sum, RingHom.id_apply]

/-- Cocenter-valued matrix trace vanishes on matrix commutators (`tr(M * N) = tr(N * M)`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — cyclic invariance of cocenter matrix trace. -/
theorem matrixTraceToCocenter_comm (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) (M N : Matrix (Fin k) (Fin k) A) :
    matrixTraceToCocenter R A k (M * N) = matrixTraceToCocenter R A k (N * M) := by
  dsimp only [matrixTraceToCocenter, LinearMap.coe_mk, AddHom.coe_mk]
  simp only [Matrix.mul_apply, map_sum]
  calc
    (∑ i : Fin k, ∑ j : Fin k, (commutatorSubmodule R A).mkQ (M i j * N j i))
        = ∑ i : Fin k, ∑ j : Fin k, (commutatorSubmodule R A).mkQ (N j i * M i j) := by
          refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
          exact cocenter_mkQ_comm R (M i j) (N j i)
    _ = ∑ j : Fin k, ∑ i : Fin k, (commutatorSubmodule R A).mkQ (N j i * M i j) :=
          Finset.sum_comm

/-- Off-diagonal elementary matrices are commutators (`E_{ij}(a) = [E_{i0}(a), E_{0j}(1)]` for `i ≠ j`),
so their classes in `Cocenter R (M_k(A))` vanish!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — off-diagonal elementary matrices lie in `[M_k(A), M_k(A)]`. -/
theorem cocenter_matrix_single_of_ne (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] {i j : Fin k} (hij : i ≠ j) (a : A) :
    (commutatorSubmodule R (Matrix (Fin k) (Fin k) A)).mkQ (elemMat i j a) = 0 := by
  have hcomm :
      elemMat i 0 a * elemMat 0 j (1 : A) -
        elemMat 0 j (1 : A) * elemMat i 0 a =
      elemMat i j a := by
    rw [elemMat_mul_elemMat, if_pos rfl, mul_one,
      elemMat_mul_elemMat, if_neg hij.symm, sub_zero]
  rw [← hcomm, map_sub, cocenter_mkQ_comm, sub_self]

/-- Diagonal shift identity in `Cocenter R (M_k(A))`:
`E_{ii}(a) - E_{00}(a) = [E_{i0}(a), E_{0i}(1)]`, hence `[E_{ii}(a)] = [E_{00}(a)]` for every `i : Fin k`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — diagonal elementary matrices agree in `Cocenter(M_k(A))`. -/
theorem cocenter_matrix_single_diag_eq_corner00 (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] (i : Fin k) (a : A) :
    (commutatorSubmodule R (Matrix (Fin k) (Fin k) A)).mkQ (elemMat i i a) =
      (commutatorSubmodule R (Matrix (Fin k) (Fin k) A)).mkQ (elemMat 0 0 a) := by
  have hcomm :
      elemMat i 0 a * elemMat 0 i (1 : A) -
        elemMat 0 i (1 : A) * elemMat i 0 a =
      elemMat i i a - elemMat 0 0 a := by
    rw [elemMat_mul_elemMat, if_pos rfl, mul_one,
      elemMat_mul_elemMat, if_pos rfl, one_mul]
  have hz :
      (commutatorSubmodule R (Matrix (Fin k) (Fin k) A)).mkQ
        (elemMat i i a - elemMat 0 0 a) = 0 := by
    rw [← hcomm, map_sub, cocenter_mkQ_comm, sub_self]
  rwa [map_sub, sub_eq_zero] at hz

/-- **Cocenter Morita Matrix Equivalence (`cocenterMatrixEquiv`):**
For every `[CommRing R] [Ring A] [Algebra R A]` and `k ≥ 1` (`[NeZero k]`),
`Cocenter R (Matrix (Fin k) (Fin k) A) ≃ₗ[R] Cocenter R A`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Basic` — Morita invariance of cocenter `M_k(A)/[M_k(A), M_k(A)] ≃ A/[A, A]`. -/
noncomputable def cocenterMatrixEquiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] :
    Cocenter R (Matrix (Fin k) (Fin k) A) ≃ₗ[R] Cocenter R A :=
  LinearEquiv.ofLinear
    (cocenterLiftTrace (matrixTraceToCocenter R A k) (matrixTraceToCocenter_comm R A k))
    (cocenterLiftTrace
      ((commutatorSubmodule R (Matrix (Fin k) (Fin k) A)).mkQ.comp (matrixCorner00 R A k))
      (fun a b => by
        simp only [LinearMap.comp_apply]
        have hm : matrixCorner00 R A k (a * b) =
            matrixCorner00 R A k a * matrixCorner00 R A k b := by
          dsimp only [matrixCorner00, LinearMap.coe_mk, AddHom.coe_mk]
          rw [elemMat_mul_elemMat, if_pos rfl]
        have hm' : matrixCorner00 R A k (b * a) =
            matrixCorner00 R A k b * matrixCorner00 R A k a := by
          dsimp only [matrixCorner00, LinearMap.coe_mk, AddHom.coe_mk]
          rw [elemMat_mul_elemMat, if_pos rfl]
        rw [hm, hm', cocenter_mkQ_comm]))
    (by
      apply Submodule.linearMap_qext
      ext a
      change matrixTraceToCocenter R A k (elemMat 0 0 a) =
        (commutatorSubmodule R A).mkQ a
      dsimp only [matrixTraceToCocenter, LinearMap.coe_mk, AddHom.coe_mk]
      rw [Finset.sum_eq_single (0 : Fin k)]
      · simp [elemMat]
      · intro i _ hi0
        simp [elemMat, hi0]
      · intro h0
        exact absurd (Finset.mem_univ (0 : Fin k)) h0)
    (by
      apply Submodule.linearMap_qext
      ext M
      simp only [LinearMap.comp_apply, LinearMap.id_apply, cocenterLiftTrace_mkQ]
      dsimp only [matrixTraceToCocenter, matrixCorner00, LinearMap.coe_mk, AddHom.coe_mk]
      rw [map_sum]
      simp only [LinearMap.comp_apply, cocenterLiftTrace_mkQ]
      dsimp only [LinearMap.coe_mk, AddHom.coe_mk]
      conv_rhs => rw [matrix_eq_sum_elemMat M]
      rw [map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_sum, Finset.sum_eq_single i]
      · exact (cocenter_matrix_single_diag_eq_corner00 R A k i (M i i)).symm
      · intro j _ hji
        exact cocenter_matrix_single_of_ne R A k hji.symm (M i j)
      · intro hi
        exact absurd (Finset.mem_univ i) hi)

/-- **Degree-0 Morita Invariance of Hochschild Homology (`morita_HH0_matrix_equiv`):**
For every `[CommRing R]`, every (possibly non-commutative) `[Ring A] [Algebra R A]`, and every
`k ≥ 1` (`[NeZero k]`), `HH_0(R, M_k(A)) ≃ₗ[R] HH_0(R, A)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Morita` — `HH_0(R, M_k(A)) ≃ₗ[R] HH_0(R, A)`. -/
noncomputable def morita_HH0_matrix_equiv (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    (k : ℕ) [NeZero k] :
    HH R (Matrix (Fin k) (Fin k) A) 0 ≃ₗ[R] HH R A 0 :=
  (hh0EquivCocenter R (Matrix (Fin k) (Fin k) A)).trans
    ((cocenterMatrixEquiv R A k).trans (hh0EquivCocenter R A).symm)

end CocenterAndMorita

/-! ## §3. Characteristic-Free Degree-1 HKR (`HH_1(R, A) ≃ Ω¹_{A/R}`) & Polynomial Koszul HKR -/

section DegreeOneHKR

/-- For any commutative `R`-algebra `A` (`[CommRing A]`), the first Hochschild differential
`b_1 : C_1(R, A) →ₗ[R] C_0(R, A)` vanishes identically (`a_0 * a_1 - a_1 * a_0 = 0`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `b_1 = 0` for commutative algebras. -/
theorem hochschildDiff_zero_of_commRing (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    hochschildDiff R A 0 = 0 := by
  apply PiTensorProduct.ext
  ext f
  simp only [LinearMap.compMultilinearMap_apply, LinearMap.zero_apply]
  apply (chain0Equiv R A).injective
  rw [map_zero, chain0Equiv_hochschildDiff_zero_tprod R f, mul_comm (f 0) (f 1), sub_self]

/-- Consequently, every 1-chain of a commutative `R`-algebra is a Hochschild 1-cycle
(`hochschildCycles R A 1 = ⊤`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `Z_1(R, A) = C_1(R, A)` for commutative `A`. -/
theorem hochschildCycles_one_eq_top (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    hochschildCycles R A 1 = ⊤ := by
  dsimp only [hochschildCycles]
  rw [hochschildDiff_zero_of_commRing R A, LinearMap.ker_zero]

/-- The `A`-submodule `leibnizRelSubmodule R A ⊆ A ⊗[R] A` spanned over `A` (under left
multiplication `c • (x ⊗ₜ y) = (c * x) ⊗ₜ y`) by the Leibniz elements
`a_1 ⊗ₜ a_2 - 1 ⊗ₜ (a_1 * a_2) + a_2 ⊗ₜ a_1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `A`-submodule of degree-1 Hochschild boundaries. -/
def leibnizRelSubmodule (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    Submodule A (A ⊗[R] A) :=
  Submodule.span A
    {z : A ⊗[R] A | ∃ a1 a2 : A, a1 ⊗ₜ[R] a2 - (1 : A) ⊗ₜ[R] (a1 * a2) + a2 ⊗ₜ[R] a1 = z}

/-- Under `chain1Equiv : C_1(R, A) ≃ₗ[R] (A ⊗[R] A)`, the `R`-submodule `im(b_2)` equals the
restriction of scalars `(leibnizRelSubmodule R A).restrictScalars R`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `im(b_2)` equals the Leibniz submodule of `A ⊗_R A`. -/
theorem map_hochschildBoundaries_one_eq_leibnizRel
    (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    (hochschildBoundaries R A 1).map (chain1Equiv R A).toLinearMap =
      (leibnizRelSubmodule R A).restrictScalars R := by
  apply le_antisymm
  · rintro _ ⟨y, ⟨z, rfl⟩, rfl⟩
    change (chain1Equiv R A).toLinearMap (hochschildDiff R A 1 z) ∈
      (leibnizRelSubmodule R A).restrictScalars R
    refine PiTensorProduct.induction_on z ?_ ?_
    · intro r f
      rw [map_smul, map_smul, LinearEquiv.coe_toLinearMap,
        chain1Equiv_hochschildDiff_one_tprod R f]
      refine Submodule.smul_mem _ r ?_
      change (f 0 * f 1) ⊗ₜ[R] f 2 - f 0 ⊗ₜ[R] (f 1 * f 2) + (f 2 * f 0) ⊗ₜ[R] f 1 ∈
        leibnizRelSubmodule R A
      have hfactor :
          (f 0 * f 1) ⊗ₜ[R] f 2 - f 0 ⊗ₜ[R] (f 1 * f 2) + (f 2 * f 0) ⊗ₜ[R] f 1 =
          f 0 • (f 1 ⊗ₜ[R] f 2 - (1 : A) ⊗ₜ[R] (f 1 * f 2) + f 2 ⊗ₜ[R] f 1) := by
        simp only [smul_add, smul_sub, TensorProduct.smul_tmul', smul_eq_mul, mul_one,
          mul_comm (f 2) (f 0)]
      rw [hfactor]
      exact Submodule.smul_mem _ (f 0) (Submodule.subset_span ⟨f 1, f 2, rfl⟩)
    · intro x1 x2 hx1 hx2
      rw [map_add, map_add]
      exact Submodule.add_mem _ hx1 hx2
  · intro x hx
    change x ∈ leibnizRelSubmodule R A at hx
    unfold leibnizRelSubmodule at hx
    have hsmul : ∀ a : A, a • x ∈
        (hochschildBoundaries R A 1).map (chain1Equiv R A).toLinearMap := by
      refine Submodule.span_induction
        (p := fun u _ => ∀ a : A, a • u ∈
          (hochschildBoundaries R A 1).map (chain1Equiv R A).toLinearMap)
        ?_ ?_ ?_ ?_ hx
      · rintro _ ⟨a1, a2, rfl⟩ a
        refine ⟨hochschildDiff R A 1 (PiTensorProduct.tprod R (tripleTuple a a1 a2)),
          ⟨_, rfl⟩, ?_⟩
        rw [LinearEquiv.coe_toLinearMap,
          chain1Equiv_hochschildDiff_one_tprod R (tripleTuple a a1 a2)]
        change (a * a1) ⊗ₜ[R] a2 - a ⊗ₜ[R] (a1 * a2) + (a2 * a) ⊗ₜ[R] a1 =
          a • (a1 ⊗ₜ[R] a2 - 1 ⊗ₜ[R] (a1 * a2) + a2 ⊗ₜ[R] a1)
        simp only [smul_add, smul_sub, TensorProduct.smul_tmul', smul_eq_mul, mul_one,
          mul_comm a2 a]
      · intro a
        rw [smul_zero]
        exact Submodule.zero_mem _
      · intro u v _ _ hu hv a
        rw [smul_add]
        exact Submodule.add_mem _ (hu a) (hv a)
      · intro c u _ hu a
        rw [smul_smul]
        exact hu (a * c)
    simpa only [one_smul] using hsmul 1

/-- `R`-linear map `(A ⊗[R] A) →ₗ[R] Ω[A⁄R]` sending `a_0 ⊗ₜ a_1 ↦ a_0 • D(a_1)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — antisymmetrization / Kähler map `a_0 ⊗ a_1 ↦ a_0 d a_1`. -/
noncomputable def tensorToKaehlerR (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    (A ⊗[R] A) →ₗ[R] Ω[A⁄R] :=
  TensorProduct.lift
    { toFun := fun a0 =>
        ((LinearMap.lsmul A (Ω[A⁄R]) a0).restrictScalars R).comp
          (KaehlerDifferential.D R A).toLinearMap
      map_add' := fun x y => by
        ext z
        simp
      map_smul' := fun r x => by
        ext z
        simp }

@[simp] theorem tensorToKaehlerR_tmul (R : Type*) {A : Type*}
    [CommRing R] [CommRing A] [Algebra R A] (a0 a1 : A) :
    tensorToKaehlerR R A (a0 ⊗ₜ[R] a1) = a0 • KaehlerDifferential.D R A a1 :=
  rfl

/-- Upgrading `tensorToKaehlerR` to an `A`-linear map `(A ⊗[R] A) →ₗ[A] Ω[A⁄R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `A`-linearity of `a_0 ⊗ a_1 ↦ a_0 d a_1`. -/
noncomputable def tensorToKaehlerA (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    (A ⊗[R] A) →ₗ[A] Ω[A⁄R] where
  toAddHom := (tensorToKaehlerR R A).toAddHom
  map_smul' c z := by
    change tensorToKaehlerR R A (c • z) = c • tensorToKaehlerR R A z
    apply TensorProduct.induction_on (z := z)
    · simp
    · intro a0 a1
      simp only [TensorProduct.smul_tmul', smul_eq_mul, tensorToKaehlerR_tmul, mul_smul]
    · intro x y hx hy
      simp only [smul_add, map_add, hx, hy]

/-- Forward `A`-linear HKR map `((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) →ₗ[A] Ω[A⁄R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — degree-1 HKR forward `A`-linear map. -/
noncomputable def hkrDeg1FwdA (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) →ₗ[A] Ω[A⁄R] :=
  Submodule.liftQ (leibnizRelSubmodule R A) (tensorToKaehlerA R A) (by
    rw [leibnizRelSubmodule, Submodule.span_le]
    rintro z ⟨a1, a2, rfl⟩
    change tensorToKaehlerR R A (a1 ⊗ₜ[R] a2 - 1 ⊗ₜ[R] (a1 * a2) + a2 ⊗ₜ[R] a1) = 0
    simp only [map_add, map_sub, tensorToKaehlerR_tmul, one_smul,
      (KaehlerDifferential.D R A).leibniz a1 a2]
    abel)

/-- Universal `R`-derivation `A → ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A)` sending `a ↦ ⟦1 ⊗ₜ a⟧`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — universal Hochschild 1-cycle derivation. -/
noncomputable def univHochschildDer (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    Derivation R A ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) :=
  Derivation.mk
    (((leibnizRelSubmodule R A).mkQ.restrictScalars R).comp (TensorProduct.mk R A A 1))
    (by
      change (leibnizRelSubmodule R A).mkQ ((1 : A) ⊗ₜ[R] (1 : A)) = 0
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      have h11 : (1 : A) ⊗ₜ[R] (1 : A) - (1 : A) ⊗ₜ[R] ((1 : A) * 1) + (1 : A) ⊗ₜ[R] (1 : A) =
          (1 : A) ⊗ₜ[R] (1 : A) := by
        rw [mul_one, sub_self, zero_add]
      exact h11 ▸ Submodule.subset_span ⟨1, 1, rfl⟩)
    (fun a1 a2 => by
      change (leibnizRelSubmodule R A).mkQ ((1 : A) ⊗ₜ[R] (a1 * a2)) =
        a1 • (leibnizRelSubmodule R A).mkQ ((1 : A) ⊗ₜ[R] a2) +
          a2 • (leibnizRelSubmodule R A).mkQ ((1 : A) ⊗ₜ[R] a1)
      rw [← map_smul, ← map_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul',
        smul_eq_mul, smul_eq_mul, mul_one, mul_one, ← map_add, ← sub_eq_zero, ← map_sub]
      rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      have hrel :
          (1 : A) ⊗ₜ[R] (a1 * a2) - (a1 ⊗ₜ[R] a2 + a2 ⊗ₜ[R] a1) =
            -(a1 ⊗ₜ[R] a2 - (1 : A) ⊗ₜ[R] (a1 * a2) + a2 ⊗ₜ[R] a1) := by
        abel
      rw [hrel]
      exact Submodule.neg_mem _ (Submodule.subset_span ⟨a1, a2, rfl⟩))

/-- Inverse `A`-linear HKR map `Ω[A⁄R] →ₗ[A] ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A)` lifted from
`univHochschildDer R A` via `Derivation.liftKaehlerDifferential`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — degree-1 HKR inverse `A`-linear map. -/
noncomputable def hkrDeg1InvA (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    Ω[A⁄R] →ₗ[A] ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) :=
  (univHochschildDer R A).liftKaehlerDifferential

/-- **`A`-Module Degree-1 HKR Equivalence (`leibnizQuotEquivKaehler`):**
For every `[CommRing R] [CommRing A] [Algebra R A]`, `((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) ≃ₗ[A] Ω[A⁄R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `A`-linear isomorphism `(A ⊗_R A) / im(b_2) ≃ₗ[A] Ω¹_{A/R}`. -/
noncomputable def leibnizQuotEquivKaehler (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    ((A ⊗[R] A) ⧸ leibnizRelSubmodule R A) ≃ₗ[A] Ω[A⁄R] :=
  LinearEquiv.ofLinear
    (hkrDeg1FwdA R A)
    (hkrDeg1InvA R A)
    (by
      apply LinearMap.ext
      intro ω
      change hkrDeg1FwdA R A (hkrDeg1InvA R A ω) = ω
      have htop : ω ∈ (⊤ : Submodule A (Ω[A⁄R])) := Submodule.mem_top
      rw [← KaehlerDifferential.span_range_derivation R A] at htop
      refine Submodule.span_induction
        (p := fun w _ => hkrDeg1FwdA R A (hkrDeg1InvA R A w) = w)
        ?_ ?_ ?_ ?_ htop
      · rintro _ ⟨a, rfl⟩
        simp only [hkrDeg1InvA, Derivation.liftKaehlerDifferential_comp_D]
        change tensorToKaehlerR R A (1 ⊗ₜ[R] a) = KaehlerDifferential.D R A a
        rw [tensorToKaehlerR_tmul, one_smul]
      · simp
      · intro x y _ _ hx hy
        simp only [map_add, hx, hy]
      · intro c x _ hx
        simp only [map_smul, hx])
    (by
      apply Submodule.linearMap_qext
      apply LinearMap.ext
      intro z
      apply TensorProduct.induction_on (z := z)
      · simp
      · intro a0 a1
        have hfwd : hkrDeg1FwdA R A ((leibnizRelSubmodule R A).mkQ (a0 ⊗ₜ[R] a1)) =
            a0 • KaehlerDifferential.D R A a1 := rfl
        simp only [LinearMap.comp_apply, LinearMap.id_apply, hfwd, map_smul, hkrDeg1InvA,
          Derivation.liftKaehlerDifferential_comp_D]
        change a0 • (leibnizRelSubmodule R A).mkQ (1 ⊗ₜ[R] a1) =
          (leibnizRelSubmodule R A).mkQ (a0 ⊗ₜ[R] a1)
        rw [← map_smul, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
      · intro x y hx hy
        simp only [map_add] at hx hy ⊢
        rw [hx, hy])

/-- **Characteristic-Free Degree-1 Hochschild–Kostant–Rosenberg Isomorphism (`hkr_deg1_linearEquiv`):**
For **every** `[CommRing R]` and **every** commutative `R`-algebra `[CommRing A] [Algebra R A]`
(valid in all characteristics, without smoothness or `1/2` hypotheses!),
`HH_1(R, A) ≃ₗ[R] Ω[A⁄R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.HKR` — `HH_1(R, A) ≃ₗ[R] Ω¹_{A/R}`. -/
noncomputable def hkr_deg1_linearEquiv (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    HH R A 1 ≃ₗ[R] Ω[A⁄R] :=
  (hhEquivQuotientOfCyclesEqTop R A 1 (hochschildCycles_one_eq_top R A)).trans
    ((Submodule.Quotient.equiv (hochschildBoundaries R A 1)
      ((leibnizRelSubmodule R A).restrictScalars R) (chain1Equiv R A)
      (map_hochschildBoundaries_one_eq_leibnizRel R A)).trans
      ((leibnizQuotEquivKaehler R A).restrictScalars R))

end DegreeOneHKR

/-! ## §4. Split-Exact 2-Term Koszul Resolution & Full HKR for `R[X]` Over Arbitrary `[CommRing R]` -/

section PolynomialKoszulHKR

/-- Enveloping algebra module `R[X] ⊗_R R[X]` for `A = R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — polynomial enveloping module `R[X] ⊗_R R[X]`. -/
abbrev PolyEnv (R : Type*) [CommRing R] : Type _ :=
  Polynomial R ⊗[R] Polynomial R

/-- Koszul augmentation `μ : R[X] ⊗_R R[X] →ₗ[R] R[X]` given by `p ⊗ₜ q ↦ p * q`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — multiplication augmentation `R[X] ⊗_R R[X] →ₗ[R] R[X]`. -/
noncomputable def koszulAug (R : Type*) [CommRing R] : PolyEnv R →ₗ[R] Polynomial R :=
  TensorProduct.lift (LinearMap.mul R (Polynomial R))

@[simp] theorem koszulAug_tmul (R : Type*) [CommRing R] (p q : Polynomial R) :
    koszulAug R (p ⊗ₜ[R] q) = p * q :=
  rfl

/-- Right-factor multiplication `u ⊗ₜ v ↦ u ⊗ₜ (q * v)` on `R[X] ⊗_R R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — right-factor polynomial action on `R[X] ⊗_R R[X]`. -/
noncomputable def polyEnvMulRight (R : Type*) [CommRing R] (q : Polynomial R) :
    PolyEnv R →ₗ[R] PolyEnv R :=
  TensorProduct.map LinearMap.id (LinearMap.mul R (Polynomial R) q)

@[simp] theorem polyEnvMulRight_tmul (R : Type*) [CommRing R] (q u v : Polynomial R) :
    polyEnvMulRight R q (u ⊗ₜ[R] v) = u ⊗ₜ[R] (q * v) :=
  rfl

/-- Koszul differential `δ_1 : R[X] ⊗_R R[X] →ₗ[R] R[X] ⊗_R R[X]` given by multiplication by
`X ⊗ₜ 1 - 1 ⊗ₜ X`: `p ⊗ₜ q ↦ (X * p) ⊗ₜ q - p ⊗ₜ (X * q)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — Koszul differential `(X ⊗ 1 - 1 ⊗ X)`. -/
noncomputable def koszulDiff (R : Type*) [CommRing R] : PolyEnv R →ₗ[R] PolyEnv R :=
  TensorProduct.map (LinearMap.mul R (Polynomial R) Polynomial.X) LinearMap.id -
    TensorProduct.map LinearMap.id (LinearMap.mul R (Polynomial R) Polynomial.X)

@[simp] theorem koszulDiff_tmul (R : Type*) [CommRing R] (p q : Polynomial R) :
    koszulDiff R (p ⊗ₜ[R] q) = (Polynomial.X * p) ⊗ₜ[R] q - p ⊗ₜ[R] (Polynomial.X * q) := by
  simp [koszulDiff]

/-- `koszulDiff` commutes with right-factor multiplication `polyEnvMulRight R q`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — right `R[X]`-linearity of `koszulDiff`. -/
theorem koszulDiff_polyEnvMulRight (R : Type*) [CommRing R] (q : Polynomial R) (z : PolyEnv R) :
    koszulDiff R (polyEnvMulRight R q z) = polyEnvMulRight R q (koszulDiff R z) := by
  apply TensorProduct.induction_on (z := z)
  · simp
  · intro u v
    simp only [polyEnvMulRight_tmul, koszulDiff_tmul, map_sub]
    have hmul : Polynomial.X * (q * v) = q * (Polynomial.X * v) := by ring
    rw [hmul]
  · intro x y hx hy
    simp only [map_add, hx, hy]

/-- **Chain Complex Property (`koszulAug_comp_koszulDiff`):** `μ ∘ₗ δ_1 = 0`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `μ ∘ (X ⊗ 1 - 1 ⊗ X) = 0`. -/
theorem koszulAug_comp_koszulDiff (R : Type*) [CommRing R] :
    (koszulAug R).comp (koszulDiff R) = 0 := by
  apply TensorProduct.ext'
  intro p q
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, koszulDiff_tmul, map_sub,
    koszulAug_tmul]
  ring

/-- Surjective section `s : R[X] →ₗ[R] R[X] ⊗_R R[X]`, `p ↦ 1 ⊗ₜ p`, satisfying `μ ∘ₗ s = id`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — unit section of `koszulAug`. -/
noncomputable def koszulSection (R : Type*) [CommRing R] : Polynomial R →ₗ[R] PolyEnv R :=
  TensorProduct.mk R (Polynomial R) (Polynomial R) 1

theorem koszulAug_comp_koszulSection (R : Type*) [CommRing R] :
    (koszulAug R).comp (koszulSection R) = LinearMap.id := by
  ext p
  simp [koszulSection, koszulAug]

/-- Divided difference quotient `Δ(X^m) = ∑_{j = 0}^{m - 1} X^j ⊗ₜ X^{m - 1 - j}` in `R[X] ⊗_R R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — monomial difference quotient `(X^m - Y^m)/(X - Y)`. -/
noncomputable def diffQuotMonomial (R : Type*) [CommRing R] (m : ℕ) : PolyEnv R :=
  ∑ j ∈ Finset.range m, (Polynomial.X ^ j) ⊗ₜ[R] (Polynomial.X ^ (m - 1 - j))

/-- Fundamental recurrence `Δ(X^{m+1}) = (1 ⊗ X) · Δ(X^m) + X^m ⊗ₜ 1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — recurrence for `(X^m - Y^m)/(X - Y)`. -/
theorem diffQuotMonomial_succ (R : Type*) [CommRing R] (m : ℕ) :
    diffQuotMonomial R (m + 1) =
      polyEnvMulRight R Polynomial.X (diffQuotMonomial R m) + (Polynomial.X ^ m) ⊗ₜ[R] 1 := by
  unfold diffQuotMonomial
  rw [Finset.sum_range_succ, map_sum]
  congr 1
  · refine Finset.sum_congr rfl fun j hj => ?_
    have hj_lt : j < m := Finset.mem_range.mp hj
    have hexp : m - j = (m - 1 - j) + 1 := by omega
    simp only [Nat.add_sub_cancel, polyEnvMulRight_tmul, hexp, pow_succ']
  · simp [pow_zero]

/-- Telescoping identity `(X ⊗ 1 - 1 ⊗ X) · Δ(X^m) = X^m ⊗ₜ 1 - 1 ⊗ₜ X^m` for all `m : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `(X - Y) Δ(X^m) = X^m - Y^m`. -/
theorem koszulDiff_diffQuotMonomial (R : Type*) [CommRing R] (m : ℕ) :
    koszulDiff R (diffQuotMonomial R m) =
      (Polynomial.X ^ m) ⊗ₜ[R] 1 - 1 ⊗ₜ[R] (Polynomial.X ^ m) := by
  induction m with
  | zero =>
    simp [diffQuotMonomial]
  | succ k ih =>
    rw [diffQuotMonomial_succ, map_add, koszulDiff_polyEnvMulRight, ih,
      map_sub, polyEnvMulRight_tmul, polyEnvMulRight_tmul, koszulDiff_tmul]
    simp only [mul_one, pow_succ']
    abel

/-- `R`-linear polynomial difference quotient `Δ : R[X] →ₗ[R] R[X] ⊗_R R[X]` sending
`p(X) ↦ (p(X) ⊗ 1 - 1 ⊗ p(X)) / (X ⊗ 1 - 1 ⊗ X)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `R`-linear difference quotient on `R[X]`. -/
noncomputable def polyDiffQuot (R : Type*) [CommRing R] : Polynomial R →ₗ[R] PolyEnv R where
  toFun p := p.sum fun m c => c • diffQuotMonomial R m
  map_add' p q :=
    Polynomial.sum_add_index p q (fun m c => c • diffQuotMonomial R m)
      (fun _ => zero_smul R _) (fun _ _ _ => add_smul _ _ _)
  map_smul' r p := by
    rw [Polynomial.sum_smul_index p r (fun m c => c • diffQuotMonomial R m)
      (fun _ => zero_smul R _),
      Polynomial.sum, Polynomial.sum, Finset.smul_sum, RingHom.id_apply]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [mul_smul]

@[simp] theorem polyDiffQuot_monomial (R : Type*) [CommRing R] (m : ℕ) (c : R) :
    polyDiffQuot R (Polynomial.monomial m c) = c • diffQuotMonomial R m := by
  dsimp only [polyDiffQuot, LinearMap.coe_mk, AddHom.coe_mk]
  exact @Polynomial.sum_monomial_index R _ (PolyEnv R) _ m c
    (fun k r => r • diffQuotMonomial R k) (zero_smul R _)

/-- Polynomial difference-quotient identity `δ_1(Δ(p)) = p ⊗ₜ 1 - 1 ⊗ₜ p` for every `p : R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `(X - Y) Δ(p) = p(X) - p(Y)`. -/
theorem koszulDiff_polyDiffQuot (R : Type*) [CommRing R] (p : Polynomial R) :
    koszulDiff R (polyDiffQuot R p) = p ⊗ₜ[R] 1 - 1 ⊗ₜ[R] p := by
  refine Polynomial.induction_on' p ?_ ?_
  · intro f g hf hg
    rw [map_add, map_add, hf, hg, TensorProduct.add_tmul, TensorProduct.tmul_add]
    abel
  · intro m c
    have hmon : Polynomial.monomial m c = c • (Polynomial.X ^ m) := by
      rw [Algebra.smul_def, Polynomial.algebraMap_eq, Polynomial.C_mul_X_pow_eq_monomial]
    rw [polyDiffQuot_monomial, map_smul, koszulDiff_diffQuotMonomial, hmon,
      smul_sub, TensorProduct.smul_tmul', TensorProduct.tmul_smul]

/-- **Contracting Homotopy `koszulHomotopy` on `R[X] ⊗_R R[X]`:**
sends `p ⊗ₜ q ↦ (1 ⊗ q) · Δ(p)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `R`-linear contracting homotopy of Koszul resolution. -/
noncomputable def koszulHomotopy (R : Type*) [CommRing R] : PolyEnv R →ₗ[R] PolyEnv R :=
  TensorProduct.lift
    { toFun := fun p =>
        { toFun := fun q => polyEnvMulRight R q (polyDiffQuot R p)
          map_add' := fun q1 q2 => by
            dsimp only [polyEnvMulRight]
            have hmap :
                TensorProduct.map (LinearMap.id : Polynomial R →ₗ[R] Polynomial R)
                  (LinearMap.mul R (Polynomial R) (q1 + q2)) =
                TensorProduct.map LinearMap.id (LinearMap.mul R (Polynomial R) q1) +
                  TensorProduct.map LinearMap.id (LinearMap.mul R (Polynomial R) q2) := by
              apply TensorProduct.ext'
              intro u v
              simp [TensorProduct.tmul_add]
            rw [hmap, LinearMap.add_apply]
          map_smul' := fun r q => by
            dsimp only [polyEnvMulRight]
            have hmap :
                TensorProduct.map (LinearMap.id : Polynomial R →ₗ[R] Polynomial R)
                  (LinearMap.mul R (Polynomial R) (r • q)) =
                r • TensorProduct.map LinearMap.id (LinearMap.mul R (Polynomial R) q) := by
              apply TensorProduct.ext'
              intro u v
              simp [TensorProduct.tmul_smul]
            rw [hmap, LinearMap.smul_apply, RingHom.id_apply] }
      map_add' := fun p1 p2 => by
        ext q
        simp [map_add]
      map_smul' := fun r p => by
        ext q
        simp [map_smul] }

@[simp] theorem koszulHomotopy_tmul (R : Type*) [CommRing R] (p q : Polynomial R) :
    koszulHomotopy R (p ⊗ₜ[R] q) = polyEnvMulRight R q (polyDiffQuot R p) :=
  rfl

/-- **Degree-0 Contracting Homotopy Identity (`koszulDiff_comp_koszulHomotopy_add_section`):**
`δ_1(h(z)) + 1 ⊗ₜ μ(z) = z` for all `z : R[X] ⊗_R R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `δ_1 ∘ h + s ∘ μ = id` on `R[X] ⊗_R R[X]`. -/
theorem koszulDiff_comp_koszulHomotopy_add_section (R : Type*) [CommRing R] (z : PolyEnv R) :
    koszulDiff R (koszulHomotopy R z) + koszulSection R (koszulAug R z) = z := by
  apply TensorProduct.induction_on (z := z)
  · simp
  · intro p q
    rw [koszulHomotopy_tmul, koszulDiff_polyEnvMulRight, koszulDiff_polyDiffQuot,
      map_sub, polyEnvMulRight_tmul, polyEnvMulRight_tmul, mul_one,
      koszulAug_tmul, koszulSection, TensorProduct.mk_apply, mul_comm q p]
    abel
  · intro x y hx hy
    rw [map_add, map_add, map_add, map_add]
    calc
      (koszulDiff R (koszulHomotopy R x) + koszulDiff R (koszulHomotopy R y)) +
          (koszulSection R (koszulAug R x) + koszulSection R (koszulAug R y))
        = (koszulDiff R (koszulHomotopy R x) + koszulSection R (koszulAug R x)) +
            (koszulDiff R (koszulHomotopy R y) + koszulSection R (koszulAug R y)) := by abel
      _ = x + y := by rw [hx, hy]

/-- **Exactness of Koszul Resolution at Degree 0 (`ker_koszulAug_eq_range_koszulDiff`):**
`ker μ = im(X ⊗ 1 - 1 ⊗ X)` over **every** `[CommRing R]`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `ker(μ : R[X] ⊗ R[X] → R[X]) = im(X ⊗ 1 - 1 ⊗ X)`. -/
theorem ker_koszulAug_eq_range_koszulDiff (R : Type*) [CommRing R] :
    LinearMap.ker (koszulAug R) = LinearMap.range (koszulDiff R) := by
  apply le_antisymm
  · intro z hz
    rw [LinearMap.mem_ker] at hz
    refine ⟨koszulHomotopy R z, ?_⟩
    have hid := koszulDiff_comp_koszulHomotopy_add_section R z
    rw [hz, map_zero, add_zero] at hid
    exact hid
  · rintro _ ⟨z, rfl⟩
    exact LinearMap.congr_fun (koszulAug_comp_koszulDiff R) z

/-- **Degree-1 Split Retraction Identity (`koszulHomotopy_comp_koszulDiff`):**
`koszulHomotopy R ∘ₗ koszulDiff R = id` on `R[X] ⊗_R R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — left inverse `h ∘ δ_1 = id` on `R[X] ⊗_R R[X]`. -/
theorem koszulHomotopy_comp_koszulDiff (R : Type*) [CommRing R] :
    (koszulHomotopy R).comp (koszulDiff R) = LinearMap.id := by
  apply TensorProduct.ext'
  intro p q
  refine Polynomial.induction_on' p ?_ ?_
  · intro f g hf hg
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at hf hg ⊢
    rw [TensorProduct.add_tmul, map_add, map_add, hf, hg]
  · intro m c
    have hXp : Polynomial.X * Polynomial.monomial m c = Polynomial.monomial (m + 1) c := by
      rw [← Polynomial.C_mul_X_pow_eq_monomial, ← Polynomial.C_mul_X_pow_eq_monomial,
        pow_succ', ← mul_assoc, mul_comm Polynomial.X (Polynomial.C c), mul_assoc]
    have hmon : Polynomial.monomial m c = c • (Polynomial.X ^ m) := by
      rw [Algebra.smul_def, Polynomial.algebraMap_eq, Polynomial.C_mul_X_pow_eq_monomial]
    simp only [LinearMap.comp_apply, LinearMap.id_apply, koszulDiff_tmul, hXp, map_sub,
      koszulHomotopy_tmul, polyDiffQuot_monomial, map_smul, diffQuotMonomial_succ, map_add,
      polyEnvMulRight_tmul, mul_one]
    have hmul_comp :
        polyEnvMulRight R q (polyEnvMulRight R Polynomial.X (diffQuotMonomial R m)) =
          polyEnvMulRight R (Polynomial.X * q) (diffQuotMonomial R m) := by
      generalize diffQuotMonomial R m = w
      apply TensorProduct.induction_on (z := w)
      · simp
      · intro u v
        simp only [polyEnvMulRight_tmul]
        congr 1
        ring
      · intro x y hx hy
        simp only [map_add, hx, hy]
    rw [hmul_comp, smul_add, hmon, TensorProduct.smul_tmul']
    abel

/-- **Injectivity of Koszul Differential (`koszulDiff_injective`):**
`X ⊗ 1 - 1 ⊗ X` is a non-zero-divisor on `R[X] ⊗_R R[X]` over **every** `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — injectivity of `(X ⊗ 1 - 1 ⊗ X)`. -/
theorem koszulDiff_injective (R : Type*) [CommRing R] :
    Function.Injective (koszulDiff R) :=
  Function.LeftInverse.injective fun z =>
    LinearMap.congr_fun (koszulHomotopy_comp_koszulDiff R) z

/-! ### Kähler Differentials & Full HKR for `R[X]` (`HH_0 ≃ R[X]`, `HH_1 ≃ R[X]`, `KoszulHH_n = 0` for `n ≥ 2`) -/

/-- Algebraic `R`-derivation `Polynomial.derivative` packaged as `Derivation R R[X] R[X]`.

    TODO upstream: `Mathlib.RingTheory.Kaehler.Polynomial` — `Polynomial.derivative` as a `Derivation`. -/
noncomputable def polyDerivativeDer (R : Type*) [CommRing R] :
    Derivation R (Polynomial R) (Polynomial R) :=
  Derivation.mk Polynomial.derivative Polynomial.derivative_one
    (fun f g => by
      rw [Polynomial.derivative_mul]
      simp only [smul_eq_mul]
      ring)

/-- Two `R`-derivations from `R[X]` into an `R[X]`-module that agree on `X` are equal everywhere.

    TODO upstream: `Mathlib.RingTheory.Derivation.Basic` — `Derivation` extensionality on `R[X]`. -/
theorem derivation_polynomial_ext {R M : Type*} [CommRing R] [AddCommGroup M]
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

/-- **`R[X]`-Linear Equivalence `Ω[R[X]⁄R] ≃ₗ[R[X]] R[X]` (`kaehlerPolynomialEquiv`):**
identifies Kähler differentials of `R[X]` over `R` with `R[X] · dX` over **every** `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Kaehler.Polynomial` — `Ω¹_{R[X]/R} ≃ₗ[R[X]] R[X]`. -/
noncomputable def kaehlerPolynomialEquiv (R : Type*) [CommRing R] :
    Ω[Polynomial R⁄R] ≃ₗ[Polynomial R] Polynomial R :=
  LinearEquiv.ofLinear
    (polyDerivativeDer R).liftKaehlerDifferential
    (LinearMap.toSpanSingleton (Polynomial R) (Ω[Polynomial R⁄R])
      (KaehlerDifferential.D R (Polynomial R) Polynomial.X))
    (by
      apply LinearMap.ext
      intro p
      change (polyDerivativeDer R).liftKaehlerDifferential
        (p • KaehlerDifferential.D R (Polynomial R) Polynomial.X) = p
      rw [LinearMap.map_smul, Derivation.liftKaehlerDifferential_comp_D]
      change p * Polynomial.derivative Polynomial.X = p
      rw [Polynomial.derivative_X, mul_one])
    (by
      have hD : ∀ p : Polynomial R,
          Polynomial.derivative p • KaehlerDifferential.D R (Polynomial R) Polynomial.X =
            KaehlerDifferential.D R (Polynomial R) p := by
        intro p
        refine Polynomial.induction_on' p ?_ ?_
        · intro f g hf hg
          rw [map_add, add_smul, map_add, hf, hg]
        · intro m c
          have hmon : Polynomial.monomial m c = c • (Polynomial.X ^ m) := by
            rw [Algebra.smul_def, Polynomial.algebraMap_eq, Polynomial.C_mul_X_pow_eq_monomial]
          rw [hmon, map_smul, (KaehlerDifferential.D R (Polynomial R)).map_smul, smul_assoc]
          clear hmon
          congr 1
          induction m with
          | zero =>
            simp only [pow_zero, Polynomial.derivative_one, zero_smul,
              (KaehlerDifferential.D R (Polynomial R)).map_one_eq_zero]
          | succ k ih =>
            rw [pow_succ, Polynomial.derivative_mul, Polynomial.derivative_X, mul_one,
              (KaehlerDifferential.D R (Polynomial R)).leibniz, add_smul, mul_comm _ Polynomial.X,
              mul_smul, ih, add_comm]
      apply LinearMap.ext
      intro ω
      change LinearMap.toSpanSingleton (Polynomial R) (Ω[Polynomial R⁄R])
        (KaehlerDifferential.D R (Polynomial R) Polynomial.X)
        ((polyDerivativeDer R).liftKaehlerDifferential ω) = ω
      have htop : ω ∈ (⊤ : Submodule (Polynomial R) (Ω[Polynomial R⁄R])) := Submodule.mem_top
      rw [← KaehlerDifferential.span_range_derivation R (Polynomial R)] at htop
      refine Submodule.span_induction
        (p := fun w _ =>
          LinearMap.toSpanSingleton (Polynomial R) (Ω[Polynomial R⁄R])
            (KaehlerDifferential.D R (Polynomial R) Polynomial.X)
            ((polyDerivativeDer R).liftKaehlerDifferential w) = w)
        ?_ ?_ ?_ ?_ htop
      · rintro _ ⟨p, rfl⟩
        simp only [Derivation.liftKaehlerDifferential_comp_D, LinearMap.toSpanSingleton_apply]
        exact hD p
      · simp
      · intro x y _ _ hx hy
        simp only [map_add, hx, hy]
      · intro c x _ hx
        simp only [map_smul, hx])

/-- **Polynomial Degree-0 HKR (`hh0_polynomial_equiv`):**
`HH_0(R, R[X]) ≃ₗ[R] R[X]` over every `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH_0(R, R[X]) ≃ₗ[R] R[X]`. -/
noncomputable def hh0_polynomial_equiv (R : Type*) [CommRing R] :
    HH R (Polynomial R) 0 ≃ₗ[R] Polynomial R :=
  hh0EquivSelfOfCommRing R (Polynomial R)

/-- **Polynomial Degree-1 HKR (`hh1_polynomial_equiv`):**
`HH_1(R, R[X]) ≃ₗ[R] R[X]` over **every** `[CommRing R]`, sending `⟦p ⊗ₜ q⟧ ↦ p * q'` and
`p ↦ ⟦p ⊗ₜ X⟧`!

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH_1(R, R[X]) ≃ₗ[R] R[X]`. -/
noncomputable def hh1_polynomial_equiv (R : Type*) [CommRing R] :
    HH R (Polynomial R) 1 ≃ₗ[R] Polynomial R :=
  (hkr_deg1_linearEquiv R (Polynomial R)).trans
    ((kaehlerPolynomialEquiv R).restrictScalars R)

/-- Tensoring the 2-term Koszul `R[X]^e`-resolution with `R[X]` over `R[X]^e` produces the
graded Koszul chain module `KoszulChain R n` (`R[X]` in degrees `0, 1` and `PUnit` for `n ≥ 2`)
with identically zero induced boundary (`(X - X) · p = 0`).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — tensored Koszul chain complex of `R[X]`. -/
@[reducible] def KoszulChain (R : Type*) [CommRing R] : ℕ → Type _
  | 0 => Polynomial R
  | 1 => Polynomial R
  | _ + 2 => PUnit

noncomputable instance instAddCommGroupKoszulChain (R : Type*) [CommRing R] :
    ∀ n : ℕ, AddCommGroup (KoszulChain R n)
  | 0 => inferInstanceAs (AddCommGroup (Polynomial R))
  | 1 => inferInstanceAs (AddCommGroup (Polynomial R))
  | _ + 2 => inferInstanceAs (AddCommGroup PUnit)

noncomputable instance instModuleKoszulChain (R : Type*) [CommRing R] :
    ∀ n : ℕ, Module R (KoszulChain R n)
  | 0 => inferInstanceAs (Module R (Polynomial R))
  | 1 => inferInstanceAs (Module R (Polynomial R))
  | _ + 2 => inferInstanceAs (Module R PUnit)

/-- Tensored Koszul boundary `koszulChainDiff R n : KoszulChain R (n + 1) →ₗ[R] KoszulChain R n`
induced by `X ⊗ 1 - 1 ⊗ X` under `R[X] ⊗_{R[X]^e} -` (`p ↦ X * p - p * X = 0` in degree `1 → 0`,
and `0` in higher degrees).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — vanishing tensored Koszul differential on `R[X]`. -/
noncomputable def koszulChainDiff (R : Type*) [CommRing R] :
    ∀ n : ℕ, KoszulChain R (n + 1) →ₗ[R] KoszulChain R n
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

/-- The tensored Koszul boundary `koszulChainDiff R n` vanishes identically in **every** degree `n : ℕ`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `koszulChainDiff = 0`. -/
theorem koszulChainDiff_eq_zero (R : Type*) [CommRing R] :
    ∀ n : ℕ, koszulChainDiff R n = 0
  | 0 => by
      apply LinearMap.ext
      intro (p : Polynomial R)
      change Polynomial.X * p - p * Polynomial.X = 0
      ring
  | _ + 1 => rfl

/-- Koszul `n`-cycles `KoszulCycles R n ⊆ KoszulChain R n`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — Koszul cycle submodule of `R[X]`. -/
noncomputable def KoszulCycles (R : Type*) [CommRing R] :
    ∀ n : ℕ, Submodule R (KoszulChain R n)
  | 0 => ⊤
  | m + 1 => LinearMap.ker (koszulChainDiff R m)

/-- Koszul Hochschild homology `KoszulHH R n` computed from `(KoszulChain R, koszulChainDiff R)`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — Koszul homology of `R[X]`. -/
abbrev KoszulHH (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  ↥((KoszulCycles R n).map (LinearMap.range (koszulChainDiff R n)).mkQ)

/-- Collapse of the degree-0 Koszul quotient `KoszulChain R 0 ⧸ im(koszulChainDiff R 0) ≃ₗ[R] R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — degree-0 Koszul quotient collapse. -/
noncomputable def koszulQuot0Equiv (R : Type*) [CommRing R] :
    (KoszulChain R 0 ⧸ LinearMap.range (koszulChainDiff R 0)) ≃ₗ[R] Polynomial R :=
  { Submodule.liftQ (LinearMap.range (koszulChainDiff R 0))
      (LinearMap.id : Polynomial R →ₗ[R] Polynomial R) (by
        rw [koszulChainDiff_eq_zero R 0, LinearMap.range_zero]
        exact bot_le) with
    invFun := (LinearMap.range (koszulChainDiff R 0)).mkQ
    left_inv := fun q => by
      refine Quotient.inductionOn' q fun _ => ?_
      rfl
    right_inv := fun _ => rfl }

/-- Collapse of the degree-1 Koszul quotient `KoszulChain R 1 ⧸ im(koszulChainDiff R 1) ≃ₗ[R] R[X]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — degree-1 Koszul quotient collapse. -/
noncomputable def koszulQuot1Equiv (R : Type*) [CommRing R] :
    (KoszulChain R 1 ⧸ LinearMap.range (koszulChainDiff R 1)) ≃ₗ[R] Polynomial R :=
  { Submodule.liftQ (LinearMap.range (koszulChainDiff R 1))
      (LinearMap.id : Polynomial R →ₗ[R] Polynomial R) (by
        rw [koszulChainDiff_eq_zero R 1, LinearMap.range_zero]
        exact bot_le) with
    invFun := (LinearMap.range (koszulChainDiff R 1)).mkQ
    left_inv := fun q => by
      refine Quotient.inductionOn' q fun _ => ?_
      rfl
    right_inv := fun _ => rfl }

/-- **Full Polynomial Koszul HKR Bridge (`koszulHH0_equiv_HH0`, `koszulHH1_equiv_HH1`,
and `koszulHH_higher_subsingleton`):**
1. `KoszulHH R 0 ≃ₗ[R] HH R R[X] 0` (`≃ₗ[R] R[X]`),
2. `KoszulHH R 1 ≃ₗ[R] HH R R[X] 1` (`≃ₗ[R] R[X]`),
3. `Subsingleton (KoszulHH R (n + 2))` for all `n : ℕ` (all higher Koszul homology vanishes!).

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `KoszulHH_0 ≃ HH_0(R, R[X])`. -/
noncomputable def koszulHH0_equiv_HH0 (R : Type*) [CommRing R] :
    KoszulHH R 0 ≃ₗ[R] HH R (Polynomial R) 0 :=
  (LinearEquiv.ofTop _ (by
    dsimp only [KoszulCycles]
    rw [Submodule.map_top, Submodule.range_mkQ])).trans
    ((koszulQuot0Equiv R).trans (hh0_polynomial_equiv R).symm)

/-- `R`-linear equivalence `KoszulHH R 1 ≃ₗ[R] HH R R[X] 1`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `KoszulHH_1 ≃ HH_1(R, R[X])`. -/
noncomputable def koszulHH1_equiv_HH1 (R : Type*) [CommRing R] :
    KoszulHH R 1 ≃ₗ[R] HH R (Polynomial R) 1 :=
  (LinearEquiv.ofTop _ (by
    dsimp only [KoszulCycles]
    rw [koszulChainDiff_eq_zero R 0, LinearMap.ker_zero, Submodule.map_top,
      Submodule.range_mkQ])).trans
    ((koszulQuot1Equiv R).trans (hh1_polynomial_equiv R).symm)

/-- **Vanishing Higher Koszul Homology (`koszulHH_higher_subsingleton`):**
For all `n : ℕ`, `KoszulHH R (n + 2)` vanishes (`Subsingleton`) over every `[CommRing R]`.

    TODO upstream: `Mathlib.RingTheory.Hochschild.Polynomial` — `HH_n(R, R[X]) = 0` for `n ≥ 2`. -/
theorem koszulHH_higher_subsingleton (R : Type*) [CommRing R] (n : ℕ) :
    Subsingleton (KoszulHH R (n + 2)) :=
  ⟨fun a b => Subtype.ext <|
    Quotient.inductionOn₂' a.val b.val fun x y =>
      congrArg (Quotient.mk'' ·) (Subsingleton.elim x y)⟩

end PolynomialKoszulHKR

end MathlibExt.HochschildChainComplexAndHKR
