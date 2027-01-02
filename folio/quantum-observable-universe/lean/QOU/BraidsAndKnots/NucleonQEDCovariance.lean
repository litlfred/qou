import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Braid covariance of the pairwise electromagnetic insertions on the nucleon weight spaces

Setting as in `NucleonWeightSpaceTraces` / `NucleonWeightSpaceTwoTerm`: the Hecke action
`A₁, A₂` (resp. `B₁, B₂`) of `σ₁, σ₂` on the proton-type `(2,1)` (resp. neutron-type `(1,2)`)
weight space of `(C²)^{⊗3}`, over a generic field `R`.

An insertion `O` is **braid-covariant** when it commutes with both crossing generators.
This file proves:

* **T1** (`commutant_A_iff`, `commutant_B_iff`). The commutant of `{A₁, A₂}` is exactly
  `span{1, M}` with `M` explicit (`q ≠ 0` only). The same set is the commutant of `{B₁, B₂}`.
  Equivalently `span{1, N}` where `N = M + q • 1`, `N_{ij} = q^{i+j-3}`, is the rank-one
  operator on the trivial `(3)` summand (`N * A_i = q • N`).
* **T2** (`QAdjp_not_comm_A₁`, …). The adjacent insertion `Q₁₂ + Q₂₃` commutes with neither
  crossing generator, on either weight space, so it lies outside the commutant.
* **T3** (`trace_QAdjp_eq_neg_Q13p`). On `(2,1)`, `tr((Q₁₂ + Q₂₃) X) = -tr(Q₁₃ X)` for every
  operator `X` (every word, positive or not, including the Borromean `V³`): the whole proton
  adjacent signal is minus the dropped pair `1–3`.
* **T4** (`covariant_trace`, `covariant_trace_diff_word`). A covariant insertion contributes
  `a · tr(w) + b · q^{|w|} · tr N` on a positive word; the `n − p` difference of any two
  covariant insertions depends on the word only through `tr(w)` and `q^{|w|}`.
* **T5** (`P3`, `P21`, `E`). The isotypic idempotents `P_(3) = (q³/(q⁴+q²+1)) • N`,
  `P_(2,1) = 1 - P_(3)`, the trace-preserving expectation
  `E(Q) = tr(Q P_(3)) • P_(3) + (tr(Q P_(2,1))/2) • P_(2,1)` onto the commutant: `E` lands in
  the commutant, is idempotent, preserves the trace, and fixes covariant insertions.
* **T6** (`E_QPairP`, `E_QPairN`, `E_QPair_Mcoeff_zero`, `trace_twoTerm_E_QPair_diff_word`).
  For the permutation-complete pairwise insertion `Q_pair` the expectation gives `0` on
  `(2,1)` and `(-3) • 1` on `(1,2)` (ninth-units of `NucleonWeightSpaceTwoTerm` §8; `-1/3` in
  charge units): the `M`-coefficient is exactly `0`, and the two-term splitting is
  `(q⁻¹ - q - 3 c_em) · tr(w)` (`c_em` per ninth-unit), word-independent apart from `tr(w)`.
  By contrast `E(Q₁₂ + Q₂₃)` has `M`-coefficient `3q³(q²-1)²/(q⁴+q²+1)²` on `(2,1)`
  (`E_QAdjp_eq`), nonzero off `q² = 1`: a nonzero `M` term arises only from a pair subset.

Everything is stated on operators `Module.End R (Fin 3 → R)`: a coordinate kernel `M` of
`NucleonWeightSpaceTraces` enters as `kop M`, and traces are `LinearMap.trace`.

No numerical value enters.
-/

namespace QOU.BraidsAndKnots.NucleonQEDCovariance

