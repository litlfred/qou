import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Trace
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# QOU.EightfoldWay.HyperchargeUniqueness — hypercharge is unique up to scale on `V ⊕ W*`

Track C1 of session epic `qou-x08k`, uniqueness half.  Take the two fundamentals of the
flavoured definition (`def:flavoured-quantum-observable-universe`): `V` with `Λ²V ≅ 𝟙` and
`W` with `Λ³W ≅ 𝟙`, and the split bundle `F = V ⊕ W*` of the flavour-charges remark.  The two
volume forms give one on `F`, `Λ⁵F ≅ Λ²V ⊗ Λ³W* ≅ 𝟙`, so infinitesimal symmetries of `F`
are **traceless**.

* `hypercharge_unique` — a traceless operator on `F` commuting with `𝔰𝔩(V)` and `𝔰𝔩(W*)`
  (their split `ℚ`-forms, given by raising and lowering operators) is a multiple of
  `Y = diag(3, 3, -2, -2, -2)`.
* `hypercharge_ratio` — hence on `F` the hypercharges satisfy `y₃ = -⅔ y₂`.

So the extended axioms leave room for exactly one abelian generator commuting with both
gauge factors.  Its **scale** is not fixed here, and the identification of `F` with a
fermion multiplet is the flavour-charges remark's, not this file's.  This is a consequence
of the postulated `W`, not a derivation of hypercharge from knot data; the
crossing-invariant route of `conj:sm-hypercharge-invariant` is a separate, open question.

Base `ℚ`; exact certificate by Gaussian elimination; no empirical input.
-/

namespace QOU.EightfoldWay.HyperchargeUniqueness

open Finset

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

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

end Kernel


/-- The raising operator of 𝔰𝔩(V) on `F = V ⊕ W*`. -/
def E₂ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The lowering operator of 𝔰𝔩(V) on `F = V ⊕ W*`. -/
def F₂ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(1 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The first raising operator of 𝔰𝔩(W*) on `F = V ⊕ W*`. -/
def E₃₁ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The first lowering operator of 𝔰𝔩(W*) on `F = V ⊕ W*`. -/
def F₃₁ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The second raising operator of 𝔰𝔩(W*) on `F = V ⊕ W*`. -/
def E₃₂ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)]]

/-- The second lowering operator of 𝔰𝔩(W*) on `F = V ⊕ W*`. -/
def F₃₂ : Module.End ℚ (Fin 5 → ℚ) :=
  kop ![![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ), (0 : ℚ)], ![(0 : ℚ), (0 : ℚ), (0 : ℚ), (1 : ℚ), (0 : ℚ)]]

/-- The hypercharge generator `Y = diag(3, 3, -2, -2, -2)` on `F = V ⊕ W*`. -/
def Ydiag : Module.End ℚ (Fin 5 → ℚ) :=
  kop fun i j => if i = j then ![3, 3, -2, -2, -2] i else 0

set_option linter.unusedSimpArgs false in
set_option linter.unreachableTactic false in
set_option linter.unnecessarySeqFocus false in
set_option maxHeartbeats 4000000 in
/-- **Hypercharge is unique up to scale.**  A traceless operator on `V ⊕ W*` commuting with
`𝔰𝔩(V)` and `𝔰𝔩(W*)` is `(-X₄₄/2) • Y`. -/
theorem hypercharge_unique (X : Module.End ℚ (Fin 5 → ℚ))
    (he2 : X * E₂ = E₂ * X)
    (hf2 : X * F₂ = F₂ * X)
    (he3a : X * E₃₁ = E₃₁ * X)
    (hf3a : X * F₃₁ = F₃₁ * X)
    (he3b : X * E₃₂ = E₃₂ * X)
    (_hf3b : X * F₃₂ = F₃₂ * X)
    (htr : LinearMap.trace ℚ _ X = 0) :
    X = (-(ent X 4 4) / 2) • Ydiag := by
  rw [trace_eq_sum, Fin.sum_univ_five] at htr
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (1/2) * (congrArg (fun T => ent T 0 1) he2) + (-1/2) * (congrArg (fun T => ent T 2 3) he3a) + -(congrArg (fun T => ent T 3 4) he3b) + (1/2) * (htr)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 0 0) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 1 2) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 1 3) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 1 4) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 0 0) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (-1/2) * (congrArg (fun T => ent T 0 1) he2) + (-1/2) * (congrArg (fun T => ent T 2 3) he3a) + -(congrArg (fun T => ent T 3 4) he3b) + (1/2) * (htr)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 0 2) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 0 3) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 0 4) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 2 1) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 2 0) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 2 3) he3a) + (congrArg (fun T => ent T 3 4) he3b)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 2 2) hf3a)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 3 4) hf3a)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 3 1) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 3 0) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 2 2) he3a)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 3 4) he3b)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      -(congrArg (fun T => ent T 2 4) he3a)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 4 1) he2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 4 0) hf2)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 4 3) he3a)
  · linear_combination (norm := (simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_five, E₂, F₂, E₃₁, F₃₁, E₃₂, F₃₂, Ydiag] <;> ring1))
      (congrArg (fun T => ent T 4 2) hf3a)
  · simp [ent_smul, ent_kop, Ydiag]

/-- **The hypercharge ratio.**  The `V`-eigenvalue and `W*`-eigenvalue of `Y` satisfy
`y₃ = -⅔ y₂`; with `Y` unique up to scale, so does every admissible hypercharge. -/
theorem hypercharge_ratio : ent Ydiag 2 2 = -(2 / 3) * ent Ydiag 0 0 := by
  simp [ent_kop, Ydiag]

theorem Ydiag_trace : LinearMap.trace ℚ _ Ydiag = 0 := by
  rw [trace_eq_sum]; simp [ent_kop, Ydiag, Fin.sum_univ_five]; norm_num

end QOU.EightfoldWay.HyperchargeUniqueness
