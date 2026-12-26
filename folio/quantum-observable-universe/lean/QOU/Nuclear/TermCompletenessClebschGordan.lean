/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.TermCompleteness
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Self-Duality `V* ≅ V` and `SU_q(2)` Clebsch–Gordan Rank Caps Over `[CommRing R]` (`qou-tcl0`)

`QOU.Nuclear.TermCompleteness` (`qou-myts` / `qou-tcl0`) derives the complete `block × rank × channel`
observable ledger on `n = 3A` quark strands (`Channel.maxRank`, `maxRank_eq_bodyRanks`, `bodyRank_qdim`,
`multiplet_rank_count`) modulo two cited standard inputs ([kassel1995] Ch. VII):
1. Self-duality `V* ≅ V` of the fundamental `U_q(sl₂)` module `V = R²` (identifying the `b`-body
   operator algebra `End(V^{⊗ b}) ≅ V^{⊗ b} ⊗ (V^{⊗ b})*` with `V^{⊗ 2b}`); and
2. The `SU_q(2)` Clebsch–Gordan decomposition capping operator tensor ranks at `r ≤ b` on `b`-body
   channels (`flavour` `r ≤ 1`, `em` `r ≤ 2`) and at `r ≤ 2T` inside each isospin-`T` multiplet.

This module discharges **both** citations constructively (`0 sorry`, standard axioms only, `0 Real.*`,
**`0` `[Field]` binders** — every definition and theorem holds over an arbitrary `[CommRing R]` with
unit parameter `q : Rˣ`):

1. **§1 Division-Free `[CommRing R]` `U_q(sl₂)` Modules, Antipode Dual `V*`, & `q`-Symplectic `V* ≅ V`:**
   - Defines cleared-commutator `U_q(sl₂)` representation data `CommRingRep R q ι`
     (`(q - q⁻¹) • [E, F] = K - K⁻¹`), tensor product `CommRingRep.tensor`, Hopf-antipode dual
     `CommRingRep.dual` (`S(E) = -E K⁻¹`, `S(F) = -K F`, `S(K^{±1}) = K^{∓1}`), and canonical
     evaluation morphism `evalRow_intertwines : ρ.dual ⊗ ρ → trivialRep`.
   - Constructs the unimodular `q`-symplectic matrix `qSymplecticMat q = kop ![![0, 1], ![-q⁻¹, 0]]`
     (`det = q⁻¹ ∈ Rˣ`), proves **`fund_selfDual_iso`** (`V ≅ V*` as `U_q(sl₂)` modules over any
     `[CommRing R]`), induces **`qSymplecticDualEquiv`** (`(Fin 2 → R) ≃ₗ[R] ((Fin 2 → R) →ₗ[R] R)`),
     proves invariance of `ω_q(e₀, e₁) = 1, ω_q(e₁, e₀) = -q⁻¹` on `fundRep' ⊗ fundRep' → trivial`,
     and derives the 1-body and 2-body operator-algebra isomorphisms **`endFund_iso_fundTensorFund`**
     (`V ⊗ V* ≅ V ⊗ V`) and **`twoBodyEnd_iso_powFour`** (`(V ⊗ V*)^{⊗ 2} ≅ (V ⊗ V)^{⊗ 2}`).

2. **§2 Explicit Module-Level 1-Body Clebsch–Gordan Decomposition `End_R(R²) ≅ V_2(R) ⊕ V_0(R)`:**
   - Constructs `spinOneRep R q` (`V_2(R)` on `Fin 3`) and `spinOnePlusZeroRep R q` (`V_2(R) ⊕ V_0(R)`)
     over **any** `[CommRing R]`.
   - Proves **`cgEmbedMat_intertwines`** (`V_2(R) ⊕ V_0(R) → V ⊗ V`) and the cleared-denominator
     projection identities `cgClearedProjMat * cgEmbedMat = (q + q⁻¹) • 1` and
     `cgEmbedMat * cgClearedProjMat = (q + q⁻¹) • 1` over **every** `[CommRing R]`,
     promoting to an exact `U_q(sl₂)`-module isomorphism **`endFund_iso_spinOnePlusZero`**
     (`V ⊗ V* ≅ V_2(R) ⊕ V_0(R)`) whenever `IsUnit ((q : R) + (↑q⁻¹ : R))`.

3. **§3 Universal `[CommRing R]` Clebsch–Gordan Character Calculus & Formal Grothendieck Uniqueness:**
   - Defines `ch_V m q = ∑_{j=0}^m q^{m - 2j} ∈ R` for any `[CommRing R]`, `q : Rˣ`.
   - Proves **`su2_cg_step`** (`ch_V (m+1) q * ch_V 1 q = ch_V (m+2) q + ch_V m q`),
     **`oneBody_cg_decomp`** (`ch_V 1 q ^ 2 = ch_V 2 q + ch_V 0 q`),
     **`twoBody_cg_decomp`** (`(ch_V 2 q + ch_V 0 q)^2 = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q`),
     **`su2_cg_general`** (`ch_V a q * ch_V b q = ∑_{k=0}^{min(a,b)} ch_V (a + b - 2k) q`),
     **`multiplet_end_cg_decomp`** (`ch_V t q ^ 2 = ∑_{r=0}^t ch_V (2r) q`), and
     **`bBody_cg_decomp`** (`(ch_V 1 q ^ 2)^b = ∑_{r=0}^b bBodyMult b r * ch_V (2r) q`).
   - Proves triangular linear independence **`ch_V_sum_eq_zero_imp_zero`** in `LaurentPolynomial R`,
     certifying that all multiplicities strictly above `r = b` (for `b`-body operators) and strictly
     above `r = 2T` (for multiplet `V_T`) vanish identically (`bBody_rank_cap_unique`,
     `multiplet_rank_cap_unique`).

4. **§4 Direct Wigner–Eckart Equivalence with `TermCompleteness.index`:**
   - Proves **`index_iff_clebschGordan_support`**: an entry `(c, k, r)` belongs to
     `TermCompleteness.index n` iff `k ∈ blocks n` and `r` has non-zero Clebsch–Gordan multiplicity
     in both channel `c` and multiplet `End(V_T)`.

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. VII
-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247-252
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-/

set_option autoImplicit false

namespace QOU.Nuclear.TermCompletenessClebschGordan

open Finset
open scoped BigOperators

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back. `X ⊗ₑ Y` is the tensor product of operators on product index
types (the operator form of the Kronecker product), `ktr X` the transpose operator and
`kds X Y` the block-diagonal operator on a sum index type. -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

/-! ### Tensor product of operators -/

/-- The tensor product `X ⊗ₑ Y` of operators on product index types:
`ent (X ⊗ₑ Y) (a, a') (b, b') = ent X a b * ent Y a' b'`. -/
def ktens (X : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) :
    (n × n' → R) →ₗ[R] (m × m' → R) :=
  kop fun a b => ent X a.1 b.1 * ent Y a.2 b.2

@[inherit_doc] scoped infixl:100 " ⊗ₑ " => ktens