open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M` on `n → R`; `ent X i j` reads an
entry back. The weight-space generators of `NucleonWeightSpaceTraces` are kernels, so their
operators are `kop (A₁ q)` and so on (`kop_eq_symm` transfers their relations). -/
section Kernel
variable {m n p : Type*} [Fintype n] [Fintype p]

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

/-- Composition of kernels. -/
def kmul (M : m → n → R) (N : n → p → R) : m → p → R := fun a c => ∑ b, M a b * N b c

theorem kop_comp (M : m → n → R) (N : n → p → R) : kop M ∘ₗ kop N = kop (kmul M N) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.comp_apply, kop_apply, kmul, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

variable [DecidableEq n]

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

omit [Fintype n] in
theorem single_eq_smul (k : n) (c : R) : (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext j; by_cases h : j = k <;> simp [Pi.single_apply, h]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  simp only [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

theorem eq_kop_ent (X : (n → R) →ₗ[R] (m → R)) : X = kop (ent X) :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, kop_apply]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by simp only [apply_eq_sum, h]

theorem ent_comp [DecidableEq p] (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R))
    (i : m) (j : p) : ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

omit [Fintype n] in
theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

omit [Fintype n] in
theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

omit [Fintype n] in
theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

omit [Fintype n] in
theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

omit [Fintype n] in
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
  rw [LinearMap.toMatrix'_apply, ent]

/-- `kop` is Mathlib's algebra equivalence from kernels to operators. -/
theorem kop_eq_symm (M : n → n → R) : kop M = LinearMap.toMatrixAlgEquiv'.symm M :=
  ext_ent fun i j => by
    rw [ent_kop]
    conv_lhs => rw [← LinearMap.toMatrixAlgEquiv'.apply_symm_apply M]
    have hs : (fun k => if k = j then (1 : R) else 0) = Pi.single j 1 := by
      funext k; simp [Pi.single_apply]
    rw [LinearMap.toMatrixAlgEquiv'_apply, ent]

end Kernel


/-- The operator trace of a kernel is the sum of its diagonal. -/
theorem trace_kop (M : Fin 3 → Fin 3 → R) : LinearMap.trace R _ (kop M) = ∑ i, M i i := by
  rw [trace_eq_sum]; simp only [ent_kop]

/-- The braid word `w` in the proton kernels (a coordinate array). -/
noncomputable def wordA (q : R) (w : List Bool) := word (A₁ q) (A₂ q) w
/-- The braid word `w` in the neutron kernels. -/
noncomputable def wordB (q : R) (w : List Bool) := word (B₁ q) (B₂ q) w

/-- Words in the weight-space kernels give words in their operators. -/
theorem word_kop_A (q : R) (w : List Bool) :
    word (kop (A₁ q)) (kop (A₂ q)) w = kop (wordA q w) := by
  induction w with
  | nil => simp only [wordA, wordB, word, kop_eq_symm]; exact (_root_.map_one _).symm
  | cons b w ih =>
    simp only [wordA, wordB, word] at ih ⊢; rw [ih]
    cases b <;> simp only [Bool.false_eq_true, if_false, if_true, kop_eq_symm] <;>
      exact (_root_.map_mul _ _ _).symm

theorem word_kop_B (q : R) (w : List Bool) :
    word (kop (B₁ q)) (kop (B₂ q)) w = kop (wordB q w) := by
  induction w with
  | nil => simp only [wordA, wordB, word, kop_eq_symm]; exact (_root_.map_one _).symm
  | cons b w ih =>
    simp only [wordA, wordB, word] at ih ⊢; rw [ih]
    cases b <;> simp only [Bool.false_eq_true, if_false, if_true, kop_eq_symm] <;>
      exact (_root_.map_mul _ _ _).symm

/-- The braid-word traces agree on the two weight spaces (`trace_word_eq`), for the operators. -/
theorem trace_word_eq_kop (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (w : List Bool) :
    LinearMap.trace R _ (word (kop (A₁ q)) (kop (A₂ q)) w) =
      LinearMap.trace R _ (word (kop (B₁ q)) (kop (B₂ q)) w) := by
  rw [word_kop_A, word_kop_B, trace_kop, trace_kop]
  exact trace_word_eq q hq hq2 w

theorem kopKn (q : R) : kop (Kn q) = ri q • 1 := by
  rw [kop_eq_symm, Kn, map_smul, map_one]

theorem kopKp (q : R) : kop (Kp q) = q • 1 := by
  rw [kop_eq_symm, Kp, map_smul, map_one]

theorem kopQPairN : kop (QPairN (R := R)) = (-3 : R) • 1 := by
  rw [kop_eq_symm, QPairN, map_smul, map_one]

theorem kopQPairP : kop (QPairP (R := R)) = 0 := by
  rw [kop_eq_symm, QPairP, map_zero]

/-! ## 0. The commutant generators `M` and `N` -/

/-- The non-scalar generator of the commutant of `{A₁, A₂}` on `(2,1)`. -/
noncomputable def M (q : R) : Module.End R (Fin 3 → R) :=
  kop ![![-q + (ri q) ^ 3, (ri q) ^ 2, (ri q)], ![(ri q) ^ 2, -q + (ri q), 1], ![(ri q), 1, 0]]

/-- `N_{ij} = q^{i+j-3}`: the rank-one operator on the trivial `(3)` summand. -/
noncomputable def N (q : R) : Module.End R (Fin 3 → R) :=
  kop ![![(ri q) ^ 3, (ri q) ^ 2, (ri q)], ![(ri q) ^ 2, (ri q), 1], ![(ri q), 1, q]]

theorem M_eq_N_sub (q : R) : M q = N q - q • (1 : Module.End R (Fin 3 → R)) := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [M, N, ent_sub, ent_smul, ent_one, ent_kop] <;> ring

theorem N_mul_A₁ (q : R) (hq : IsUnit q) : N q * kop (A₁ q) = q • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · ring
  · linear_combination (-(ri q)) * e
  · ring
  · ring
  · linear_combination (-1) * e
  · ring
  · linear_combination (-1) * e

theorem N_mul_A₂ (q : R) (hq : IsUnit q) : N q * kop (A₂ q) = q • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · linear_combination (-(ri q)^2) * e
  · ring
  · ring
  · linear_combination (-(ri q)) * e
  · ring
  · linear_combination (-1) * e

theorem A₁_mul_N (q : R) (hq : IsUnit q) : kop (A₁ q) * N q = q • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · linear_combination (-(ri q)) * e
  · linear_combination (-1) * e
  · ring
  · linear_combination (-1) * e

theorem A₂_mul_N (q : R) (hq : IsUnit q) : kop (A₂ q) * N q = q • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · linear_combination (-(ri q)^2) * e
  · linear_combination (-(ri q)) * e
  · linear_combination (-1) * e
  · ring
  · ring

theorem N_mul_A₁Inv (q : R) (hq : IsUnit q) : N q * kop (A₁Inv q) = (ri q) • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₁Inv, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · ring
  · linear_combination (-(ri q)) * e
  · ring
  · ring
  · linear_combination (-1) * e
  · linear_combination (-1) * e

theorem N_mul_A₂Inv (q : R) (hq : IsUnit q) : N q * kop (A₂Inv q) = (ri q) • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, A₂Inv, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · linear_combination (-(ri q)^2) * e
  · ring
  · linear_combination (-(ri q)) * e
  · ring
  · linear_combination (-1) * e
  · ring

theorem N_mul_N (q : R) (hq : IsUnit q) : N q * N q = ((ri q) ^ 3 + (ri q) + q) • N q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · linear_combination (-(ri q)^2) * e
  · linear_combination (-(ri q)) * e
  · ring
  · linear_combination (-(ri q)) * e
  · linear_combination (-1) * e
  · ring
  · ring
  · ring
  · linear_combination (-(ri q)^2 - 1) * e

theorem trace_N (q : R) : LinearMap.trace R _ (N q) = (ri q) ^ 3 + (ri q) + q := by
  simp [N, trace_eq_sum, ent_kop, Fin.sum_univ_three] <;> ring

/-- `B₁ = A₂` and `B₂ = A₁` entrywise. -/
theorem B₁_eq_A₂ (q : R) : kop (B₁ q) = kop (A₂ q) := rfl
theorem B₂_eq_A₁ (q : R) : kop (B₂ q) = kop (A₁ q) := rfl

/-- `P(q)` commutes with `N` (the trivial-summand operator is the same on both weight spaces). -/
theorem P_mul_N (q : R) (hq : IsUnit q) : kop (P q) * N q = N q * kop (P q) := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [P, N, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  · ring
  · ring
  · ring
  · ring
  · linear_combination (1) * e
  · linear_combination (-1) * e

/-! ## T1. The commutant of `{A₁, A₂}` is `span{1, M}` -/

theorem M_comm_A₁ (q : R) (hq : IsUnit q) : M q * kop (A₁ q) = kop (A₁ q) * M q := by
  rw [M_eq_N_sub, sub_mul, mul_sub, N_mul_A₁ q hq, A₁_mul_N q hq,
    smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

theorem M_comm_A₂ (q : R) (hq : IsUnit q) : M q * kop (A₂ q) = kop (A₂ q) * M q := by
  rw [M_eq_N_sub, sub_mul, mul_sub, N_mul_A₂ q hq, A₂_mul_N q hq,
    smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

theorem span_comm (q : R) (a b : R) (X : Module.End R (Fin 3 → R))
    (hX : M q * X = X * M q) :
    (a • (1 : Module.End R (Fin 3 → R)) + b • M q) * X =
      X * (a • (1 : Module.End R (Fin 3 → R)) + b • M q) := by
  rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm,
    mul_smul_comm, one_mul, mul_one, hX]

/-- **T1.** `O` commutes with `kop (A₁ q)` and `kop (A₂ q)` iff `O ∈ span{1, M q}`. -/
theorem commutant_A_iff (q : R) (hq : IsUnit q) (O : Module.End R (Fin 3 → R)) :
    (O * kop (A₁ q) = kop (A₁ q) * O ∧ O * kop (A₂ q) = kop (A₂ q) * O) ↔
      ∃ a b : R, O = a • (1 : Module.End R (Fin 3 → R)) + b • M q := by
  constructor
  · rintro ⟨h1, h2⟩
    have hqi : q * (ri q) = 1 := Ring.mul_inverse_cancel q hq
    have k11 : ent O 1 2 - ent O 2 1 = 0 := by
      have e := congrArg (fun X => ent X 1 1) h1
      simp [A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have k01 : ent O 0 2 - q * ent O 0 1 = 0 := by
      have e := congrArg (fun X => ent X 0 1) h1
      simp [A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have k10 : q * ent O 1 0 - ent O 2 0 = 0 := by
      have e := congrArg (fun X => ent X 1 0) h1
      simp [A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have k12 : ent O 1 1 + (q - (ri q)) * ent O 1 2 - ent O 2 2 = 0 := by
      have e := congrArg (fun X => ent X 1 2) h1
      simp [A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have l00 : ent O 0 1 - ent O 1 0 = 0 := by
      have e := congrArg (fun X => ent X 0 0) h2
      simp [A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have l02 : q * ent O 0 2 - ent O 1 2 = 0 := by
      have e := congrArg (fun X => ent X 0 2) h2
      simp [A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    have l01 : ent O 0 0 + (q - (ri q)) * ent O 0 1 - ent O 1 1 = 0 := by
      have e := congrArg (fun X => ent X 0 1) h2
      simp [A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three] at e
      first | linear_combination e | linear_combination -e
    refine ⟨ent O 2 2, ent O 2 1, ?_⟩
    refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination (-q + (ri q) ^ 3) * k11 + (1 - (ri q) ^ 2) * k01 + k12 +
        ((ri q) ^ 3 - (ri q)) * l02 + l01 + (-ent O 0 1 * (ri q) - ent O 0 2 * (ri q) ^ 2 + ent O 0 2) * hqi
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination ((ri q) ^ 2) * k11 + (-(ri q)) * k01 + ((ri q) ^ 2) * l02 +
        (-ent O 0 1 - ent O 0 2 * (ri q)) * hqi
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination (ri q) * k11 + (ri q) * l02 + (-ent O 0 2) * hqi
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination ((ri q) ^ 2) * k11 + (-(ri q)) * k01 - l00 +
        ((ri q) ^ 2) * l02 + (-ent O 0 1 - ent O 0 2 * (ri q)) * hqi
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination (-q + (ri q)) * k11 + k12
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination k11
    · simp [M, ent_add, ent_smul, ent_one, ent_kop] <;> linear_combination (ri q) * k11 - k01 - k10 - q * l00 + (ri q) * l02 +
        (-ent O 0 2) * hqi
    · simp [M, ent_add, ent_smul, ent_one, ent_kop]
    · simp [M, ent_add, ent_smul, ent_one, ent_kop]
  · rintro ⟨a, b, rfl⟩
    exact ⟨span_comm q a b _ (M_comm_A₁ q hq), span_comm q a b _ (M_comm_A₂ q hq)⟩

/-- **T1 (neutron).** The commutant of `{B₁, B₂}` on `(1,2)` is the same `span{1, M q}`. -/
theorem commutant_B_iff (q : R) (hq : IsUnit q) (O : Module.End R (Fin 3 → R)) :
    (O * kop (B₁ q) = kop (B₁ q) * O ∧ O * kop (B₂ q) = kop (B₂ q) * O) ↔
      ∃ a b : R, O = a • (1 : Module.End R (Fin 3 → R)) + b • M q := by
  rw [B₁_eq_A₂, B₂_eq_A₁, and_comm]
  exact commutant_A_iff q hq O

/-- Coordinates in `span{1, M q}` are unique. -/
theorem coords_unique (q : R) (a b a' b' : R)
    (h : a • (1 : Module.End R (Fin 3 → R)) + b • M q = a' • 1 + b' • M q) :
    a = a' ∧ b = b' := by
  have h22 := congrArg (fun X => ent X 2 2) h
  have h21 := congrArg (fun X => ent X 2 1) h
  simp [M, ent_add, ent_smul, ent_one, ent_kop] at h22 h21
  exact ⟨h22, h21⟩

/-! ## T2. The adjacent insertion `Q₁₂ + Q₂₃` is not braid-covariant -/

theorem QAdjp_comm_A₁_defect (q : R) :
    ent (((kop (Q12p (R := R)) + kop (Q23p (R := R))) * kop (A₁ q) - kop (A₁ q) * (kop (Q12p (R := R)) + kop (Q23p (R := R))) : Module.End R (Fin 3 → R))) 1 2 =
      (-6 : R) := by
  simp [Q12p, Q23p, A₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  ring

/-- **T2.** `Q₁₂ + Q₂₃` on `(2,1)` does not commute with `σ₁`. -/
theorem QAdjp_not_comm_A₁ [Nontrivial R] (q : R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (kop (Q12p (R := R)) + kop (Q23p (R := R))) * kop (A₁ q) ≠ kop (A₁ q) * (kop (Q12p (R := R)) + kop (Q23p (R := R))) := by
  intro h
  have e := QAdjp_comm_A₁_defect q
  rw [sub_eq_zero.mpr h, ent_zero] at e
  have h6 : (6 : R) ≠ 0 := by rw [show (6 : R) = 2 * 3 by norm_num]; exact (h2.mul h3).ne_zero
  exact (neg_ne_zero.mpr h6) e.symm

theorem QAdjp_comm_A₂_defect (q : R) :
    ent (((kop (Q12p (R := R)) + kop (Q23p (R := R))) * kop (A₂ q) - kop (A₂ q) * (kop (Q12p (R := R)) + kop (Q23p (R := R))) : Module.End R (Fin 3 → R))) 0 1 =
      (6 : R) := by
  simp [Q12p, Q23p, A₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  ring

/-- **T2.** `Q₁₂ + Q₂₃` on `(2,1)` does not commute with `σ₂`. -/
theorem QAdjp_not_comm_A₂ [Nontrivial R] (q : R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    (kop (Q12p (R := R)) + kop (Q23p (R := R))) * kop (A₂ q) ≠ kop (A₂ q) * (kop (Q12p (R := R)) + kop (Q23p (R := R))) := by
  intro h
  have e := QAdjp_comm_A₂_defect q
  rw [sub_eq_zero.mpr h, ent_zero] at e
  have h6 : (6 : R) ≠ 0 := by rw [show (6 : R) = 2 * 3 by norm_num]; exact (h2.mul h3).ne_zero
  exact h6 e.symm

theorem QAdjn_comm_B₁_defect (q : R) :
    ent (((kop (Q12n (R := R)) + kop (Q23n (R := R))) * kop (B₁ q) - kop (B₁ q) * (kop (Q12n (R := R)) + kop (Q23n (R := R))) : Module.End R (Fin 3 → R))) 0 1 =
      (3 : R) := by
  simp [Q12n, Q23n, B₁, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  ring

/-- **T2 (neutron).** `Q₁₂ + Q₂₃` on `(1,2)` does not commute with `σ₁`. -/
theorem QAdjn_not_comm_B₁ (q : R) (h3 : (3 : R) ≠ 0) :
    (kop (Q12n (R := R)) + kop (Q23n (R := R))) * kop (B₁ q) ≠ kop (B₁ q) * (kop (Q12n (R := R)) + kop (Q23n (R := R))) := by
  intro h
  have e := QAdjn_comm_B₁_defect q
  rw [sub_eq_zero.mpr h, ent_zero] at e
  exact h3 e.symm

theorem QAdjn_comm_B₂_defect (q : R) :
    ent (((kop (Q12n (R := R)) + kop (Q23n (R := R))) * kop (B₂ q) - kop (B₂ q) * (kop (Q12n (R := R)) + kop (Q23n (R := R))) : Module.End R (Fin 3 → R))) 1 2 =
      (-3 : R) := by
  simp [Q12n, Q23n, B₂, ent_mul, ent_kop, ent_smul, ent_one, ent_add, ent_sub, Fin.sum_univ_three]
  ring

/-- **T2 (neutron).** `Q₁₂ + Q₂₃` on `(1,2)` does not commute with `σ₂`. -/
theorem QAdjn_not_comm_B₂ (q : R) (h3 : (3 : R) ≠ 0) :
    (kop (Q12n (R := R)) + kop (Q23n (R := R))) * kop (B₂ q) ≠ kop (B₂ q) * (kop (Q12n (R := R)) + kop (Q23n (R := R))) := by
  intro h
  have e := QAdjn_comm_B₂_defect q
  rw [sub_eq_zero.mpr h, ent_zero] at e
  exact (neg_ne_zero.mpr h3) e.symm

/-- **T2, commutant form.** `Q₁₂ + Q₂₃` on `(2,1)` is not in `span{1, M q}`. -/
theorem QAdjp_not_mem_span [Nontrivial R] (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    ¬ ∃ a b : R, (kop (Q12p (R := R)) + kop (Q23p (R := R)) : Module.End R (Fin 3 → R)) = a • 1 + b • M q := by
  intro h
  exact QAdjp_not_comm_A₁ q h2 h3 ((commutant_A_iff q hq _).mpr h).1

/-! ## T3. The adjacent proton signal is minus the dropped pair -/

theorem QAdjp_eq_neg_Q13p : (kop (Q12p (R := R)) + kop (Q23p (R := R)) : Module.End R (Fin 3 → R)) = -kop (Q13p (R := R)) := by
  have h := congrArg LinearMap.toMatrixAlgEquiv'.symm (QPairP_eq_sum (R := R))
  rw [QPairP, map_add, map_add, map_zero] at h
  rw [kop_eq_symm, kop_eq_symm, kop_eq_symm]
  exact eq_neg_of_add_eq_zero_left h

/-- **T3.** For every operator `X` (every braid word, with or without inverse letters),
`tr((Q₁₂ + Q₂₃) X) = -tr(Q₁₃ X)` on `(2,1)`. -/
theorem trace_QAdjp_eq_neg_Q13p (X : Module.End R (Fin 3 → R)) :
    LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * X) = -LinearMap.trace R _ (kop (Q13p (R := R)) * X) := by
  rw [QAdjp_eq_neg_Q13p, show -kop (Q13p (R := R)) * X = -(kop (Q13p (R := R)) * X) from
    LinearMap.ext fun v => by simp, map_neg]

theorem trace_QAdjp_word_eq_neg_Q13p (q : R) (w : List Bool) :
    LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * word (kop (A₁ q)) (kop (A₂ q)) w) = -LinearMap.trace R _ (kop (Q13p (R := R)) * word (kop (A₁ q)) (kop (A₂ q)) w) :=
  trace_QAdjp_eq_neg_Q13p _

theorem trace_QAdjp_borromeanV3_eq_neg_Q13p (q : R) :
    LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * kop (borromeanV3A q)) = -LinearMap.trace R _ (kop (Q13p (R := R)) * kop (borromeanV3A q)) :=
  trace_QAdjp_eq_neg_Q13p _

/-- **T3 (neutron).** `tr((Q₁₂ + Q₂₃) X) = -3 tr X - tr(Q₁₃ X)` on `(1,2)` (ninth-units;
`-(1/3) tr X` in charge units). -/
theorem trace_QAdjn_eq (X : Module.End R (Fin 3 → R)) :
    LinearMap.trace R _ ((kop (Q12n (R := R)) + kop (Q23n (R := R))) * X) = (-3 : R) * LinearMap.trace R _ X - LinearMap.trace R _ (kop (Q13n (R := R)) * X) := by
  have h := congrArg LinearMap.toMatrixAlgEquiv'.symm (QPairN_eq_sum (R := R))
  rw [map_add, map_add] at h
  have h' : (kop (Q12n (R := R)) + kop (Q23n (R := R)) : Module.End R (Fin 3 → R)) =
      kop (QPairN (R := R)) - kop (Q13n (R := R)) := by
    rw [kop_eq_symm, kop_eq_symm, kop_eq_symm, kop_eq_symm]; exact eq_sub_of_add_eq h
  rw [h', kopQPairN, sub_mul, map_sub, smul_mul_assoc, one_mul,
    map_smul, smul_eq_mul]

/-! ## T4. What a braid-covariant insertion can produce -/

theorem N_mul_word_gen (q : R) (X Y : Module.End R (Fin 3 → R))
    (hX : N q * X = q • N q) (hY : N q * Y = q • N q) (w : List Bool) :
    N q * word X Y w = q ^ w.length • N q := by
  induction w with
  | nil => simp [word]
  | cons b w ih =>
    simp only [word, List.length_cons]
    rw [← mul_assoc]
    cases b
    · simp only [Bool.false_eq_true, if_false]
      rw [hY, smul_mul_assoc, ih, smul_smul, pow_succ, mul_comm]
    · simp only [if_true]
      rw [hX, smul_mul_assoc, ih, smul_smul, pow_succ, mul_comm]

theorem trace_N_word (q : R) (hq : IsUnit q) (w : List Bool) :
    LinearMap.trace R _ (N q * word (kop (A₁ q)) (kop (A₂ q)) w) = q ^ w.length * LinearMap.trace R _ (N q) := by
  rw [N_mul_word_gen q _ _ (N_mul_A₁ q hq) (N_mul_A₂ q hq), map_smul, smul_eq_mul]

theorem trace_N_wordB (q : R) (hq : IsUnit q) (w : List Bool) :
    LinearMap.trace R _ (N q * word (kop (B₁ q)) (kop (B₂ q)) w) = q ^ w.length * LinearMap.trace R _ (N q) := by
  rw [B₁_eq_A₂, B₂_eq_A₁, N_mul_word_gen q _ _ (N_mul_A₂ q hq) (N_mul_A₁ q hq),
    map_smul, smul_eq_mul]

/-- `N V = N` for the Borromean letter `V = σ₁ σ₂⁻¹`, hence `N V³ = N`. -/
theorem N_mul_borromeanV3A (q : R) (hq : IsUnit q) : N q * kop (borromeanV3A q) = N q := by
  have hV : N q * kop (borromeanVA q) = N q := by
    rw [kop_eq_symm (borromeanVA q), borromeanVA, _root_.map_mul, ← kop_eq_symm, ← kop_eq_symm,
      ← mul_assoc, N_mul_A₁ q hq, smul_mul_assoc, N_mul_A₂Inv q hq,
      smul_smul, Ring.mul_inverse_cancel q hq, one_smul]
  rw [kop_eq_symm (borromeanV3A q), borromeanV3A, _root_.map_mul, _root_.map_mul,
    ← kop_eq_symm, ← mul_assoc, ← mul_assoc, hV, hV, hV]

/-- **T4.** Every braid-covariant insertion `O` contributes `a · tr X + b · tr(M X)`. -/
theorem covariant_trace (q : R) (hq : IsUnit q) (O : Module.End R (Fin 3 → R))
    (h1 : O * kop (A₁ q) = kop (A₁ q) * O) (h2 : O * kop (A₂ q) = kop (A₂ q) * O) :
    ∃ a b : R, ∀ X : Module.End R (Fin 3 → R),
      LinearMap.trace R _ (O * X) = a * LinearMap.trace R _ X + b * LinearMap.trace R _ (M q * X) := by
  obtain ⟨a, b, rfl⟩ := (commutant_A_iff q hq O).mp ⟨h1, h2⟩
  refine ⟨a, b, fun X => ?_⟩
  rw [add_mul, map_add, smul_mul_assoc, smul_mul_assoc, one_mul,
    map_smul, map_smul, smul_eq_mul, smul_eq_mul]

/-- **T4, positive words.** A covariant insertion gives `a · tr(w) + b · q^{|w|} · tr N`. -/
theorem covariant_trace_word (q : R) (hq : IsUnit q) (O : Module.End R (Fin 3 → R))
    (h1 : O * kop (A₁ q) = kop (A₁ q) * O) (h2 : O * kop (A₂ q) = kop (A₂ q) * O) :
    ∃ a b : R, ∀ w : List Bool,
      LinearMap.trace R _ (O * word (kop (A₁ q)) (kop (A₂ q)) w) =
        a * LinearMap.trace R _ (word (kop (A₁ q)) (kop (A₂ q)) w) + b * (q ^ w.length * LinearMap.trace R _ (N q)) := by
  obtain ⟨a, b, rfl⟩ := (commutant_A_iff q hq O).mp ⟨h1, h2⟩
  refine ⟨a - b * q, b, fun w => ?_⟩
  rw [M_eq_N_sub, ← trace_N_word q hq w]
  simp only [add_mul, sub_mul, smul_mul_assoc, one_mul,
    map_add, map_sub, map_smul, smul_eq_mul, smul_sub]
  ring

/-- **T4, Borromean.** A covariant insertion gives `a · tr(V³) + b · tr N` on `V³`. -/
theorem covariant_trace_borromeanV3 (q : R) (hq : IsUnit q) (O : Module.End R (Fin 3 → R))
    (h1 : O * kop (A₁ q) = kop (A₁ q) * O) (h2 : O * kop (A₂ q) = kop (A₂ q) * O) :
    ∃ a b : R, LinearMap.trace R _ (O * kop (borromeanV3A q)) = a * LinearMap.trace R _ (kop (borromeanV3A q)) + b * LinearMap.trace R _ (N q) := by
  obtain ⟨a, b, rfl⟩ := (commutant_A_iff q hq O).mp ⟨h1, h2⟩
  refine ⟨a - b * q, b, ?_⟩
  rw [M_eq_N_sub]
  simp only [add_mul, sub_mul, smul_mul_assoc, one_mul,
    map_add, map_sub, map_smul, smul_eq_mul, smul_sub,
    N_mul_borromeanV3A q hq]
  ring

/-- **T4, `n − p`.** For covariant insertions `O_p` (on `(2,1)`) and `O_n` (on `(1,2)`), the
`n − p` trace difference depends on the positive word only through `tr(w)` and `q^{|w|}`. -/
theorem covariant_trace_diff_word (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (Op On : Module.End R (Fin 3 → R))
    (hp1 : Op * kop (A₁ q) = kop (A₁ q) * Op) (hp2 : Op * kop (A₂ q) = kop (A₂ q) * Op)
    (hn1 : On * kop (B₁ q) = kop (B₁ q) * On) (hn2 : On * kop (B₂ q) = kop (B₂ q) * On) :
    ∃ α β : R, ∀ w : List Bool,
      LinearMap.trace R _ (On * word (kop (B₁ q)) (kop (B₂ q)) w) - LinearMap.trace R _ (Op * word (kop (A₁ q)) (kop (A₂ q)) w) =
        α * LinearMap.trace R _ (word (kop (A₁ q)) (kop (A₂ q)) w) + β * q ^ w.length := by
  obtain ⟨ap, bp, rfl⟩ := (commutant_A_iff q hq Op).mp ⟨hp1, hp2⟩
  obtain ⟨an, bn, rfl⟩ := (commutant_B_iff q hq On).mp ⟨hn1, hn2⟩
  refine ⟨(an - bn * q) - (ap - bp * q), (bn - bp) * LinearMap.trace R _ (N q), fun w => ?_⟩
  rw [M_eq_N_sub]
  simp only [add_mul, sub_mul, smul_mul_assoc, one_mul,
    map_add, map_sub, map_smul, smul_eq_mul, smul_sub]
  rw [trace_N_word q hq w, trace_N_wordB q hq w, ← trace_word_eq_kop q hq hq2 w]
  ring

/-! ## T5. Isotypic idempotents and the trace-preserving expectation onto the commutant -/

/-- The central idempotent of the trivial summand `(3)`. -/
noncomputable def P3 (q : R) : Module.End R (Fin 3 → R) := (q ^ 3 * ri (q ^ 4 + q ^ 2 + 1)) • N q

/-- The central idempotent of the `(2,1)` summand. -/
noncomputable def P21 (q : R) : Module.End R (Fin 3 → R) := 1 - P3 q

section Idempotents

variable (q : R) (hq : IsUnit q) (hs : IsUnit (q ^ 4 + q ^ 2 + 1))
include hq hs

/-- The normalising coefficient of `P3`: `(q⁻³ + q⁻¹ + q) · q³ / (q⁴ + q² + 1) = 1`. -/
theorem P3_coeff : (ri q ^ 3 + ri q + q) * (q ^ 3 * ri (q ^ 4 + q ^ 2 + 1)) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have f := Ring.mul_inverse_cancel _ hs
  linear_combination
    (ri (q ^ 4 + q ^ 2 + 1) * ((ri q) ^ 2 * q ^ 2 + ri q * q + 1 + q ^ 2)) * e + f

theorem P3_mul_P3 : P3 q * P3 q = P3 q := by
  rw [P3, smul_mul_assoc, mul_smul_comm, N_mul_N q hq, smul_smul, smul_smul]
  congr 1
  linear_combination (q ^ 3 * ri (q ^ 4 + q ^ 2 + 1)) * P3_coeff q hq hs

theorem P3_mul_P21 : P3 q * P21 q = 0 := by
  rw [P21, mul_sub, mul_one, P3_mul_P3 q hq hs, sub_self]

theorem P21_mul_P3 : P21 q * P3 q = 0 := by
  rw [P21, sub_mul, one_mul, P3_mul_P3 q hq hs, sub_self]

theorem P21_mul_P21 : P21 q * P21 q = P21 q := by
  rw [P21, sub_mul, one_mul, mul_sub, mul_one,
    P3_mul_P3 q hq hs, sub_self, sub_zero]

theorem trace_P3 : LinearMap.trace R _ (P3 q) = 1 := by
  rw [P3, map_smul, trace_N, smul_eq_mul]
  linear_combination P3_coeff q hq hs

theorem trace_P21 : LinearMap.trace R _ (P21 q) = 2 := by
  rw [P21, map_sub, trace_P3 q hq hs, trace_eq_sum]
  simp [ent_one]
  norm_num

end Idempotents

theorem P3_add_P21 (q : R) : P3 q + P21 q = 1 := by
  rw [P21]; abel

theorem P3_comm_A₁ (q : R) (hq : IsUnit q) : P3 q * kop (A₁ q) = kop (A₁ q) * P3 q := by
  rw [P3, smul_mul_assoc, mul_smul_comm, N_mul_A₁ q hq, A₁_mul_N q hq]

theorem P3_comm_A₂ (q : R) (hq : IsUnit q) : P3 q * kop (A₂ q) = kop (A₂ q) * P3 q := by
  rw [P3, smul_mul_assoc, mul_smul_comm, N_mul_A₂ q hq, A₂_mul_N q hq]

theorem P21_comm_A₁ (q : R) (hq : IsUnit q) : P21 q * kop (A₁ q) = kop (A₁ q) * P21 q := by
  rw [P21, sub_mul, mul_sub, one_mul, mul_one, P3_comm_A₁ q hq]

theorem P21_comm_A₂ (q : R) (hq : IsUnit q) : P21 q * kop (A₂ q) = kop (A₂ q) * P21 q := by
  rw [P21, sub_mul, mul_sub, one_mul, mul_one, P3_comm_A₂ q hq]

/-- The trace-preserving expectation onto the commutant:
`E(Q) = tr(Q P_(3))/tr(P_(3)) • P_(3) + tr(Q P_(2,1))/tr(P_(2,1)) • P_(2,1)`. -/
noncomputable def E (q : R) (Q : Module.End R (Fin 3 → R)) : Module.End R (Fin 3 → R) :=
  LinearMap.trace R _ (Q * P3 q) • P3 q + (LinearMap.trace R _ (Q * P21 q) * ri 2) • P21 q

theorem E_comm_A₁ (q : R) (hq : IsUnit q) (Q : Module.End R (Fin 3 → R)) :
    E q Q * kop (A₁ q) = kop (A₁ q) * E q Q := by
  rw [E, add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm,
    mul_smul_comm, P3_comm_A₁ q hq, P21_comm_A₁ q hq]

theorem E_comm_A₂ (q : R) (hq : IsUnit q) (Q : Module.End R (Fin 3 → R)) :
    E q Q * kop (A₂ q) = kop (A₂ q) * E q Q := by
  rw [E, add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm,
    mul_smul_comm, P3_comm_A₂ q hq, P21_comm_A₂ q hq]

/-- **T5.** `E(Q)` lies in the commutant `span{1, M q}`. -/
theorem E_mem_span (q : R) (hq : IsUnit q) (Q : Module.End R (Fin 3 → R)) :
    ∃ a b : R, E q Q = a • (1 : Module.End R (Fin 3 → R)) + b • M q :=
  (commutant_A_iff q hq _).mp ⟨E_comm_A₁ q hq Q, E_comm_A₂ q hq Q⟩

section Expectation

variable (q : R) (hq : IsUnit q) (hs : IsUnit (q ^ 4 + q ^ 2 + 1)) (h2 : IsUnit (2 : R))
include hq hs h2

/-- **T5.** `E` preserves the trace. -/
theorem trace_E (Q : Module.End R (Fin 3 → R)) : LinearMap.trace R _ (E q Q) = LinearMap.trace R _ Q := by
  have hsum : LinearMap.trace R _ (Q * P3 q) + LinearMap.trace R _ (Q * P21 q) = LinearMap.trace R _ Q := by
    rw [← map_add, ← mul_add, P3_add_P21, mul_one]
  rw [E, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
    trace_P3 q hq hs, trace_P21 q hq hs]
  rw [← hsum]
  linear_combination LinearMap.trace R _ (Q * P21 q) * Ring.inverse_mul_cancel (2 : R) h2

theorem trace_E_mul_P3 (Q : Module.End R (Fin 3 → R)) :
    LinearMap.trace R _ (E q Q * P3 q) = LinearMap.trace R _ (Q * P3 q) := by
  rw [E, add_mul, smul_mul_assoc, smul_mul_assoc, P3_mul_P3 q hq hs,
    P21_mul_P3 q hq hs, smul_zero, add_zero, map_smul, trace_P3 q hq hs,
    smul_eq_mul, mul_one]

theorem trace_E_mul_P21 (Q : Module.End R (Fin 3 → R)) :
    LinearMap.trace R _ (E q Q * P21 q) = LinearMap.trace R _ (Q * P21 q) := by
  rw [E, add_mul, smul_mul_assoc, smul_mul_assoc, P3_mul_P21 q hq hs,
    P21_mul_P21 q hq hs, smul_zero, zero_add, map_smul, trace_P21 q hq hs,
    smul_eq_mul]
  linear_combination LinearMap.trace R _ (Q * P21 q) * Ring.inverse_mul_cancel (2 : R) h2

/-- **T5.** `E` is idempotent. -/
theorem E_idem (Q : Module.End R (Fin 3 → R)) : E q (E q Q) = E q Q := by
  conv_lhs => rw [E, trace_E_mul_P3 q hq hs h2, trace_E_mul_P21 q hq hs h2]
  rfl

/-- **T5.** `E` fixes scalars. -/
theorem E_smul_one (c : R) : E q (c • (1 : Module.End R (Fin 3 → R))) = c • 1 := by
  rw [E, smul_mul_assoc, one_mul, smul_mul_assoc, one_mul,
    map_smul, map_smul, trace_P3 q hq hs, trace_P21 q hq hs,
    smul_eq_mul, smul_eq_mul, mul_one, mul_assoc, Ring.mul_inverse_cancel _ h2, mul_one,
    ← smul_add, P3_add_P21]

/-- **T5.** `E` fixes `N`, hence (with `E_smul_one`) every covariant insertion. -/
theorem E_N : E q (N q) = N q := by
  have hN : N q = ((ri q) ^ 3 + (ri q) + q) • P3 q := by
    rw [P3, smul_smul]
    rw [P3_coeff q hq hs, one_smul]
  rw [E, hN, smul_mul_assoc, smul_mul_assoc, P3_mul_P3 q hq hs,
    P3_mul_P21 q hq hs, smul_zero, map_zero, zero_mul, zero_smul, add_zero,
    map_smul, trace_P3 q hq hs, smul_eq_mul, mul_one]

theorem E_add (Q Q' : Module.End R (Fin 3 → R)) : E q (Q + Q') = E q Q + E q Q' := by
  simp only [E, map_add, add_smul, add_mul]
  abel

theorem E_smul (c : R) (Q : Module.End R (Fin 3 → R)) : E q (c • Q) = c • E q Q := by
  simp only [E, smul_mul_assoc, map_smul, smul_eq_mul, smul_add, smul_smul,
    mul_assoc]

/-- **T5.** `E` restricts to the identity on the commutant. -/
theorem E_of_comm (O : Module.End R (Fin 3 → R))
    (h1 : O * kop (A₁ q) = kop (A₁ q) * O) (h2' : O * kop (A₂ q) = kop (A₂ q) * O) : E q O = O := by
  obtain ⟨a, b, rfl⟩ := (commutant_A_iff q hq O).mp ⟨h1, h2'⟩
  have hO : a • (1 : Module.End R (Fin 3 → R)) + b • M q = (a - b * q) • 1 + b • N q := by
    rw [M_eq_N_sub]; module
  rw [hO, E_add q hq hs h2, E_smul_one q hq hs h2, E_smul q hq hs h2, E_N q hq hs h2]

/-! ## T6. The permutation-complete pairwise insertion has zero `M`-coefficient -/

/-- **T6.** On `(2,1)`: `E(Q_pair) = 0`. -/
theorem E_QPairP : E q (kop (QPairP (R := R)) : Module.End R (Fin 3 → R)) = 0 := by
  rw [kopQPairP, E]; simp

/-- **T6.** On `(1,2)`: `E(Q_pair) = (-3) • 1` (ninth-units; `-1/3` in charge units). -/
theorem E_QPairN : E q (kop (QPairN (R := R)) : Module.End R (Fin 3 → R)) = (-3 : R) • 1 := by
  rw [kopQPairN, E_smul_one q hq hs h2]

/-- **T6.** In the coordinates of `span{1, M q}` the derived covariant pairwise Coulomb term has
`M`-coefficient exactly `0` on both weight spaces, and these coordinates are unique. -/
theorem E_QPair_Mcoeff_zero (a b : R) :
    (E q (kop (QPairP (R := R)) : Module.End R (Fin 3 → R)) = a • 1 + b • M q → a = 0 ∧ b = 0) ∧
    (E q (kop (QPairN (R := R)) : Module.End R (Fin 3 → R)) = a • 1 + b • M q → a = -3 ∧ b = 0) := by
  constructor
  · intro h
    rw [E_QPairP q hq hs h2] at h
    have := coords_unique q 0 0 a b (by rw [zero_smul, zero_smul, add_zero]; exact h)
    exact ⟨this.1.symm, this.2.symm⟩
  · intro h
    rw [E_QPairN q hq hs h2] at h
    have := coords_unique q (-3) 0 a b (by rw [zero_smul, add_zero]; exact h)
    exact ⟨this.1.symm, this.2.symm⟩

/-- **T6.** The derived two-term splitting with the projected permutation-complete Coulomb
term: `(q⁻¹ - q - 3 c_em) · tr(w)` on every positive word `w` (`c_em` per ninth-unit). -/
theorem trace_twoTerm_E_QPair_diff_word (c_em : R) (hq2 : IsUnit (q ^ 2 + 1)) (w : List Bool) :
    LinearMap.trace R _ ((kop (Kn q) + c_em • E q (kop (QPairN (R := R)))) * word (kop (B₁ q)) (kop (B₂ q)) w) -
      LinearMap.trace R _ ((kop (Kp q) + c_em • E q (kop (QPairP (R := R)))) * word (kop (A₁ q)) (kop (A₂ q)) w) =
      ((ri q) - q - 3 * c_em) * LinearMap.trace R _ (word (kop (A₁ q)) (kop (A₂ q)) w) := by
  rw [E_QPairN q hq hs h2, E_QPairP q hq hs h2, kopKn, kopKp]
  simp only [add_mul, smul_mul_assoc, one_mul, smul_zero, add_zero, map_add, map_smul,
    smul_eq_mul]
  rw [← trace_word_eq_kop q hq hq2 w]
  ring

end Expectation

/-! ## T6, contrast: the pair subset `Q₁₂ + Q₂₃` has a nonzero `M`-coefficient -/

theorem trace_QAdjp_P3 (q : R) (hq : IsUnit q) :
    LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P3 q) = 2 * (q ^ 2 - 1) ^ 2 * ri (q ^ 4 + q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [Q12p, Q23p, P3, N, trace_eq_sum, ent_mul, ent_add, ent_smul, ent_kop, Fin.sum_univ_three]
  linear_combination (2*(ri (q ^ 4 + q ^ 2 + 1))*((ri q) ^ 2*q ^ 2 + (ri q)*q - 2*q ^ 2 + 1)) * e

/-- `E(Q₁₂ + Q₂₃)` on `(2,1)`, in the coordinates of `span{1, M q}`. -/
theorem trace_QAdjp_zero : LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R)) : Module.End R (Fin 3 → R))) = 0 := by
  rw [map_add, trace_kop, trace_kop]
  have h1 := trace_Q12p_zero (R := R)
  have h2 := trace_Q23p_zero (R := R)
  exact (congrArg₂ (· + ·) h1 h2).trans (add_zero 0)

theorem E_QAdjp_eq (q : R) (hq : IsUnit q) (hs : IsUnit (q ^ 4 + q ^ 2 + 1))
    (h2 : IsUnit (2 : R)) :
    E q (kop (Q12p (R := R)) + kop (Q23p (R := R))) =
      ((q - 1) ^ 3 * (q + 1) ^ 3 * (2 * q ^ 2 + 1) * ri ((q ^ 4 + q ^ 2 + 1) ^ 2)) • 1 +
      (3 * q ^ 3 * (q ^ 2 - 1) ^ 2 * ri ((q ^ 4 + q ^ 2 + 1) ^ 2)) • M q := by
  have hP21 : LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P21 q) = -LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P3 q) := by
    rw [P21, mul_sub, mul_one, map_sub, trace_QAdjp_zero, zero_sub]
  have key : E q (kop (Q12p (R := R)) + kop (Q23p (R := R))) =
      (-(LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P3 q) * ri 2)) • (1 : Module.End R (Fin 3 → R)) +
      (LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P3 q) * (q ^ 3 * ri (q ^ 4 + q ^ 2 + 1)) +
        LinearMap.trace R _ ((kop (Q12p (R := R)) + kop (Q23p (R := R))) * P3 q) * ri 2 * (q ^ 3 * ri (q ^ 4 + q ^ 2 + 1))) • N q := by
    rw [E, hP21, P21, P3]; module
  have hrhs : ∀ α β : R, α • (1 : Module.End R (Fin 3 → R)) + β • M q =
      (α - β * q) • 1 + β • N q := by
    intro α β; rw [M_eq_N_sub]; module
  have e := Ring.mul_inverse_cancel q hq
  have f := Ring.mul_inverse_cancel _ hs
  have g := Ring.mul_inverse_cancel _ h2
  rw [key, hrhs, trace_QAdjp_P3 q hq, ← Ring.inverse_pow]
  congr 2
  · linear_combination (q ^ 4*(ri (q ^ 4 + q ^ 2 + 1)) - 2*q ^ 2*(ri (q ^ 4 + q ^ 2 + 1)) - 2*(ri 2) + (ri (q ^ 4 + q ^ 2 + 1)) + 1) * f + (3*q ^ 2*(ri (q ^ 4 + q ^ 2 + 1)) - 1) * g
  · linear_combination (-q*(ri (q ^ 4 + q ^ 2 + 1))*(q ^ 2 + 1)*(2*(ri 2) - 1)) * e + ((2*(ri 2) - 1)*((ri q) + q ^ 3*(ri (q ^ 4 + q ^ 2 + 1)) - 3*q*(ri (q ^ 4 + q ^ 2 + 1)))) * f +
      (-(ri q)*(ri (q ^ 4 + q ^ 2 + 1)) + (ri q) + 3*q ^ 3*(ri (q ^ 4 + q ^ 2 + 1)) ^ 2 + 3*q*(ri (q ^ 4 + q ^ 2 + 1)) ^ 2 - 4*q*(ri (q ^ 4 + q ^ 2 + 1))) * g

end QOU.BraidsAndKnots.NucleonQEDCovariance