theorem ent_ktens (X : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) (a : m × m')
    (b : n × n') : ent (X ⊗ₑ Y) a b = ent X a.1 b.1 * ent Y a.2 b.2 := by
  rw [ktens, ent_kop]

variable {p' : Type*} [Fintype p'] [DecidableEq p']

theorem comp_ktens_comp (X : (n → R) →ₗ[R] (m → R)) (X' : (p → R) →ₗ[R] (n → R))
    (Y : (n' → R) →ₗ[R] (m' → R)) (Y' : (p' → R) →ₗ[R] (n' → R)) :
    (X ∘ₗ X') ⊗ₑ (Y ∘ₗ Y') = (X ⊗ₑ Y) ∘ₗ (X' ⊗ₑ Y') := by
  refine ext_ent fun a b => ?_
  rw [ent_comp, Fintype.sum_prod_type]
  simp only [ent_ktens, ent_comp, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun k' _ => ?_
  ring

theorem mul_ktens_mul (X X' : Module.End R (n → R)) (Y Y' : Module.End R (n' → R)) :
    (X * X') ⊗ₑ (Y * Y') = (X ⊗ₑ Y) * (X' ⊗ₑ Y') :=
  comp_ktens_comp X X' Y Y'

theorem one_ktens_one :
    (1 : Module.End R (n → R)) ⊗ₑ (1 : Module.End R (n' → R)) = 1 := by
  refine ext_ent fun a b => ?_
  simp only [ent_ktens, ent_one, Prod.ext_iff]
  by_cases h1 : a.1 = b.1 <;> by_cases h2 : a.2 = b.2 <;> simp [h1, h2]

theorem id_ktens_id :
    (LinearMap.id : (n → R) →ₗ[R] (n → R)) ⊗ₑ (LinearMap.id : (n' → R) →ₗ[R] (n' → R)) =
      LinearMap.id :=
  one_ktens_one

theorem add_ktens (X X' : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) :
    (X + X') ⊗ₑ Y = X ⊗ₑ Y + X' ⊗ₑ Y :=
  ext_ent fun a b => by simp only [ent_ktens, ent_add, add_mul]

theorem ktens_add (X : (n → R) →ₗ[R] (m → R)) (Y Y' : (n' → R) →ₗ[R] (m' → R)) :
    X ⊗ₑ (Y + Y') = X ⊗ₑ Y + X ⊗ₑ Y' :=
  ext_ent fun a b => by simp only [ent_ktens, ent_add, mul_add]

theorem sub_ktens (X X' : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) :
    (X - X') ⊗ₑ Y = X ⊗ₑ Y - X' ⊗ₑ Y :=
  ext_ent fun a b => by simp only [ent_ktens, ent_sub, sub_mul]

theorem ktens_sub (X : (n → R) →ₗ[R] (m → R)) (Y Y' : (n' → R) →ₗ[R] (m' → R)) :
    X ⊗ₑ (Y - Y') = X ⊗ₑ Y - X ⊗ₑ Y' :=
  ext_ent fun a b => by simp only [ent_ktens, ent_sub, mul_sub]

theorem smul_ktens (c : R) (X : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) :
    (c • X) ⊗ₑ Y = c • (X ⊗ₑ Y) :=
  ext_ent fun a b => by simp only [ent_ktens, ent_smul, mul_assoc]

theorem ktens_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (Y : (n' → R) →ₗ[R] (m' → R)) :
    X ⊗ₑ (c • Y) = c • (X ⊗ₑ Y) :=
  ext_ent fun a b => by simp only [ent_ktens, ent_smul]; ring

/-! ### Transpose -/

variable [Fintype m] [DecidableEq m]

/-- The transpose operator: `ent (ktr X) i j = ent X j i`. -/
def ktr (X : (n → R) →ₗ[R] (m → R)) : (m → R) →ₗ[R] (n → R) := kop fun i j => ent X j i

theorem ent_ktr (X : (n → R) →ₗ[R] (m → R)) (i : n) (j : m) : ent (ktr X) i j = ent X j i := by
  rw [ktr, ent_kop]

theorem ktr_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) :
    ktr (X ∘ₗ Y) = ktr Y ∘ₗ ktr X :=
  ext_ent fun i j => by
    simp only [ent_ktr, ent_comp]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _

theorem ktr_mul (X Y : Module.End R (m → R)) : ktr (X * Y) = ktr Y * ktr X :=
  ktr_comp X Y

theorem ktr_one : ktr (1 : Module.End R (m → R)) = 1 :=
  ext_ent fun i j => by simp only [ent_ktr, ent_one, eq_comm]

theorem ktr_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) : ktr (c • X) = c • ktr X :=
  ext_ent fun i j => by simp only [ent_ktr, ent_smul]

theorem ktr_sub (X Y : (n → R) →ₗ[R] (m → R)) : ktr (X - Y) = ktr X - ktr Y :=
  ext_ent fun i j => by simp only [ent_ktr, ent_sub]

theorem ktr_neg (X : (n → R) →ₗ[R] (m → R)) : ktr (-X) = -ktr X :=
  ext_ent fun i j => by simp only [ent_ktr, ent_neg]

/-! ### Block-diagonal operators -/

/-- The block-diagonal operator `X ⊕ Y` on `m ⊕ n`. -/
def kds (X : Module.End R (m → R)) (Y : Module.End R (n → R)) : Module.End R (m ⊕ n → R) :=
  kop fun a b => match a, b with
    | Sum.inl i, Sum.inl j => ent X i j
    | Sum.inr i, Sum.inr j => ent Y i j
    | _, _ => 0

theorem kds_mul (X X' : Module.End R (m → R)) (Y Y' : Module.End R (n → R)) :
    kds X Y * kds X' Y' = kds (X * X') (Y * Y') :=
  ext_ent fun a b => by
    rcases a with a | a <;> rcases b with b | b <;>
      simp [kds, ent_mul, ent_kop, Fintype.sum_sum_type]

theorem kds_one : kds (1 : Module.End R (m → R)) (1 : Module.End R (n → R)) = 1 :=
  ext_ent fun a b => by
    rcases a with a | a <;> rcases b with b | b <;> simp [kds, ent_kop, ent_one]

theorem kds_smul (c : R) (X : Module.End R (m → R)) (Y : Module.End R (n → R)) :
    kds (c • X) (c • Y) = c • kds X Y :=
  ext_ent fun a b => by
    rcases a with a | a <;> rcases b with b | b <;> simp [kds, ent_kop, ent_smul]

theorem kds_sub (X X' : Module.End R (m → R)) (Y Y' : Module.End R (n → R)) :
    kds (X - X') (Y - Y') = kds X Y - kds X' Y' :=
  ext_ent fun a b => by
    rcases a with a | a <;> rcases b with b | b <;> simp [kds, ent_kop, ent_sub]

end Kernel


/-! ## §1 Division-Free `[CommRing R]` `U_q(sl₂)` Modules, Antipode Dual `V*`, & `V* ≅ V` -/

section CommRingQuantumSl2

section UnitHelpers

variable {R : Type*} [CommRing R]

private theorem q_sq_mul_qinv_sq (q : Rˣ) : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by
  calc
    (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = ((q : R) * (↑q⁻¹ : R)) ^ 2 := by ring
    _ = 1 ^ 2 := by rw [Units.mul_inv]
    _ = 1 := one_pow 2

private theorem qinv_sq_mul_q_sq (q : Rˣ) : (↑q⁻¹ : R) ^ 2 * (q : R) ^ 2 = 1 := by
  rw [mul_comm, q_sq_mul_qinv_sq]

private theorem q_sq_mul_qinv (q : Rˣ) : (q : R) ^ 2 * (↑q⁻¹ : R) = (q : R) := by
  calc
    (q : R) ^ 2 * (↑q⁻¹ : R) = (q : R) * ((q : R) * (↑q⁻¹ : R)) := by ring
    _ = (q : R) * 1 := by rw [Units.mul_inv]
    _ = (q : R) := mul_one _

private theorem qinv_sq_mul_q (q : Rˣ) : (↑q⁻¹ : R) ^ 2 * (q : R) = (↑q⁻¹ : R) := by
  calc
    (↑q⁻¹ : R) ^ 2 * (q : R) = (↑q⁻¹ : R) * ((↑q⁻¹ : R) * (q : R)) := by ring
    _ = (↑q⁻¹ : R) * 1 := by rw [Units.inv_mul]
    _ = (↑q⁻¹ : R) := mul_one _

end UnitHelpers

/-- **Division-free `[CommRing R]` representation data of `U_q(sl₂)`** on `R^ι` (`q : Rˣ`):
four operators `(E, F, K, K⁻¹)` on `ι → R` satisfying `K K⁻¹ = K⁻¹ K = 1`, `K E K⁻¹ = q² E`,
`K F K⁻¹ = q⁻² F`, and the cleared commutator `(q - q⁻¹) • (E F - F E) = K - K⁻¹`. -/
structure CommRingRep (R : Type*) [CommRing R] (q : Rˣ) (ι : Type*) [Fintype ι] [DecidableEq ι] where
  E : Module.End R (ι → R)
  F : Module.End R (ι → R)
  Kp : Module.End R (ι → R)
  Km : Module.End R (ι → R)
  Kp_Km : Kp * Km = 1
  Km_Kp : Km * Kp = 1
  KE : Kp * E * Km = ((q : R) ^ 2) • E
  KF : Kp * F * Km = ((↑q⁻¹ : R) ^ 2) • F
  EF_cleared : ((q : R) - (↑q⁻¹ : R)) • (E * F - F * E) = Kp - Km

namespace CommRingRep

variable {R : Type*} [CommRing R] {q : Rˣ}
variable {ι κ ν : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  [Fintype ν] [DecidableEq ν]

/-- `E K⁻¹ = q² K⁻¹ E` over `[CommRing R]`. -/
theorem e_mul_km (ρ : CommRingRep R q ι) : ρ.E * ρ.Km = ((q : R) ^ 2) • (ρ.Km * ρ.E) := by
  have h : ρ.Km * (ρ.Kp * ρ.E * ρ.Km) = ρ.Km * (((q : R) ^ 2) • ρ.E) := by rw [ρ.KE]
  rw [mul_smul_comm] at h
  rw [← h, ← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul]

/-- `K F = q⁻² F K` over `[CommRing R]`. -/
theorem kp_mul_f (ρ : CommRingRep R q ι) : ρ.Kp * ρ.F = ((↑q⁻¹ : R) ^ 2) • (ρ.F * ρ.Kp) := by
  have h : (ρ.Kp * ρ.F * ρ.Km) * ρ.Kp = (((↑q⁻¹ : R) ^ 2) • ρ.F) * ρ.Kp := by rw [ρ.KF]
  rw [smul_mul_assoc] at h
  rw [← h, mul_assoc, ρ.Km_Kp, mul_one]

/-- The operator `M : (ι → R) →ₗ[R] (κ → R)` intertwines `ρ` with `σ` over `[CommRing R]`. -/
def Intertwines (ρ : CommRingRep R q ι) (σ : CommRingRep R q κ) (M : (ι → R) →ₗ[R] (κ → R)) :
    Prop :=
  M ∘ₗ ρ.E = σ.E ∘ₗ M ∧ M ∘ₗ ρ.F = σ.F ∘ₗ M ∧ M ∘ₗ ρ.Kp = σ.Kp ∘ₗ M ∧ M ∘ₗ ρ.Km = σ.Km ∘ₗ M

/-- Invertible `U_q(sl₂)`-intertwining isomorphism `ρ ≅ σ` over `[CommRing R]`. -/
structure RepIso (ρ : CommRingRep R q ι) (σ : CommRingRep R q κ) where
  hom : (ι → R) →ₗ[R] (κ → R)
  inv : (κ → R) →ₗ[R] (ι → R)
  hom_inv : hom ∘ₗ inv = 1
  inv_hom : inv ∘ₗ hom = 1
  intertwines_hom : Intertwines ρ σ hom

/-- Moving an intertwining relation across an inverse pair. -/
private theorem conj_inv {A : Module.End R (κ → R)} {B : Module.End R (ι → R)}
    {h : (ι → R) →ₗ[R] (κ → R)} {i : (κ → R) →ₗ[R] (ι → R)} (hi : h ∘ₗ i = 1)
    (ih : i ∘ₗ h = 1) (hA : h ∘ₗ B = A ∘ₗ h) : i ∘ₗ A = B ∘ₗ i := by
  calc
    i ∘ₗ A = (i ∘ₗ A) ∘ₗ (h ∘ₗ i) := by rw [hi]; rfl
    _ = i ∘ₗ (A ∘ₗ h) ∘ₗ i := by simp only [LinearMap.comp_assoc]
    _ = i ∘ₗ (h ∘ₗ B) ∘ₗ i := by rw [← hA]
    _ = (i ∘ₗ h) ∘ₗ B ∘ₗ i := by simp only [LinearMap.comp_assoc]
    _ = B ∘ₗ i := by rw [ih]; rfl

/-- The inverse of a `RepIso` automatically intertwines in the reverse direction. -/
theorem RepIso.intertwines_inv {ρ : CommRingRep R q ι} {σ : CommRingRep R q κ}
    (e : RepIso ρ σ) : Intertwines σ ρ e.inv := by
  obtain ⟨hE, hF, hP, hM⟩ := e.intertwines_hom
  exact ⟨conj_inv e.hom_inv e.inv_hom hE, conj_inv e.hom_inv e.inv_hom hF,
    conj_inv e.hom_inv e.inv_hom hP, conj_inv e.hom_inv e.inv_hom hM⟩

/-- Identity `RepIso`. -/
def RepIso.refl (ρ : CommRingRep R q ι) : RepIso ρ ρ where
  hom := 1
  inv := 1
  hom_inv := one_mul 1
  inv_hom := one_mul 1
  intertwines_hom := ⟨rfl, rfl, rfl, rfl⟩

/-- Symmetry of `RepIso`. -/
def RepIso.symm {ρ : CommRingRep R q ι} {σ : CommRingRep R q κ} (e : RepIso ρ σ) : RepIso σ ρ where
  hom := e.inv
  inv := e.hom
  hom_inv := e.inv_hom
  inv_hom := e.hom_inv
  intertwines_hom := e.intertwines_inv

/-- Transitivity of `RepIso`. -/
def RepIso.trans {ρ : CommRingRep R q ι} {σ : CommRingRep R q κ} {τ : CommRingRep R q ν}
    (e₁ : RepIso ρ σ) (e₂ : RepIso σ τ) : RepIso ρ τ where
  hom := e₂.hom ∘ₗ e₁.hom
  inv := e₁.inv ∘ₗ e₂.inv
  hom_inv := by
    calc
      (e₂.hom ∘ₗ e₁.hom) ∘ₗ (e₁.inv ∘ₗ e₂.inv) = e₂.hom ∘ₗ (e₁.hom ∘ₗ e₁.inv) ∘ₗ e₂.inv := by
        simp only [LinearMap.comp_assoc]
      _ = 1 := by rw [e₁.hom_inv]; exact e₂.hom_inv
  inv_hom := by
    calc
      (e₁.inv ∘ₗ e₂.inv) ∘ₗ (e₂.hom ∘ₗ e₁.hom) = e₁.inv ∘ₗ (e₂.inv ∘ₗ e₂.hom) ∘ₗ e₁.hom := by
        simp only [LinearMap.comp_assoc]
      _ = 1 := by rw [e₂.inv_hom]; exact e₁.inv_hom
  intertwines_hom := by
    obtain ⟨hE1, hF1, hP1, hM1⟩ := e₁.intertwines_hom
    obtain ⟨hE2, hF2, hP2, hM2⟩ := e₂.intertwines_hom
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [LinearMap.comp_assoc, hE1, ← LinearMap.comp_assoc, hE2, LinearMap.comp_assoc]
    · rw [LinearMap.comp_assoc, hF1, ← LinearMap.comp_assoc, hF2, LinearMap.comp_assoc]
    · rw [LinearMap.comp_assoc, hP1, ← LinearMap.comp_assoc, hP2, LinearMap.comp_assoc]
    · rw [LinearMap.comp_assoc, hM1, ← LinearMap.comp_assoc, hM2, LinearMap.comp_assoc]

/-- Every `RepIso ρ σ` induces an explicit `R`-linear equivalence `(ι → R) ≃ₗ[R] (κ → R)`. -/
def RepIso.toLinearEquiv {ρ : CommRingRep R q ι} {σ : CommRingRep R q κ} (e : RepIso ρ σ) :
    (ι → R) ≃ₗ[R] (κ → R) :=
  LinearEquiv.ofLinear e.hom e.inv e.hom_inv e.inv_hom

/-- **Coproduct `ρ ⊗ σ` over `[CommRing R]`** matching `QuantumSl2RepAlgebra`'s `RepIn.tensor`:
`Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`. -/
def tensor (ρ : CommRingRep R q ι) (σ : CommRingRep R q κ) : CommRingRep R q (ι × κ) where
  E := ρ.E ⊗ₑ σ.Kp + 1 ⊗ₑ σ.E
  F := ρ.F ⊗ₑ 1 + ρ.Km ⊗ₑ σ.F
  Kp := ρ.Kp ⊗ₑ σ.Kp
  Km := ρ.Km ⊗ₑ σ.Km
  Kp_Km := by rw [← mul_ktens_mul, ρ.Kp_Km, σ.Kp_Km, one_ktens_one]
  Km_Kp := by rw [← mul_ktens_mul, ρ.Km_Kp, σ.Km_Kp, one_ktens_one]
  KE := by
    simp only [mul_add, add_mul, ← mul_ktens_mul, mul_one]
    rw [ρ.KE, σ.KE, mul_assoc σ.Kp σ.Kp σ.Km, σ.Kp_Km, mul_one, ρ.Kp_Km,
      smul_ktens, ktens_smul, smul_add]
  KF := by
    simp only [mul_add, add_mul, ← mul_ktens_mul, mul_one]
    rw [ρ.KF, σ.KF, σ.Kp_Km, mul_assoc ρ.Kp ρ.Km ρ.Km, ← mul_assoc ρ.Kp ρ.Km,
      ρ.Kp_Km, one_mul, smul_ktens, ktens_smul, smul_add]
  EF_cleared := by
    have hc : (ρ.E * ρ.Km) ⊗ₑ (σ.Kp * σ.F) = (ρ.Km * ρ.E) ⊗ₑ (σ.F * σ.Kp) := by
      rw [ρ.e_mul_km, σ.kp_mul_f, smul_ktens, ktens_smul, smul_smul, q_sq_mul_qinv_sq,
        one_smul]
    have hexpand :
        (ρ.E ⊗ₑ σ.Kp + 1 ⊗ₑ σ.E) * (ρ.F ⊗ₑ 1 + ρ.Km ⊗ₑ σ.F) -
          (ρ.F ⊗ₑ 1 + ρ.Km ⊗ₑ σ.F) * (ρ.E ⊗ₑ σ.Kp + 1 ⊗ₑ σ.E) =
          (ρ.E * ρ.F - ρ.F * ρ.E) ⊗ₑ σ.Kp + ρ.Km ⊗ₑ (σ.E * σ.F - σ.F * σ.E) := by
      simp only [mul_add, add_mul, ← mul_ktens_mul, mul_one, one_mul]
      rw [hc, sub_ktens, ktens_sub]
      abel
    rw [hexpand, smul_add, ← smul_ktens, ρ.EF_cleared, ← ktens_smul, σ.EF_cleared,
      sub_ktens, ktens_sub]
    abel

/-- Tensor product of `RepIso`s is a `RepIso`. -/
def RepIso.tensorIso {ι₁ ι₂ κ₁ κ₂ : Type*} [Fintype ι₁] [DecidableEq ι₁]
    [Fintype ι₂] [DecidableEq ι₂] [Fintype κ₁] [DecidableEq κ₁] [Fintype κ₂] [DecidableEq κ₂]
    {ρ₁ : CommRingRep R q ι₁} {ρ₂ : CommRingRep R q ι₂}
    {σ₁ : CommRingRep R q κ₁} {σ₂ : CommRingRep R q κ₂}
    (e₁ : RepIso ρ₁ ρ₂) (e₂ : RepIso σ₁ σ₂) :
    RepIso (ρ₁.tensor σ₁) (ρ₂.tensor σ₂) where
  hom := e₁.hom ⊗ₑ e₂.hom
  inv := e₁.inv ⊗ₑ e₂.inv
  hom_inv := by rw [← comp_ktens_comp, e₁.hom_inv, e₂.hom_inv, one_ktens_one]
  inv_hom := by rw [← comp_ktens_comp, e₁.inv_hom, e₂.inv_hom, one_ktens_one]
  intertwines_hom := by
    obtain ⟨hE1, hF1, hP1, hM1⟩ := e₁.intertwines_hom
    obtain ⟨hE2, hF2, hP2, hM2⟩ := e₂.intertwines_hom
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [tensor, LinearMap.comp_add, LinearMap.add_comp, Module.End.mul_eq_comp,
        ← comp_ktens_comp, hE1, hP2, hE2, LinearMap.comp_id, LinearMap.id_comp,
        ← Module.End.one_eq_id]
      rw [show e₁.hom ∘ₗ (1 : Module.End R (ι₁ → R)) = 1 ∘ₗ e₁.hom from rfl]
    · simp only [tensor, LinearMap.comp_add, LinearMap.add_comp, Module.End.mul_eq_comp,
        ← comp_ktens_comp, hF1, hM1, hF2, LinearMap.comp_id, LinearMap.id_comp,
        ← Module.End.one_eq_id]
      rw [show e₂.hom ∘ₗ (1 : Module.End R (κ₁ → R)) = 1 ∘ₗ e₂.hom from rfl]
    · simp only [tensor, ← comp_ktens_comp, hP1, hP2]
    · simp only [tensor, ← comp_ktens_comp, hM1, hM2]

/-- Direct sum `ρ ⊕ σ` of two `CommRingRep`s via block-diagonal operators. -/
def directSum (ρ : CommRingRep R q ι) (σ : CommRingRep R q κ) : CommRingRep R q (ι ⊕ κ) where
  E := kds ρ.E σ.E
  F := kds ρ.F σ.F
  Kp := kds ρ.Kp σ.Kp
  Km := kds ρ.Km σ.Km
  Kp_Km := by rw [kds_mul, ρ.Kp_Km, σ.Kp_Km, kds_one]
  Km_Kp := by rw [kds_mul, ρ.Km_Kp, σ.Km_Kp, kds_one]
  KE := by rw [kds_mul, kds_mul, ρ.KE, σ.KE, kds_smul]
  KF := by rw [kds_mul, kds_mul, ρ.KF, σ.KF, kds_smul]
  EF_cleared := by
    rw [kds_mul, kds_mul, ← kds_sub, ← kds_smul, ρ.EF_cleared, σ.EF_cleared, kds_sub]

/-- **Hopf-antipode dual module `ρ.dual` (`V*`) over `[CommRing R]`:**
For `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`,
the Hopf antipode is `S(E) = -E K⁻¹`, `S(F) = -K F`, `S(K^{±1}) = K^{∓1}` ([kassel1995] VII.1),
and `X ↦ (S(X))ᵀ` defines a valid `U_q(sl₂)` module structure on `(ι → R)* ≅ (ι → R)`. -/
def dual (ρ : CommRingRep R q ι) : CommRingRep R q ι where
  E := ktr (-ρ.E * ρ.Km)
  F := ktr (-ρ.Kp * ρ.F)
  Kp := ktr ρ.Km
  Km := ktr ρ.Kp
  Kp_Km := by rw [← ktr_mul, ρ.Kp_Km, ktr_one]
  Km_Kp := by rw [← ktr_mul, ρ.Km_Kp, ktr_one]
  KE := by
    have h : ρ.Kp * (-ρ.E * ρ.Km) * ρ.Km = ((q : R) ^ 2) • (-ρ.E * ρ.Km) := by
      calc
        ρ.Kp * (-ρ.E * ρ.Km) * ρ.Km = -((ρ.Kp * ρ.E * ρ.Km) * ρ.Km) := by
          ext v; simp
        _ = -((((q : R) ^ 2) • ρ.E) * ρ.Km) := by rw [ρ.KE]
        _ = ((q : R) ^ 2) • (-ρ.E * ρ.Km) := by ext v; simp
    have ht := congrArg ktr h
    simpa [ktr_mul, ktr_smul, mul_assoc] using ht
  KF := by
    have h : ρ.Kp * (-ρ.Kp * ρ.F) * ρ.Km = ((↑q⁻¹ : R) ^ 2) • (-ρ.Kp * ρ.F) := by
      calc
        ρ.Kp * (-ρ.Kp * ρ.F) * ρ.Km = -(ρ.Kp * (ρ.Kp * ρ.F * ρ.Km)) := by
          ext v; simp
        _ = -(ρ.Kp * (((↑q⁻¹ : R) ^ 2) • ρ.F)) := by rw [ρ.KF]
        _ = ((↑q⁻¹ : R) ^ 2) • (-ρ.Kp * ρ.F) := by ext v; simp
    have ht := congrArg ktr h
    simpa [ktr_mul, ktr_smul, mul_assoc] using ht
  EF_cleared := by
    have hFE : ρ.Kp * ρ.F * ρ.E * ρ.Km = ρ.F * ρ.E := by
      calc
        ρ.Kp * ρ.F * ρ.E * ρ.Km = (ρ.Kp * ρ.F * ρ.Km) * (ρ.Kp * ρ.E * ρ.Km) := by
          simp only [mul_assoc]
          rw [← mul_assoc ρ.Km ρ.Kp, ρ.Km_Kp, one_mul]
        _ = (((↑q⁻¹ : R) ^ 2) • ρ.F) * (((q : R) ^ 2) • ρ.E) := by rw [ρ.KF, ρ.KE]
        _ = (((↑q⁻¹ : R) ^ 2 * (q : R) ^ 2)) • (ρ.F * ρ.E) := by
          rw [smul_mul_assoc, mul_smul_comm, smul_smul]
        _ = ρ.F * ρ.E := by rw [qinv_sq_mul_q_sq, one_smul]
    have hcomm :
        ktr (-ρ.E * ρ.Km) * ktr (-ρ.Kp * ρ.F) - ktr (-ρ.Kp * ρ.F) * ktr (-ρ.E * ρ.Km) =
          ktr (-(ρ.E * ρ.F - ρ.F * ρ.E)) := by
      rw [← ktr_mul, ← ktr_mul]
      have h1 : (-ρ.Kp * ρ.F) * (-ρ.E * ρ.Km) = ρ.F * ρ.E := by
        calc
          (-ρ.Kp * ρ.F) * (-ρ.E * ρ.Km) = ρ.Kp * ρ.F * ρ.E * ρ.Km := by ext v; simp
          _ = ρ.F * ρ.E := hFE
      have h2 : (-ρ.E * ρ.Km) * (-ρ.Kp * ρ.F) = ρ.E * ρ.F := by
        calc
          (-ρ.E * ρ.Km) * (-ρ.Kp * ρ.F) = ρ.E * (ρ.Km * ρ.Kp) * ρ.F := by ext v; simp
          _ = ρ.E * ρ.F := by rw [ρ.Km_Kp, mul_one]
      rw [h1, h2, ← ktr_sub]
      congr 1
      abel
    rw [hcomm, ← ktr_smul, smul_neg, ρ.EF_cleared, neg_sub, ktr_sub]

/-- Trivial 1-dimensional representation `R = (Unit → R)` (`counit` ε) over `[CommRing R]`. -/
def trivialRep (R : Type*) [CommRing R] (q : Rˣ) : CommRingRep R q Unit where
  E := 0
  F := 0
  Kp := 1
  Km := 1
  Kp_Km := one_mul 1
  Km_Kp := one_mul 1
  KE := by simp
  KF := by simp
  EF_cleared := by simp

/-- Canonical evaluation `ev : ρ.dual ⊗ ρ → trivialRep` (`ev (f ⊗ v) = f(v)`). -/
def evalRow (R : Type*) [CommRing R] (ι : Type*) [Fintype ι] [DecidableEq ι] :
    (ι × ι → R) →ₗ[R] (Unit → R) :=
  kop fun _ ij => if ij.1 = ij.2 then 1 else 0

theorem ent_evalRow_comp {μ : Type*} [Fintype μ] [DecidableEq μ]
    (X : (μ → R) →ₗ[R] (ι × ι → R)) (u : Unit) (b : μ) :
    ent (evalRow R ι ∘ₗ X) u b = ∑ x : ι, ent X (x, x) b := by
  rw [ent_comp, Fintype.sum_prod_type]
  simp [evalRow, ent_kop]

/-- **Hopf evaluation invariance (`V* ⊗ V → R`):** for every `ρ : CommRingRep R q ι`,
`evalRow` intertwines `ρ.dual.tensor ρ` with `trivialRep R q`. -/
theorem evalRow_intertwines (ρ : CommRingRep R q ι) :
    Intertwines (ρ.dual.tensor ρ) (trivialRep R q) (evalRow R ι) := by
  have hev : ∀ (u : Unit) (a : ι), ent (evalRow R ι) u (a, a) = 1 := by
    intro u a; simp [evalRow, ent_kop]
  have hev' : ∀ (u : Unit) (a b : ι), a ≠ b → ent (evalRow R ι) u (a, b) = 0 := by
    intro u a b h; simp [evalRow, ent_kop, h]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> refine ext_ent fun u ⟨a, b⟩ => ?_ <;>
    rw [ent_evalRow_comp] <;>
    simp only [tensor, dual, trivialRep, ent_add, ent_ktens, ent_ktr, ent_one, ent_comp,
      ent_zero, LinearMap.zero_comp, Finset.sum_add_distrib,
      ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
  · have hmul : ∑ x : ι, ent (-ρ.E * ρ.Km) a x * ent ρ.Kp x b = ent ((-ρ.E * ρ.Km) * ρ.Kp) a b :=
      (ent_mul _ _ a b).symm
    rw [hmul, mul_assoc, ρ.Km_Kp, mul_one, ent_neg]
    abel
  · simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [← ent_mul, ← ent_add, show -ρ.Kp * ρ.F + ρ.Kp * ρ.F = 0 by ext v; simp, ent_zero]
  · have hmul : ∑ x : ι, ent ρ.Km a x * ent ρ.Kp x b = ent (ρ.Km * ρ.Kp) a b :=
      (ent_mul _ _ a b).symm
    rw [hmul, ρ.Km_Kp]
    simp [ent_one, evalRow, ent_kop]
  · have hmul : ∑ x : ι, ent ρ.Kp a x * ent ρ.Km x b = ent (ρ.Kp * ρ.Km) a b :=
      (ent_mul _ _ a b).symm
    rw [hmul, ρ.Kp_Km]
    simp [ent_one, evalRow, ent_kop]

end CommRingRep

/-! ### Fundamental `V`, Textbook `V'`, and `q`-Symplectic Self-Duality `V* ≅ V` -/

section FundamentalSelfDuality

variable {R : Type*} [CommRing R]

/-- **Fundamental `U_q(sl₂)` module `V` over `[CommRing R]`**:
`K = diag(q⁻¹, q)`, `E e₀ = e₁`, `F e₁ = e₀` (highest weight on `e₁`). -/
def fundRep (R : Type*) [CommRing R] (q : Rˣ) : CommRingRep R q (Fin 2) where
  E := kop ![![0, 0], ![1, 0]]
  F := kop ![![0, 1], ![0, 0]]
  Kp := kop ![![(↑q⁻¹ : R), 0], ![0, (q : R)]]
  Km := kop ![![(q : R), 0], ![0, (↑q⁻¹ : R)]]
  Kp_Km := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  Km_Kp := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  KE := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  KF := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  EF_cleared := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]

/-- **Textbook fundamental `U_q(sl₂)` module `V'` over `[CommRing R]`**: `K = diag(q, q⁻¹)`, `E e₁ = e₀`, `F e₀ = e₁`
(highest weight on `e₀`). -/
def fundRep' (R : Type*) [CommRing R] (q : Rˣ) : CommRingRep R q (Fin 2) where
  E := kop ![![0, 1], ![0, 0]]
  F := kop ![![0, 0], ![1, 0]]
  Kp := kop ![![(q : R), 0], ![0, (↑q⁻¹ : R)]]
  Km := kop ![![(↑q⁻¹ : R), 0], ![0, (q : R)]]
  Kp_Km := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  Km_Kp := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  KE := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  KF := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]
  EF_cleared := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, ent_smul, ent_sub, Fin.sum_univ_two, Units.mul_inv,
        Units.inv_mul, pow_two]

/-- **`q`-Symplectic matrix `ω_q = kop ![![0, 1], ![-q⁻¹, 0]]`:**
`ω_q(e₀, e₁) = 1`, `ω_q(e₁, e₀) = -q⁻¹`, `ω_q(e_i, e_i) = 0`. -/
def qSymplecticMat (q : Rˣ) : Module.End R (Fin 2 → R) :=
  kop ![![0, 1], ![-(↑q⁻¹ : R), 0]]

/-- Explicit two-sided inverse `kop ![![0, -q], ![1, 0]]` of `qSymplecticMat q`. -/
def qSymplecticInv (q : Rˣ) : Module.End R (Fin 2 → R) :=
  kop ![![0, -(q : R)], ![1, 0]]

/-- Explicit `q`-skew-symmetric bilinear pairing `ω_q : (Fin 2 → R) × (Fin 2 → R) → R`. -/
def qSymplecticPairing (q : Rˣ) (u v : Fin 2 → R) : R :=
  dotProduct u (qSymplecticMat q v)

/-- Unimodular determinant `det(ω_q) = q⁻¹ ∈ Rˣ` over `[CommRing R]`. -/
theorem qSymplecticMat_det (q : Rˣ) : LinearMap.det (qSymplecticMat q) = (↑q⁻¹ : R) := by
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' (qSymplecticMat q)).det_fin_two]
  simp [LinearMap.toMatrix'_apply, qSymplecticMat, kop_apply, Fin.sum_univ_two, Pi.single_apply]

theorem qSymplecticMat_det_isUnit (q : Rˣ) : IsUnit (LinearMap.det (qSymplecticMat q)) := by
  rw [qSymplecticMat_det]
  exact Units.isUnit q⁻¹

/-- Basis values `ω_q(e₀, e₁) = 1`, `ω_q(e₁, e₀) = -q⁻¹`, `ω_q(e₀, e₀) = ω_q(e₁, e₁) = 0`. -/
theorem qSymplecticPairing_basis (q : Rˣ) :
    qSymplecticPairing q ![1, 0] ![0, 1] = 1 ∧
      qSymplecticPairing q ![0, 1] ![1, 0] = -(↑q⁻¹ : R) ∧
      qSymplecticPairing q ![1, 0] ![1, 0] = 0 ∧
      qSymplecticPairing q ![0, 1] ![0, 1] = 0 := by
  simp [qSymplecticPairing, qSymplecticMat, kop_apply, dotProduct, Fin.sum_univ_two]

theorem qSymplecticMat_mul_inv (q : Rˣ) : qSymplecticMat q * qSymplecticInv q = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [qSymplecticMat, qSymplecticInv, ent_mul, ent_kop, ent_one, Fin.sum_univ_two, Units.inv_mul]

theorem qSymplecticInv_mul_mat (q : Rˣ) : qSymplecticInv q * qSymplecticMat q = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [qSymplecticMat, qSymplecticInv, ent_mul, ent_kop, ent_one, Fin.sum_univ_two, Units.mul_inv]

/-- **Fundamental Self-Duality Theorem (`V ≅ V*` over `[CommRing R]`):**
`qSymplecticMat q` intertwines `fundRep R q` with its Hopf-antipode dual `(fundRep R q).dual`,
exhibiting an invertible `U_q(sl₂)`-module isomorphism `V ≅ V*` over **every** `[CommRing R]`. -/
def fund_selfDual_iso (q : Rˣ) :
    CommRingRep.RepIso (fundRep R q) (fundRep R q).dual where
  hom := qSymplecticMat q
  inv := qSymplecticInv q
  hom_inv := qSymplecticMat_mul_inv q
  inv_hom := qSymplecticInv_mul_mat q
  intertwines_hom := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
        simp [qSymplecticMat, fundRep, CommRingRep.dual, ent_comp, ent_mul, ent_ktr, ent_neg,
          ent_kop, Fin.sum_univ_two,
          Units.mul_inv]
    · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
        simp [qSymplecticMat, fundRep, CommRingRep.dual, ent_comp, ent_mul, ent_ktr, ent_neg,
          ent_kop, Fin.sum_univ_two]
    · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
        simp [qSymplecticMat, fundRep, CommRingRep.dual, ent_comp, ent_mul, ent_ktr, ent_neg,
          ent_kop, Fin.sum_univ_two]
    · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
        simp [qSymplecticMat, fundRep, CommRingRep.dual, ent_comp, ent_mul, ent_ktr, ent_neg,
          ent_kop, Fin.sum_univ_two,
          Units.inv_mul]

/-- Explicit `R`-linear equivalence `qSymplecticDualEquiv : V ≃ₗ[R] Module.Dual R V`
(`(Fin 2 → R) ≃ₗ[R] ((Fin 2 → R) →ₗ[R] R)`) induced by `qSymplecticMat q` over `[CommRing R]`. -/
def qSymplecticDualEquiv (q : Rˣ) :
    (Fin 2 → R) ≃ₗ[R] ((Fin 2 → R) →ₗ[R] R) :=
  (fund_selfDual_iso q).toLinearEquiv.trans
    { toFun := fun f =>
        { toFun := fun w => dotProduct f w
          map_add' := fun x y => dotProduct_add f x y
          map_smul' := fun c x => by simp [dotProduct_smul] }
      map_add' := fun f g => by ext w; simp [add_dotProduct]
      map_smul' := fun c f => by ext w; simp [smul_dotProduct]
      invFun := fun φ i => φ (Pi.single i 1)
      left_inv := fun f => by
        ext i
        fin_cases i <;> simp [dotProduct, Fin.sum_univ_two]
      right_inv := fun φ => by
        ext i
        fin_cases i <;> simp [dotProduct, Fin.sum_univ_two] }

/-- On textbook `fundRep'`, the `q`-symplectic row `ω_q(e₀, e₁) = 1, ω_q(e₁, e₀) = -q⁻¹`
is a `U_q(sl₂)`-invariant morphism `V' ⊗ V' → R` (`Intertwines (fundRep'.tensor fundRep') trivialRep`). -/
def qSymplecticRow' (q : Rˣ) : (Fin 2 × Fin 2 → R) →ₗ[R] (Unit → R) :=
  kop fun _ ij => ent (qSymplecticMat q) ij.1 ij.2

theorem qSymplecticRow'_intertwines (q : Rˣ) :
    CommRingRep.Intertwines ((fundRep' R q).tensor (fundRep' R q))
      (CommRingRep.trivialRep R q) (qSymplecticRow' q) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ext_ent fun u ⟨a, b⟩ => ?_
    fin_cases a <;> fin_cases b <;>
      simp [qSymplecticRow', qSymplecticMat, fundRep', CommRingRep.tensor, CommRingRep.trivialRep,
        ent_comp, ent_kop, ent_ktens, ent_add, ent_one, ent_zero, Fintype.sum_prod_type, Fin.sum_univ_two]
  · refine ext_ent fun u ⟨a, b⟩ => ?_
    fin_cases a <;> fin_cases b <;>
      simp [qSymplecticRow', qSymplecticMat, fundRep', CommRingRep.tensor, CommRingRep.trivialRep,
        ent_comp, ent_kop, ent_ktens, ent_add, ent_one, ent_zero, Fintype.sum_prod_type, Fin.sum_univ_two]
  · refine ext_ent fun u ⟨a, b⟩ => ?_
    fin_cases a <;> fin_cases b <;>
      simp [qSymplecticRow', qSymplecticMat, fundRep', CommRingRep.tensor, CommRingRep.trivialRep,
        ent_comp, ent_kop, ent_ktens, ent_add, ent_one, ent_zero, Fintype.sum_prod_type, Fin.sum_univ_two, Units.mul_inv, Units.inv_mul]
  · refine ext_ent fun u ⟨a, b⟩ => ?_
    fin_cases a <;> fin_cases b <;>
      simp [qSymplecticRow', qSymplecticMat, fundRep', CommRingRep.tensor, CommRingRep.trivialRep,
        ent_comp, ent_kop, ent_ktens, ent_add, ent_one, ent_zero, Fintype.sum_prod_type, Fin.sum_univ_two, Units.mul_inv, Units.inv_mul]

/-- **1-Body Operator Algebra Self-Duality (`End(V) ≅ V ⊗ V* ≅ V ⊗ V` over `[CommRing R]`):**
Discharges the `b = 1` (`flavour` channel) self-duality input of `TermCompleteness.lean`. -/
def endFund_iso_fundTensorFund (q : Rˣ) :
    CommRingRep.RepIso ((fundRep R q).tensor (fundRep R q).dual)
      ((fundRep R q).tensor (fundRep R q)) :=
  (CommRingRep.RepIso.refl (fundRep R q)).tensorIso (fund_selfDual_iso q).symm

/-- **2-Body Operator Algebra Self-Duality (`(V ⊗ V*)^{⊗ 2} ≅ (V ⊗ V)^{⊗ 2}` over `[CommRing R]`):**
Discharges the `b = 2` (`em` channel) self-duality input of `TermCompleteness.lean`. -/
def twoBodyEnd_iso_powFour (q : Rˣ) :
    CommRingRep.RepIso
      (((fundRep R q).tensor (fundRep R q).dual).tensor
        ((fundRep R q).tensor (fundRep R q).dual))
      (((fundRep R q).tensor (fundRep R q)).tensor
        ((fundRep R q).tensor (fundRep R q))) :=
  (endFund_iso_fundTensorFund q).tensorIso (endFund_iso_fundTensorFund q)

end FundamentalSelfDuality

end CommRingQuantumSl2

/-! ## §2 Explicit Module-Level 1-Body Clebsch–Gordan Decomposition `End_R(R²) ≅ V_2(R) ⊕ V_0(R)` -/

section OneBodyModuleClebschGordan

variable {R : Type*} [CommRing R]

/-- **3-dimensional spin-1 (`r = 1`, doubled-spin `2`) `U_q(sl₂)` module `V_2(R)` over `[CommRing R]`**
in basis `(b₀, b₁, b₂) = (e₀ ⊗ e₀, e₀ ⊗ e₁ + q⁻¹ e₁ ⊗ e₀, e₁ ⊗ e₁)`. -/
def spinOneRep (R : Type*) [CommRing R] (q : Rˣ) : CommRingRep R q (Fin 3) where
  E := kop fun i j =>
    match i.val, j.val with
    | 1, 0 => 1
    | 2, 1 => (q : R) + (↑q⁻¹ : R)
    | _, _ => 0
  F := kop fun i j =>
    match i.val, j.val with
    | 0, 1 => (q : R) + (↑q⁻¹ : R)
    | 1, 2 => 1
    | _, _ => 0
  Kp := kop fun i j =>
    match i.val, j.val with
    | 0, 0 => (↑q⁻¹ : R) ^ 2
    | 1, 1 => 1
    | 2, 2 => (q : R) ^ 2
    | _, _ => 0
  Km := kop fun i j =>
    match i.val, j.val with
    | 0, 0 => (q : R) ^ 2
    | 1, 1 => 1
    | 2, 2 => (↑q⁻¹ : R) ^ 2
    | _, _ => 0
  Kp_Km := by
    have h1 := q_sq_mul_qinv_sq q
    have h2 := qinv_sq_mul_q_sq q
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, Fin.sum_univ_three, h1, h2]
  Km_Kp := by
    have h1 := q_sq_mul_qinv_sq q
    have h2 := qinv_sq_mul_q_sq q
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_one, Fin.sum_univ_three, h1, h2]
  KE := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_three] <;> ring
  KF := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_three] <;> ring
  EF_cleared := by
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [ent_mul, ent_kop, ent_smul, ent_sub, Fin.sum_univ_three] <;> ring

/-- Direct sum `V_2(R) ⊕ V_0(R)` (`r = 1` triplet plus `r = 0` singlet) over `[CommRing R]`. -/
def spinOnePlusZeroRep (R : Type*) [CommRing R] (q : Rˣ) : CommRingRep R q (Fin 3 ⊕ Unit) :=
  (spinOneRep R q).directSum (CommRingRep.trivialRep R q)

/-- Explicit Clebsch–Gordan basis embedding `V_2(R) ⊕ V_0(R) → V ⊗ V` over **any** `[CommRing R]`:
- `inl 0 ↦ e₀ ⊗ e₀` (`K`-weight `q⁻²`),
- `inl 1 ↦ e₀ ⊗ e₁ + q⁻¹ e₁ ⊗ e₀` (`K`-weight `1`),
- `inl 2 ↦ e₁ ⊗ e₁` (`K`-weight `q²`),
- `inr () ↦ e₀ ⊗ e₁ - q e₁ ⊗ e₀` (quantum singlet, `E = F = 0`, `K = 1`). -/
def cgEmbedMat (q : Rˣ) : (Fin 3 ⊕ Unit → R) →ₗ[R] (Fin 2 × Fin 2 → R) :=
  kop fun ij s =>
    match ij.1.val, ij.2.val, s with
    | 0, 0, Sum.inl i => if i.val = 0 then 1 else 0
    | 0, 1, Sum.inl i => if i.val = 1 then 1 else 0
    | 1, 0, Sum.inl i => if i.val = 1 then (↑q⁻¹ : R) else 0
    | 1, 1, Sum.inl i => if i.val = 2 then 1 else 0
    | 0, 1, Sum.inr () => 1
    | 1, 0, Sum.inr () => -(q : R)
    | _, _, _ => 0

/-- Cleared-denominator Clebsch–Gordan projection `[2]_q · cgEmbedMat⁻¹` over **any** `[CommRing R]`. -/
def cgClearedProjMat (q : Rˣ) : (Fin 2 × Fin 2 → R) →ₗ[R] (Fin 3 ⊕ Unit → R) :=
  kop fun s ij =>
    match s, ij.1.val, ij.2.val with
    | Sum.inl i, 0, 0 => if i.val = 0 then (q : R) + (↑q⁻¹ : R) else 0
    | Sum.inl i, 0, 1 => if i.val = 1 then (q : R) else 0
    | Sum.inl i, 1, 0 => if i.val = 1 then 1 else 0
    | Sum.inl i, 1, 1 => if i.val = 2 then (q : R) + (↑q⁻¹ : R) else 0
    | Sum.inr (), 0, 1 => (↑q⁻¹ : R)
    | Sum.inr (), 1, 0 => -1
    | _, _, _ => 0

set_option maxHeartbeats 6400000 in
set_option linter.unusedSimpArgs false in
/-- **Denominator-Free Clebsch–Gordan Intertwining Theorem (`[CommRing R]`):**
Over **every** commutative ring `R`, `cgEmbedMat q` is a `U_q(sl₂)`-module homomorphism
`V_2(R) ⊕ V_0(R) → V ⊗ V`. -/
theorem cgEmbedMat_intertwines (q : Rˣ) :
    CommRingRep.Intertwines (spinOnePlusZeroRep R q)
      ((fundRep R q).tensor (fundRep R q)) (cgEmbedMat q) := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hiq : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  have hi2q : (↑q⁻¹ : R) ^ 2 * (q : R) = (↑q⁻¹ : R) := qinv_sq_mul_q q
  have hq2i : (q : R) ^ 2 * (↑q⁻¹ : R) = (q : R) := q_sq_mul_qinv q
  have hqi2 : (q : R) * (↑q⁻¹ : R) ^ 2 = (↑q⁻¹ : R) := by rw [mul_comm]; exact hi2q
  have hiq2 : (↑q⁻¹ : R) * (q : R) ^ 2 = (q : R) := by rw [mul_comm]; exact hq2i
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · refine ext_ent fun ⟨a, b⟩ s => ?_
    fin_cases a <;> fin_cases b <;>
    · cases s with
      | inl i =>
        fin_cases i <;>
        · simp [cgEmbedMat, spinOnePlusZeroRep, spinOneRep, CommRingRep.directSum,
            CommRingRep.trivialRep, fundRep, CommRingRep.tensor, kds, ent_comp, ent_kop, ent_add,
            ent_ktens, ent_one, ent_zero, Fintype.sum_sum_type, Fintype.sum_prod_type,
            Fin.sum_univ_three, Fin.sum_univ_two, Fintype.sum_unique, hqi, hiq, hq2i, hi2q, hqi2, hiq2] <;> ring
      | inr u =>
        cases u
        simp [cgEmbedMat, spinOnePlusZeroRep, spinOneRep, CommRingRep.directSum,
            CommRingRep.trivialRep, fundRep, CommRingRep.tensor, kds, ent_comp, ent_kop, ent_add,
            ent_ktens, ent_one, ent_zero, Fintype.sum_sum_type, Fintype.sum_prod_type,
            Fin.sum_univ_three, Fin.sum_univ_two, Fintype.sum_unique, hqi, hiq, hq2i, hi2q, hqi2, hiq2] <;> ring

set_option linter.unusedSimpArgs false in
/-- **Cleared-Denominator Clebsch–Gordan Splitting Identities (`[CommRing R]`):**
Over **every** `[CommRing R]`, `cgClearedProjMat * cgEmbedMat = (q + q⁻¹) • 1` and
`cgEmbedMat * cgClearedProjMat = (q + q⁻¹) • 1`. -/
theorem cgClearedProj_mul_embed (q : Rˣ) :
    cgClearedProjMat q ∘ₗ cgEmbedMat q = ((q : R) + (↑q⁻¹ : R)) • 1 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hiq : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  refine ext_ent fun s t => ?_
  rcases s with i | u <;> rcases t with j | v
  · fin_cases i <;> fin_cases j <;> simp [cgClearedProjMat, cgEmbedMat, ent_comp, ent_kop, ent_smul, ent_one,
      Fintype.sum_prod_type, Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three,
      Fintype.sum_unique, hqi, hiq] <;> ring
  · fin_cases i <;> simp [cgClearedProjMat, cgEmbedMat, ent_comp, ent_kop, ent_smul, ent_one,
      Fintype.sum_prod_type, Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three,
      Fintype.sum_unique, hqi, hiq] <;> ring
  · fin_cases j <;> simp [cgClearedProjMat, cgEmbedMat, ent_comp, ent_kop, ent_smul, ent_one,
      Fintype.sum_prod_type, Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three,
      Fintype.sum_unique, hqi, hiq] <;> ring
  · simp [cgClearedProjMat, cgEmbedMat, ent_comp, ent_kop, ent_smul, ent_one,
      Fintype.sum_prod_type, Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three,
      Fintype.sum_unique, hqi, hiq] <;> ring

set_option linter.unusedSimpArgs false in
theorem cgEmbed_mul_clearedProj (q : Rˣ) :
    cgEmbedMat q ∘ₗ cgClearedProjMat q = ((q : R) + (↑q⁻¹ : R)) • 1 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hiq : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  refine ext_ent fun ⟨a, b⟩ ⟨c, d⟩ => ?_
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [cgClearedProjMat, cgEmbedMat, ent_comp, ent_kop, ent_smul, ent_one,
      Fintype.sum_prod_type, Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three,
      Fintype.sum_unique, hqi, hiq] <;> ring

/-- **Explicit `[CommRing R]` Module-Level 1-Body Clebsch–Gordan Isomorphism (`V ⊗ V ≅ V_2 ⊕ V_0`):**
Whenever `[2]_q = q + q⁻¹` is a unit in `R`, `cgEmbedMat q` is an isomorphism of `U_q(sl₂)` modules. -/
noncomputable def fundTensorFund_iso_spinOnePlusZero (q : Rˣ)
    (h2 : IsUnit ((q : R) + (↑q⁻¹ : R))) :
    CommRingRep.RepIso ((fundRep R q).tensor (fundRep R q)) (spinOnePlusZeroRep R q) :=
  (CommRingRep.RepIso.symm
    { hom := cgEmbedMat q
      inv := ((↑h2.unit⁻¹ : R)) • cgClearedProjMat q
      hom_inv := by
        rw [LinearMap.comp_smul, cgEmbed_mul_clearedProj, smul_smul]
        have hu : ((↑h2.unit⁻¹ : R)) * ((q : R) + (↑q⁻¹ : R)) = 1 := h2.val_inv_mul
        rw [hu, one_smul]
      inv_hom := by
        rw [LinearMap.smul_comp, cgClearedProj_mul_embed, smul_smul]
        have hu : ((↑h2.unit⁻¹ : R)) * ((q : R) + (↑q⁻¹ : R)) = 1 := h2.val_inv_mul
        rw [hu, one_smul]
      intertwines_hom := cgEmbedMat_intertwines q })

/-- **Complete Module-Level 1-Body Operator Algebra Decomposition (`End_R(V) ≅ V ⊗ V* ≅ V_2 ⊕ V_0`):**
Over any `[CommRing R]` with `q : Rˣ` and `IsUnit (q + q⁻¹)`, the 1-body operator module `V ⊗ V*`
is isomorphic as a `U_q(sl₂)` module to `V_2(R) ⊕ V_0(R)` (ranks `r = 1` and `r = 0` only). -/
noncomputable def endFund_iso_spinOnePlusZero (q : Rˣ)
    (h2 : IsUnit ((q : R) + (↑q⁻¹ : R))) :
    CommRingRep.RepIso ((fundRep R q).tensor (fundRep R q).dual) (spinOnePlusZeroRep R q) :=
  (endFund_iso_fundTensorFund q).trans (fundTensorFund_iso_spinOnePlusZero q h2)

end OneBodyModuleClebschGordan

/-! ## §3 Universal `[CommRing R]` Clebsch–Gordan Character Calculus & Grothendieck Uniqueness -/

section ClebschGordanCharacterCalculus

/-- **Universal `[CommRing R]` character `ch_V m q = [m + 1]_q = ∑_{j=0}^m q^{m - 2j}`**
of the `(m + 1)`-dimensional `U_q(sl₂)` irrep `V_m` (doubled spin `m = 2T`), requiring **zero**
division (`q : Rˣ` only). -/
def ch_V (m : ℕ) {R : Type*} [CommRing R] (q : Rˣ) : R :=
  ∑ j ∈ range (m + 1), ((q ^ ((m : ℤ) - 2 * (j : ℤ)) : Rˣ) : R)

@[simp]
theorem ch_V_zero {R : Type*} [CommRing R] (q : Rˣ) : ch_V 0 q = 1 := by
  simp [ch_V]

theorem ch_V_one_spin {R : Type*} [CommRing R] (q : Rˣ) :
    ch_V 1 q = (q : R) + (↑q⁻¹ : R) := by
  simp [ch_V, sum_range_succ]

theorem ch_V_two {R : Type*} [CommRing R] (q : Rˣ) :
    ch_V 2 q = (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2 := by
  simp [ch_V, sum_range_succ, zpow_two, pow_two]

/-- Classical dimension specialisation `ch_V m 1 = m + 1` at `q = 1`. -/
theorem ch_V_at_one {R : Type*} [CommRing R] (m : ℕ) :
    ch_V m (1 : Rˣ) = (m + 1 : R) := by
  simp [ch_V]

/-- Exact agreement of `ch_V` with the trace of `Kp` on `trivialRep`, `fundRep`,
`(fundRep).dual` (character self-duality `[2]_{q⁻¹} = [2]_q`), and `spinOneRep`. -/
theorem trace_Kp_eq_ch_V {R : Type*} [CommRing R] (q : Rˣ) :
    LinearMap.trace R _ (CommRingRep.trivialRep R q).Kp = ch_V 0 q ∧
      LinearMap.trace R _ (fundRep R q).Kp = ch_V 1 q ∧
      LinearMap.trace R _ (fundRep R q).dual.Kp = ch_V 1 q ∧
      LinearMap.trace R _ (spinOneRep R q).Kp = ch_V 2 q := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [trace_eq_sum]; simp [CommRingRep.trivialRep, ent_one]
  · rw [ch_V_one_spin]
    simp [fundRep, trace_eq_sum, ent_kop, Fin.sum_univ_two, add_comm]
  · rw [ch_V_one_spin]
    simp [fundRep, CommRingRep.dual, trace_eq_sum, ent_ktr, ent_kop, Fin.sum_univ_two]
  · rw [ch_V_two]
    simp [spinOneRep, trace_eq_sum, ent_kop, Fin.sum_univ_three]
    ring

private theorem zpow_val_mul_q {R : Type*} [CommRing R] (q : Rˣ) (z : ℤ) :
    ((q ^ z : Rˣ) : R) * (q : R) = ((q ^ (z + 1) : Rˣ) : R) := by
  rw [← Units.val_mul, ← zpow_add_one]

private theorem zpow_val_mul_qinv {R : Type*} [CommRing R] (q : Rˣ) (z : ℤ) :
    ((q ^ z : Rˣ) : R) * (↑q⁻¹ : R) = ((q ^ (z - 1) : Rˣ) : R) := by
  rw [← Units.val_mul, sub_eq_add_neg, zpow_add, zpow_neg_one]

/-- **Universal Step-1 `SU_q(2)` Clebsch–Gordan Recursion (`[CommRing R]`):**
For every `[CommRing R]`, `q : Rˣ`, and `m : ℕ`,
`ch_V (m + 1) q * ch_V 1 q = ch_V (m + 2) q + ch_V m q`. -/
theorem su2_cg_step {R : Type*} [CommRing R] (q : Rˣ) (m : ℕ) :
    ch_V (m + 1) q * ch_V 1 q = ch_V (m + 2) q + ch_V m q := by
  rw [ch_V_one_spin, mul_add]
  unfold ch_V
  rw [sum_mul, sum_mul]
  have hs1 :
      ∑ j ∈ range (m + 1 + 1), ((q ^ ((↑(m + 1) : ℤ) - 2 * (j : ℤ)) : Rˣ) : R) * (q : R) =
        ∑ j ∈ range (m + 2), ((q ^ ((↑(m + 2) : ℤ) - 2 * (j : ℤ)) : Rˣ) : R) := by
    refine sum_congr rfl fun j _ => ?_
    rw [zpow_val_mul_q]
    congr 2
    push_cast
    ring
  have hs2 :
      ∑ j ∈ range (m + 1 + 1), ((q ^ ((↑(m + 1) : ℤ) - 2 * (j : ℤ)) : Rˣ) : R) * (↑q⁻¹ : R) =
        (∑ j ∈ range (m + 1), ((q ^ ((m : ℤ) - 2 * (j : ℤ)) : Rˣ) : R)) +
          ((q ^ ((↑(m + 2) : ℤ) - 2 * (↑(m + 2) : ℤ)) : Rˣ) : R) := by
    rw [sum_range_succ]
    congr 1
    · refine sum_congr rfl fun j _ => ?_
      rw [zpow_val_mul_qinv]
      congr 2
      push_cast
      ring
    · rw [zpow_val_mul_qinv]
      congr 2
      push_cast
      ring
  rw [hs1, hs2, sum_range_succ (fun j => ((q ^ ((↑(m + 2) : ℤ) - 2 * (j : ℤ)) : Rˣ) : R)) (m + 2)]
  ring

/-- **1-Body Operator Algebra Clebsch–Gordan Identity (`flavour` rank cap `r ≤ 1`):**
`ch_V 1 q * ch_V 1 q = ch_V 2 q + ch_V 0 q` (`[2]_q^2 = [3]_q + [1]_q`, ranks `r ∈ {0, 1}`). -/
theorem oneBody_cg_decomp {R : Type*} [CommRing R] (q : Rˣ) :
    ch_V 1 q * ch_V 1 q = ch_V 2 q + ch_V 0 q :=
  su2_cg_step q 0

/-- General `SU_q(2)` Clebsch–Gordan recursion for `b ≤ a` over `[CommRing R]`. -/
theorem su2_cg_of_le {R : Type*} [CommRing R] (q : Rˣ) :
    ∀ b a : ℕ, b ≤ a →
      ch_V a q * ch_V b q = ∑ k ∈ range (b + 1), ch_V (a + b - 2 * k) q
  | 0, a, _ => by simp
  | 1, a, hle => by
    obtain ⟨m, rfl⟩ : ∃ m, a = m + 1 := ⟨a - 1, by omega⟩
    rw [su2_cg_step, sum_range_succ, sum_range_one]
    have h0 : m + 1 + 1 - 2 * 0 = m + 2 := by omega
    have h1 : m + 1 + 1 - 2 * 1 = m := by omega
    rw [h0, h1]
  | b + 2, a, hle => by
    have ih1 := su2_cg_of_le q (b + 1) a (by omega)
    have ih0 := su2_cg_of_le q b a (by omega)
    have hstep_b : ch_V (b + 2) q = ch_V (b + 1) q * ch_V 1 q - ch_V b q := by
      have hs := su2_cg_step q b
      linear_combination -hs
    rw [hstep_b, mul_sub, ← mul_assoc, ih1, ih0, sum_mul]
    have hsum_step :
        ∑ k ∈ range (b + 1 + 1), ch_V (a + (b + 1) - 2 * k) q * ch_V 1 q =
          (∑ k ∈ range (b + 1 + 1), ch_V (a + (b + 2) - 2 * k) q) +
            ∑ k ∈ range (b + 1 + 1), ch_V (a + b - 2 * k) q := by
      rw [← sum_add_distrib]
      refine sum_congr rfl fun k hk => ?_
      have hk_lt : k < b + 2 := mem_range.mp hk
      have hm : a + (b + 1) - 2 * k = (a + b - 2 * k) + 1 := by omega
      have hm2 : (a + b - 2 * k) + 2 = a + (b + 2) - 2 * k := by omega
      rw [hm, su2_cg_step, hm2]
    rw [hsum_step, sum_range_succ (fun k => ch_V (a + b - 2 * k) q) (b + 1),
      sum_range_succ (fun k => ch_V (a + (b + 2) - 2 * k) q) (b + 1 + 1)]
    have hlast : a + b - 2 * (b + 1) = a + (b + 2) - 2 * (b + 1 + 1) := by omega
    rw [hlast]
    ring

/-- Spin-`1` × Spin-`1` Clebsch–Gordan identity: `ch_V 2 q ^ 2 = ch_V 4 q + ch_V 2 q + ch_V 0 q`. -/
theorem spinOne_sq_cg_decomp {R : Type*} [CommRing R] (q : Rˣ) :
    ch_V 2 q * ch_V 2 q = ch_V 4 q + ch_V 2 q + ch_V 0 q := by
  rw [su2_cg_of_le q 2 2 (le_refl 2)]
  simp only [sum_range_succ, sum_range_zero, zero_add]

/-- **2-Body Operator Algebra Clebsch–Gordan Identity (`em` rank cap `r ≤ 2`):**
`(ch_V 1 q) ^ 4 = (ch_V 2 q + ch_V 0 q) ^ 2 = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q`
(`[2]_q^4 = [5]_q + 3[3]_q + 2[1]_q`, ranks `r ∈ {0, 1, 2}`). -/
theorem twoBody_cg_decomp {R : Type*} [CommRing R] (q : Rˣ) :
    (ch_V 2 q + ch_V 0 q) ^ 2 = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q ∧
      (ch_V 1 q) ^ 4 = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q := by
  have h1 := oneBody_cg_decomp q
  have h22 := spinOne_sq_cg_decomp q
  have hsq : (ch_V 2 q + ch_V 0 q) ^ 2 = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q := by
    calc
      (ch_V 2 q + ch_V 0 q) ^ 2 =
          ch_V 2 q * ch_V 2 q + 2 * (ch_V 2 q * ch_V 0 q) + ch_V 0 q * ch_V 0 q := by ring
      _ = (ch_V 4 q + ch_V 2 q + ch_V 0 q) + 2 * (ch_V 2 q * 1) + 1 * ch_V 0 q := by
        rw [h22]
        simp only [ch_V_zero]
      _ = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q := by
        simp only [ch_V_zero]
        ring
  refine ⟨hsq, ?_⟩
  calc
    (ch_V 1 q) ^ 4 = (ch_V 1 q * ch_V 1 q) ^ 2 := by ring
    _ = (ch_V 2 q + ch_V 0 q) ^ 2 := by rw [h1]
    _ = ch_V 4 q + 3 * ch_V 2 q + 2 * ch_V 0 q := hsq

/-- **General Two-Spin `SU_q(2)` Clebsch–Gordan Theorem (`[CommRing R]`):**
For **every** `[CommRing R]`, `q : Rˣ`, and doubled spins `a, b : ℕ` (`a = 2T₁`, `b = 2T₂`),
`ch_V a q * ch_V b q = ∑_{k=0}^{min(a,b)} ch_V (a + b - 2k) q`. -/
theorem su2_cg_general {R : Type*} [CommRing R] (q : Rˣ) (a b : ℕ) :
    ch_V a q * ch_V b q = ∑ k ∈ range (min a b + 1), ch_V (a + b - 2 * k) q := by
  rcases le_total b a with hba | hab
  · rw [Nat.min_eq_right hba]
    exact su2_cg_of_le q b a hba
  · rw [Nat.min_eq_left hab, mul_comm, su2_cg_of_le q a b hab]
    refine sum_congr rfl fun k _ => ?_
    rw [Nat.add_comm b a]

/-- **Multiplet Endomorphism Rank-Cap Theorem (`End(V_T) ≅ ⊕_{r=0}^{2T} V_{2r}` over `[CommRing R]`):**
For doubled isospin `t = 2T`, `ch_V t q * ch_V t q = ∑_{r=0}^{2T} ch_V (2r) q`, proving the
multiplet tensor-rank cap `r ≤ 2T` of `TermCompleteness.lean` over **every** `[CommRing R]`. -/
theorem multiplet_end_cg_decomp {R : Type*} [CommRing R] (q : Rˣ) (t : ℕ) :
    ch_V t q * ch_V t q = ∑ r ∈ range (t + 1), ch_V (2 * r) q := by
  rw [su2_cg_general q t t, min_self]
  -- Reverse summation index `k ↦ t - k` via `sum_range_reflect`
  rw [← sum_range_reflect (fun k => ch_V (t + t - 2 * k) q) (t + 1)]
  refine sum_congr rfl fun r hr => ?_
  have hr_lt : r < t + 1 := mem_range.mp hr
  have hidx : t + t - 2 * (t + 1 - 1 - r) = 2 * r := by omega
  rw [hidx]

/-- Recursive multiplicity `bBodyMult b r` of doubled-spin `2r` inside `(V ⊗ V*)^{⊗ b}`. -/
def bBodyMult : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | b + 1, 0 => bBodyMult b 0 + bBodyMult b 1
  | b + 1, r + 1 => bBodyMult b r + 2 * bBodyMult b (r + 1) + bBodyMult b (r + 2)

theorem bBodyMult_eq_zero_of_gt : ∀ b r : ℕ, b < r → bBodyMult b r = 0
  | 0, r + 1, _ => rfl
  | b + 1, r + 1, hgt => by
    simp only [bBodyMult]
    rw [bBodyMult_eq_zero_of_gt b r (by omega),
      bBodyMult_eq_zero_of_gt b (r + 1) (by omega),
      bBodyMult_eq_zero_of_gt b (r + 2) (by omega)]

theorem bBodyMult_diag : ∀ b : ℕ, bBodyMult b b = 1
  | 0 => rfl
  | b + 1 => by
    simp only [bBodyMult, bBodyMult_diag b,
      bBodyMult_eq_zero_of_gt b (b + 1) (by omega),
      bBodyMult_eq_zero_of_gt b (b + 2) (by omega)]

/-- Explicit values of `bBodyMult` at `b = 0, 1, 2` matching `[1]`, `[1, 1]`, `[2, 3, 1]`. -/
theorem bBodyMult_zero_one_two :
    (bBodyMult 0 0 = 1) ∧
      (bBodyMult 1 0 = 1 ∧ bBodyMult 1 1 = 1) ∧
      (bBodyMult 2 0 = 2 ∧ bBodyMult 2 1 = 3 ∧ bBodyMult 2 2 = 1) := by
  decide

private theorem ch_V_even_mul_oneBody {R : Type*} [CommRing R] (q : Rˣ) (r : ℕ) :
    ch_V (2 * (r + 1)) q * (ch_V 2 q + ch_V 0 q) =
      ch_V (2 * (r + 2)) q + 2 * ch_V (2 * (r + 1)) q + ch_V (2 * r) q := by
  rw [mul_add, su2_cg_of_le q 2 (2 * (r + 1)) (by omega), ch_V_zero, mul_one]
  simp only [sum_range_succ, sum_range_zero, zero_add]
  have i0 : 2 * (r + 1) + 2 - 2 * 0 = 2 * (r + 2) := by omega
  have i1 : 2 * (r + 1) + 2 - 2 * 1 = 2 * (r + 1) := by omega
  have i2 : 2 * (r + 1) + 2 - 2 * 2 = 2 * r := by omega
  rw [i0, i1, i2]
  ring

/-- **General `b`-Body Operator Algebra Clebsch–Gordan Decomposition (`[CommRing R]`):**
For every `[CommRing R]`, `q : Rˣ`, and `b : ℕ`,
`((ch_V 1 q) ^ 2) ^ b = ∑_{r=0}^b bBodyMult b r * ch_V (2r) q`,
capping the spin-isospin tensor rank of any `b`-body operator at `r ≤ b`. -/
theorem bBody_cg_decomp {R : Type*} [CommRing R] (q : Rˣ) :
    ∀ b : ℕ, ((ch_V 1 q) ^ 2) ^ b =
      ∑ r ∈ range (b + 1), (bBodyMult b r : R) * ch_V (2 * r) q
  | 0 => by simp [bBodyMult]
  | b + 1 => by
    rw [pow_succ, bBody_cg_decomp q b, sq (ch_V 1 q), oneBody_cg_decomp q, sum_mul]
    -- Split `r = 0` from `r = s + 1` on LHS
    rw [sum_range_succ' (fun r => (bBodyMult b r : R) * ch_V (2 * r) q * (ch_V 2 q + ch_V 0 q)) b]
    have h0 : (bBodyMult b 0 : R) * ch_V 0 q * (ch_V 2 q + ch_V 0 q) =
        (bBodyMult b 0 : R) * ch_V 2 q + (bBodyMult b 0 : R) * ch_V 0 q := by
      rw [ch_V_zero]
      ring
    have hsucc :
        ∑ s ∈ range b,
            (bBodyMult b (s + 1) : R) * ch_V (2 * (s + 1)) q * (ch_V 2 q + ch_V 0 q) =
          (∑ s ∈ range b, (bBodyMult b (s + 1) : R) * ch_V (2 * (s + 2)) q) +
            (∑ s ∈ range b, 2 * (bBodyMult b (s + 1) : R) * ch_V (2 * (s + 1)) q) +
            (∑ s ∈ range b, (bBodyMult b (s + 1) : R) * ch_V (2 * s) q) := by
      simp only [← sum_add_distrib]
      refine sum_congr rfl fun s _ => ?_
      rw [mul_assoc, ch_V_even_mul_oneBody]
      ring
    rw [mul_zero] at *
    rw [h0, hsucc]
    -- Expand RHS `∑_{r=0}^{b+1} bBodyMult (b+1) r * ch_V (2r) q` by peeling `r = 0` and recurring
    rw [sum_range_succ' (fun r => (bBodyMult (b + 1) r : R) * ch_V (2 * r) q) (b + 1)]
    simp only [bBodyMult, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, mul_zero]
    have hrhs_split :
        ∑ s ∈ range (b + 1),
            ((bBodyMult b s : R) + 2 * (bBodyMult b (s + 1) : R) +
              (bBodyMult b (s + 2) : R)) * ch_V (2 * (s + 1)) q =
          (∑ s ∈ range (b + 1), (bBodyMult b s : R) * ch_V (2 * (s + 1)) q) +
            (∑ s ∈ range (b + 1), 2 * (bBodyMult b (s + 1) : R) * ch_V (2 * (s + 1)) q) +
            (∑ s ∈ range (b + 1), (bBodyMult b (s + 2) : R) * ch_V (2 * (s + 1)) q) := by
      simp only [← sum_add_distrib]
      refine sum_congr rfl fun s _ => by ring
    rw [hrhs_split]
    -- Align finite ranges using boundary zeroes `bBodyMult b (b + 1) = 0`, `bBodyMult b (b + 2) = 0`
    have hb1 : (bBodyMult b (b + 1) : R) = 0 := by
      rw [bBodyMult_eq_zero_of_gt b (b + 1) (by omega), Nat.cast_zero]
    have hb2 : (bBodyMult b (b + 2) : R) = 0 := by
      rw [bBodyMult_eq_zero_of_gt b (b + 2) (by omega), Nat.cast_zero]
    rw [sum_range_succ' (fun s => (bBodyMult b s : R) * ch_V (2 * (s + 1)) q) b]
    rw [sum_range_succ (fun s => 2 * (bBodyMult b (s + 1) : R) * ch_V (2 * (s + 1)) q) b]
    rw [sum_range_succ (fun s => (bBodyMult b (s + 2) : R) * ch_V (2 * (s + 1)) q) b]
    -- Also peel `s = 0` of `∑_{s < b} bBodyMult b (s + 1) * ch_V (2s)` on LHS by cases on `b`
    cases b with
    | zero =>
      simp [hb1, hb2]
    | succ b' =>
      rw [sum_range_succ' (fun s => (bBodyMult (b' + 1) (s + 1) : R) * ch_V (2 * s) q) b']
      rw [sum_range_succ (fun s => (bBodyMult (b' + 1) (s + 2) : R) * ch_V (2 * (s + 1)) q) b']
      simp only [mul_zero, hb1, hb2, zero_mul, add_zero]
      ring

/-! ### Formal Character Linear Independence in `LaurentPolynomial R` & Rank-Cap Uniqueness -/

/-- Universal formal parameter `T 1 ∈ (LaurentPolynomial R)ˣ` of the `SU_q(2)` character ring. -/
noncomputable def qLaurent (R : Type*) [CommRing R] : (LaurentPolynomial R)ˣ where
  val := LaurentPolynomial.T 1
  inv := LaurentPolynomial.T (-1)
  val_inv := by rw [← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← LaurentPolynomial.T_add]; simp

private theorem qLaurent_zpow_val {R : Type*} [CommRing R] (z : ℤ) :
    (((qLaurent R ^ z : (LaurentPolynomial R)ˣ)) : LaurentPolynomial R) =
      LaurentPolynomial.T z := by
  cases z with
  | ofNat n =>
    induction n with
    | zero => simp [LaurentPolynomial.T_zero]
    | succ n ih =>
      rw [Int.ofNat_eq_coe, Nat.cast_succ, zpow_add_one, Units.val_mul]
      rw [Int.ofNat_eq_coe] at ih
      rw [ih]
      change LaurentPolynomial.T (n : ℤ) * LaurentPolynomial.T 1 = _
      rw [← LaurentPolynomial.T_add]
  | negSucc n =>
    induction n with
    | zero =>
      simp only [zpow_negSucc, zero_add, pow_one]
      rfl
    | succ n ih =>
      have hsub : Int.negSucc (n + 1) = Int.negSucc n + (-1 : ℤ) := rfl
      rw [hsub, zpow_add, zpow_neg_one, Units.val_mul, ih]
      change LaurentPolynomial.T (Int.negSucc n) * LaurentPolynomial.T (-1) = _
      rw [← LaurentPolynomial.T_add]

private theorem laurent_T_apply {R : Type*} [CommRing R] (z k : ℤ) :
    (LaurentPolynomial.T z : LaurentPolynomial R).coeff k = if z = k then 1 else 0 :=
  LaurentPolynomial.T_apply k z

/-- Leading-monomial triangularity of `ch_V m (qLaurent R)`:
coefficient `(m : ℤ)` is `1`, and every coefficient `k > m` vanishes. -/
theorem ch_V_laurent_coeff_top {R : Type*} [CommRing R] (m : ℕ) :
    (ch_V m (qLaurent R)).coeff (m : ℤ) = 1 := by
  unfold ch_V
  rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  rw [sum_eq_single 0]
  · simp only [Nat.cast_zero, mul_zero, sub_zero]
    rw [qLaurent_zpow_val, laurent_T_apply, if_pos rfl]
  · intro j _ hj0
    rw [qLaurent_zpow_val, laurent_T_apply, if_neg]
    omega
  · simp

theorem ch_V_laurent_coeff_gt {R : Type*} [CommRing R] (m : ℕ) {k : ℤ} (hk : (m : ℤ) < k) :
    (ch_V m (qLaurent R)).coeff k = 0 := by
  unfold ch_V
  rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  refine sum_eq_zero fun j _ => ?_
  rw [qLaurent_zpow_val, laurent_T_apply, if_neg]
  omega

/-- **Triangular Linear Independence of `{ch_V m}_{m ∈ ℕ}` over `[CommRing R]`:**
If `∑_{m=0}^N c_m • ch_V m (qLaurent R) = 0` in `LaurentPolynomial R`, then `c_m = 0` for all `m ≤ N`. -/
theorem ch_V_sum_eq_zero_imp_zero {R : Type*} [CommRing R] (c : ℕ → R) :
    ∀ N : ℕ, ∑ m ∈ range (N + 1), c m • ch_V m (qLaurent R) = 0 → ∀ m ≤ N, c m = 0
  | 0, hsum, m, hm => by
    have hm0 : m = 0 := by omega
    subst hm0
    have h0 : (∑ m ∈ range 1, c m • ch_V m (qLaurent R)).coeff ((0 : ℕ) : ℤ) =
        (0 : LaurentPolynomial R).coeff ((0 : ℕ) : ℤ) := congrArg (fun p => p.coeff ((0 : ℕ) : ℤ)) hsum
    rw [sum_range_one, AddMonoidAlgebra.coeff_smul_apply, ch_V_laurent_coeff_top 0, smul_eq_mul, mul_one] at h0
    exact h0
  | N + 1, hsum, m, hm => by
    have htop : (∑ j ∈ range (N + 1 + 1), c j • ch_V j (qLaurent R)).coeff ((N + 1 : ℕ) : ℤ) =
        (0 : LaurentPolynomial R).coeff ((N + 1 : ℕ) : ℤ) :=
      congrArg (fun p => p.coeff ((N + 1 : ℕ) : ℤ)) hsum
    rw [sum_range_succ, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      AddMonoidAlgebra.coeff_smul_apply, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply,
      ch_V_laurent_coeff_top, smul_eq_mul, mul_one] at htop
    have hlow : ∑ j ∈ range (N + 1), (c j • ch_V j (qLaurent R)).coeff ((N + 1 : ℕ) : ℤ) = 0 := by
      refine sum_eq_zero fun j hj => ?_
      have hj_lt : j < N + 1 := mem_range.mp hj
      rw [AddMonoidAlgebra.coeff_smul_apply, ch_V_laurent_coeff_gt j (by omega), smul_zero]
    rw [hlow, zero_add] at htop
    have hcN1 : c (N + 1) = 0 := htop
    rw [sum_range_succ, hcN1, zero_smul, add_zero] at hsum
    rcases eq_or_lt_of_le hm with rfl | hlt
    · exact hcN1
    · exact ch_V_sum_eq_zero_imp_zero c N hsum m (by omega)

/-- Uniqueness for even-spin character expansions `∑_{r=0}^N c_r • ch_V (2r)`:
if `∑_{r=0}^N (c_r - d_r) • ch_V (2r) = 0`, then `c_r = d_r` for all `r ≤ N`. -/
theorem ch_V_even_sum_unique {R : Type*} [CommRing R] (c d : ℕ → R) :
    ∀ N : ℕ,
      (∑ r ∈ range (N + 1), c r • ch_V (2 * r) (qLaurent R) =
        ∑ r ∈ range (N + 1), d r • ch_V (2 * r) (qLaurent R)) →
      ∀ r ≤ N, c r = d r
  | 0, heq, r, hr => by
    have hr0 : r = 0 := by omega
    subst hr0
    have h0 : (∑ r ∈ range 1, c r • ch_V (2 * r) (qLaurent R)).coeff ((0 : ℕ) : ℤ) =
        (∑ r ∈ range 1, d r • ch_V (2 * r) (qLaurent R)).coeff ((0 : ℕ) : ℤ) :=
      congrArg (fun p => p.coeff ((0 : ℕ) : ℤ)) heq
    rw [sum_range_one, sum_range_one, mul_zero, AddMonoidAlgebra.coeff_smul_apply, AddMonoidAlgebra.coeff_smul_apply,
      ch_V_laurent_coeff_top 0, smul_eq_mul, smul_eq_mul, mul_one, mul_one] at h0
    exact h0
  | N + 1, heq, r, hr => by
    have hdiff : ∑ j ∈ range (N + 1 + 1), (c j - d j) • ch_V (2 * j) (qLaurent R) = 0 := by
      simp only [sub_smul, sum_sub_distrib, heq, sub_self]
    have htop :
        (∑ j ∈ range (N + 1 + 1), (c j - d j) • ch_V (2 * j) (qLaurent R)).coeff ((2 * (N + 1) : ℕ) : ℤ) =
          (0 : LaurentPolynomial R).coeff ((2 * (N + 1) : ℕ) : ℤ) :=
      congrArg (fun p => p.coeff ((2 * (N + 1) : ℕ) : ℤ)) hdiff
    rw [sum_range_succ, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      AddMonoidAlgebra.coeff_smul_apply, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply,
      ch_V_laurent_coeff_top, smul_eq_mul, mul_one] at htop
    have hlow :
        ∑ j ∈ range (N + 1), ((c j - d j) • ch_V (2 * j) (qLaurent R)).coeff ((2 * (N + 1) : ℕ) : ℤ) =
          0 := by
      refine sum_eq_zero fun j hj => ?_
      have hj_lt : j < N + 1 := mem_range.mp hj
      rw [AddMonoidAlgebra.coeff_smul_apply, ch_V_laurent_coeff_gt (2 * j) (by omega), smul_zero]
    rw [hlow, zero_add] at htop
    have hcN1 : c (N + 1) = d (N + 1) := sub_eq_zero.mp htop
    nth_rw 1 [sum_range_succ] at heq
    nth_rw 2 [sum_range_succ] at heq
    rw [hcN1] at heq
    have heq' : ∑ j ∈ range (N + 1), c j • ch_V (2 * j) (qLaurent R) =
        ∑ j ∈ range (N + 1), d j • ch_V (2 * j) (qLaurent R) := add_right_cancel heq
    rcases eq_or_lt_of_le hr with rfl | hlt
    · exact hcN1
    · exact ch_V_even_sum_unique c d N heq' r (by omega)

/-- **Formal Grothendieck Uniqueness of the `b`-Body Rank Cap (`r ≤ b`):**
In `LaurentPolynomial ℤ`, any even-spin decomposition
`((ch_V 1 qLaurent)^2)^b = ∑_{r=0}^N c_r • ch_V (2r) qLaurent` (`b ≤ N`)
has `c_r = bBodyMult b r` for all `r ≤ N` — in particular **`c_r = 0` for every `b < r ≤ N`**. -/
theorem bBody_rank_cap_unique {b N : ℕ} (hbN : b ≤ N) (c : ℕ → ℤ)
    (hdecomp : ((ch_V 1 (qLaurent ℤ)) ^ 2) ^ b =
      ∑ r ∈ range (N + 1), c r • ch_V (2 * r) (qLaurent ℤ)) :
    (∀ r ≤ N, c r = (bBodyMult b r : ℤ)) ∧ (∀ r, b < r → r ≤ N → c r = 0) := by
  have hextend :
      ((ch_V 1 (qLaurent ℤ)) ^ 2) ^ b =
        ∑ r ∈ range (N + 1), (bBodyMult b r : ℤ) • ch_V (2 * r) (qLaurent ℤ) := by
    rw [bBody_cg_decomp (qLaurent ℤ) b]
    have hsmul :
        ∑ r ∈ range (b + 1), (bBodyMult b r : LaurentPolynomial ℤ) * ch_V (2 * r) (qLaurent ℤ) =
          ∑ r ∈ range (b + 1), (bBodyMult b r : ℤ) • ch_V (2 * r) (qLaurent ℤ) := by
      refine sum_congr rfl fun r _ => ?_
      rw [zsmul_eq_mul, Int.cast_natCast]
    rw [hsmul]
    refine sum_subset (range_mono (show b + 1 ≤ N + 1 by omega)) fun r _ hrb => ?_
    have hgt : b < r := by
      simp only [mem_range, not_lt] at hrb
      omega
    simp [bBodyMult_eq_zero_of_gt b r hgt]
  have huniq : ∀ r ≤ N, c r = (bBodyMult b r : ℤ) :=
    ch_V_even_sum_unique c (fun r => (bBodyMult b r : ℤ)) N (hdecomp.symm.trans hextend)
  refine ⟨huniq, fun r hgt hrN => ?_⟩
  rw [huniq r hrN, bBodyMult_eq_zero_of_gt b r hgt]
  rfl

/-- **Formal Grothendieck Uniqueness of the Multiplet Rank Cap (`r ≤ 2T`):**
In `LaurentPolynomial ℤ`, any even-spin decomposition
`ch_V t qLaurent * ch_V t qLaurent = ∑_{r=0}^N d_r • ch_V (2r) qLaurent` (`t ≤ N`, `t = 2T`)
has `d_r = 1` for `r ≤ t` and **`d_r = 0` for every `t < r ≤ N`**. -/
theorem multiplet_rank_cap_unique {t N : ℕ} (htN : t ≤ N) (d : ℕ → ℤ)
    (hdecomp : ch_V t (qLaurent ℤ) * ch_V t (qLaurent ℤ) =
      ∑ r ∈ range (N + 1), d r • ch_V (2 * r) (qLaurent ℤ)) :
    (∀ r ≤ t, d r = 1) ∧ (∀ r, t < r → r ≤ N → d r = 0) := by
  let indT : ℕ → ℤ := fun r => if r ≤ t then 1 else 0
  have hextend :
      ch_V t (qLaurent ℤ) * ch_V t (qLaurent ℤ) =
        ∑ r ∈ range (N + 1), indT r • ch_V (2 * r) (qLaurent ℤ) := by
    rw [multiplet_end_cg_decomp (qLaurent ℤ) t]
    have hsub :
        ∑ r ∈ range (t + 1), indT r • ch_V (2 * r) (qLaurent ℤ) =
          ∑ r ∈ range (N + 1), indT r • ch_V (2 * r) (qLaurent ℤ) := by
      refine sum_subset (range_mono (show t + 1 ≤ N + 1 by omega)) fun r _ hrt => ?_
      have hgt : ¬ r ≤ t := by
        simp only [mem_range, not_lt] at hrt
        omega
      simp [indT, hgt]
    rw [← hsub]
    refine sum_congr rfl fun r hr => ?_
    have hle : r ≤ t := Nat.lt_succ_iff.mp (mem_range.mp hr)
    simp [indT, hle]
  have huniq := ch_V_even_sum_unique d indT N (hdecomp.symm.trans hextend)
  refine ⟨fun r hrt => ?_, fun r hgt hrN => ?_⟩
  · have := huniq r (le_trans hrt htN)
    simpa [indT, hrt] using this
  · have := huniq r hrN
    have hnot : ¬ r ≤ t := by omega
    simpa [indT, hnot] using this

end ClebschGordanCharacterCalculus

/-! ## §4 Direct Wigner–Eckart Equivalence with `TermCompleteness.index` -/

section TermCompletenessBridge

open QOU.Nuclear.TermCompleteness

/-- Channel rank `r` is supported by Clebsch–Gordan multiplicity:
- `.braid` commutes with `U_q(sl₂)` (`isEndo_list_prod`), hence carries rank `r = 0` only;
- `.flavour` (`b = 1`) and `.em` (`b = 2`) carry rank `r` iff `bBodyMult c.body r ≠ 0`. -/
def channelClebschGordanSupported (c : Channel) (r : ℕ) : Prop :=
  match c with
  | .braid => r = 0
  | .flavour => bBodyMult 1 r ≠ 0
  | .em => bBodyMult 2 r ≠ 0

theorem channelClebschGordanSupported_iff_le_maxRank (c : Channel) (r : ℕ) :
    channelClebschGordanSupported c r ↔ r ≤ c.maxRank := by
  cases c with
  | braid =>
    simp [channelClebschGordanSupported, Channel.maxRank]
  | flavour =>
    simp only [channelClebschGordanSupported, Channel.maxRank]
    rcases r with _ | _ | r'
    · decide
    · decide
    · simp [bBodyMult_eq_zero_of_gt 1 (r' + 2) (by omega)]
  | em =>
    simp only [channelClebschGordanSupported, Channel.maxRank]
    rcases r with _ | _ | _ | r'
    · decide
    · decide
    · decide
    · simp [bBodyMult_eq_zero_of_gt 2 (r' + 3) (by omega)]

/-- **Exact Wigner–Eckart / Clebsch–Gordan Characterization of `TermCompleteness.index`:**
An entry `(c, k, r)` belongs to `TermCompleteness.index n` if and only if:
1. `k ∈ blocks n` (`λ = (n - k, k)` is a Convention-D surviving two-row block of isospin `2T = twoT n k`);
2. `channelClebschGordanSupported c r` (`r` has non-zero multiplicity in `(V ⊗ V*)^{⊗ c.body}` for
   `flavour` / `em`, or `r = 0` for `braid`); and
3. `r ≤ twoT n k` (`ch_V (2r)` appears with multiplicity `1` in `End(V_T) ≅ V_T ⊗ V_T*` via
   `multiplet_end_cg_decomp` and `multiplet_rank_cap_unique`). -/
theorem index_iff_clebschGordan_support {n : ℕ} {c : Channel} {k r : ℕ} :
    (c, k, r) ∈ index n ↔
      k ∈ blocks n ∧ channelClebschGordanSupported c r ∧ r ≤ twoT n k := by
  rw [mem_index, channelClebschGordanSupported_iff_le_maxRank]
  simp only [blocks, mem_range]
  constructor
  · rintro ⟨hk, hr, hT⟩; exact ⟨by omega, hr, hT⟩
  · rintro ⟨hk, hr, hT⟩; exact ⟨by omega, hr, hT⟩

end TermCompletenessBridge

end QOU.Nuclear.TermCompletenessClebschGordan
