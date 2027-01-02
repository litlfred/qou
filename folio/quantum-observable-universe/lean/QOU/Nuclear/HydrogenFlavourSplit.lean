import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Ruled flavour split on the four-strand hydrogen element: left placement keeps `q⁻²`

Level-2 Jimbo braiding `Ř` on `(C²)^{⊗4}` (`Ř e₀₀ = q e₀₀`, `Ř e₀₁ = e₁₀`,
`Ř e₁₀ = e₀₁ + h e₁₀`, `Ř e₁₁ = q e₁₁`, `h = q − q⁻¹`; bit `0` is the `K = q` vector, the
up strand). `Ř` keeps the number `z` of zeros, so a braid word is block diagonal; this file
uses the blocks `z = 1, 2, 3` (`blk z`, basis = the bit strings with `z` zeros in
lexicographic order). Inverse letters are `σ − h` (Hecke relation).

**The ruled functional** (`FlavourWeightSplit`, `NeutronHeavierSign`):
`E_c(W) = Tr(K^{⊗4} Π_c W)/[2]⁴`, `K = diag(q, q⁻¹)`. With the nucleon on strands `0–2`,
`Π_p` keeps states with two zeros there and `Π_n` states with one. `tp`, `tn` below are
`[2]⁴ · E_p`, `[2]⁴ · E_n`, written out on the blocks (weight `q^{2z−4}`); the blocks
`z = 0, 4` do not meet either sector.

**Elements** (product in list order, as in
`computations/probes/np_splitting/np_hydrogen_flavour_split_probe.py`):
* `wL = (σ₀σ₁⁻¹)³ · (σ₂σ₁σ₀σ₀σ₁σ₂)⁻¹` — the γγ core with the electron capture on strand 3;
* `wAL = (σ₀σ₁⁻¹)³ · σ₂⁻²` — the adjacent capture;
* `wR = (σ₂σ₁⁻¹)³ · (σ₀σ₁σ₂σ₂σ₁σ₀)⁻¹` — the strand reflection of `wL`, nucleon on strands `1–3`.

**Results (generic field, `q ≠ 0`, `q² + 1 ≠ 0`).**
* `left_ratio`: for **every** four-strand braid word, with the nucleon on strands `0–2`,
  `tn = q⁻² · tp`, the same ratio as on the bare core `V³` (`FlavourWeightSplit`). Proof: two
  explicit intertwiners `P32 : blk 3 → blk 2`, `P21 : blk 2 → blk 1` commute with every letter,
  and the functional `tn − q⁻²tp` is `Σ_z tr(M_z W_z)` with `M = (P21N21, P32N32 − N21P21,
  −N32P32)`, which cancels by cyclicity. So the electron strand on the right never changes the
  ratio, whatever the capture word.
* Closed forms `wL_tp`, `wAL_tp`, and `wL_eps` for the ruled split `ε = (tp − tn)/[2]⁴`.
* Right placement (nucleon on `1–3`): the ratio fails for the mirrored capture `wR`, with an
  explicit defect of order `h²` (`wR_defect`).

This is exact algebra; no numerical value enters. Which placement is the hydrogen element is
not derived here (audit `2026-11-21-neutron-heavier-sign.md` §20).
-/

namespace QOU.QBeta.HydrogenFlavourSplit

noncomputable section

variable {R : Type*} [CommRing R]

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
  rw [LinearMap.toMatrix'_apply, ent]; try rw [hs]

end Kernel

/-- The trace of an operator on `Fin n → R`. -/
noncomputable def trace {n : ℕ} (X : Module.End R (Fin n → R)) : R :=
  LinearMap.trace R (Fin n → R) X

theorem trace_sub {n : ℕ} (X Y : Module.End R (Fin n → R)) : trace (X - Y) = trace X - trace Y :=
  map_sub _ X Y

theorem trace_neg {n : ℕ} (X : Module.End R (Fin n → R)) : trace (-X) = -trace X :=
  map_neg _ X

/-- The diagonal operator with entries `d`. -/
def kdiag {n : ℕ} (d : Fin n → R) : Module.End R (Fin n → R) :=
  kop fun i j => if i = j then d i else 0


set_option linter.unusedVariables false

/-- A letter: strand index and `true` for an inverse crossing. -/
abbrev Letter := Fin 3 × Bool

def g1_0 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(0), (1), (0), (0)], ![(1), ((q^2 - 1) * Ring.inverse q), (0), (0)], ![(0), (0), (q), (0)], ![(0), (0), (0), (q)]]

def g1_0i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1 - q^2) * Ring.inverse q), (1), (0), (0)], ![(1), (0), (0), (0)], ![(0), (0), ((1) * Ring.inverse q), (0)], ![(0), (0), (0), ((1) * Ring.inverse q)]]

def g1_1 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(q), (0), (0), (0)], ![(0), (0), (1), (0)], ![(0), (1), ((q^2 - 1) * Ring.inverse q), (0)], ![(0), (0), (0), (q)]]

def g1_1i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0)], ![(0), ((1 - q^2) * Ring.inverse q), (1), (0)], ![(0), (1), (0), (0)], ![(0), (0), (0), ((1) * Ring.inverse q)]]

def g1_2 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(q), (0), (0), (0)], ![(0), (q), (0), (0)], ![(0), (0), (0), (1)], ![(0), (0), (1), ((q^2 - 1) * Ring.inverse q)]]

def g1_2i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0)], ![(0), ((1) * Ring.inverse q), (0), (0)], ![(0), (0), ((1 - q^2) * Ring.inverse q), (1)], ![(0), (0), (1), (0)]]

def gl1 (q : R) : Letter → Module.End R (Fin 4 → R)
  | (0, false) => g1_0 q | (1, false) => g1_1 q | (2, false) => g1_2 q
  | (0, true) => g1_0i q | (1, true) => g1_1i q | (2, true) => g1_2i q

/-- A braid word on block `z = 1` (product in list order). -/
def word1 (q : R) : List Letter → Module.End R (Fin 4 → R)
  | [] => 1
  | l :: w => gl1 q l * word1 q w

theorem word1_mulVec_cons (q : R) (l : Letter) (w : List Letter) (v : Fin 4 → R) :
    (word1 q (l :: w)) v = (gl1 q l) ((word1 q w) v) := rfl

theorem word1_nil (q : R) : word1 q [] = 1 := rfl

def g2_0 (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![(q), (0), (0), (0), (0), (0)], ![(0), (0), (0), (1), (0), (0)], ![(0), (0), (0), (0), (1), (0)], ![(0), (1), (0), ((q^2 - 1) * Ring.inverse q), (0), (0)], ![(0), (0), (1), (0), ((q^2 - 1) * Ring.inverse q), (0)], ![(0), (0), (0), (0), (0), (q)]]

def g2_0i (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0), (0), (0)], ![(0), ((1 - q^2) * Ring.inverse q), (0), (1), (0), (0)], ![(0), (0), ((1 - q^2) * Ring.inverse q), (0), (1), (0)], ![(0), (1), (0), (0), (0), (0)], ![(0), (0), (1), (0), (0), (0)], ![(0), (0), (0), (0), (0), ((1) * Ring.inverse q)]]

def g2_1 (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![(0), (1), (0), (0), (0), (0)], ![(1), ((q^2 - 1) * Ring.inverse q), (0), (0), (0), (0)], ![(0), (0), (q), (0), (0), (0)], ![(0), (0), (0), (q), (0), (0)], ![(0), (0), (0), (0), (0), (1)], ![(0), (0), (0), (0), (1), ((q^2 - 1) * Ring.inverse q)]]

def g2_1i (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![((1 - q^2) * Ring.inverse q), (1), (0), (0), (0), (0)], ![(1), (0), (0), (0), (0), (0)], ![(0), (0), ((1) * Ring.inverse q), (0), (0), (0)], ![(0), (0), (0), ((1) * Ring.inverse q), (0), (0)], ![(0), (0), (0), (0), ((1 - q^2) * Ring.inverse q), (1)], ![(0), (0), (0), (0), (1), (0)]]

def g2_2 (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![(q), (0), (0), (0), (0), (0)], ![(0), (0), (1), (0), (0), (0)], ![(0), (1), ((q^2 - 1) * Ring.inverse q), (0), (0), (0)], ![(0), (0), (0), (0), (1), (0)], ![(0), (0), (0), (1), ((q^2 - 1) * Ring.inverse q), (0)], ![(0), (0), (0), (0), (0), (q)]]

def g2_2i (q : R) : Module.End R (Fin 6 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0), (0), (0)], ![(0), ((1 - q^2) * Ring.inverse q), (1), (0), (0), (0)], ![(0), (1), (0), (0), (0), (0)], ![(0), (0), (0), ((1 - q^2) * Ring.inverse q), (1), (0)], ![(0), (0), (0), (1), (0), (0)], ![(0), (0), (0), (0), (0), ((1) * Ring.inverse q)]]

def gl2 (q : R) : Letter → Module.End R (Fin 6 → R)
  | (0, false) => g2_0 q | (1, false) => g2_1 q | (2, false) => g2_2 q
  | (0, true) => g2_0i q | (1, true) => g2_1i q | (2, true) => g2_2i q

/-- A braid word on block `z = 2` (product in list order). -/
def word2 (q : R) : List Letter → Module.End R (Fin 6 → R)
  | [] => 1
  | l :: w => gl2 q l * word2 q w

theorem word2_mulVec_cons (q : R) (l : Letter) (w : List Letter) (v : Fin 6 → R) :
    (word2 q (l :: w)) v = (gl2 q l) ((word2 q w) v) := rfl

theorem word2_nil (q : R) : word2 q [] = 1 := rfl

def g3_0 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(q), (0), (0), (0)], ![(0), (q), (0), (0)], ![(0), (0), (0), (1)], ![(0), (0), (1), ((q^2 - 1) * Ring.inverse q)]]

def g3_0i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0)], ![(0), ((1) * Ring.inverse q), (0), (0)], ![(0), (0), ((1 - q^2) * Ring.inverse q), (1)], ![(0), (0), (1), (0)]]

def g3_1 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(q), (0), (0), (0)], ![(0), (0), (1), (0)], ![(0), (1), ((q^2 - 1) * Ring.inverse q), (0)], ![(0), (0), (0), (q)]]

def g3_1i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1) * Ring.inverse q), (0), (0), (0)], ![(0), ((1 - q^2) * Ring.inverse q), (1), (0)], ![(0), (1), (0), (0)], ![(0), (0), (0), ((1) * Ring.inverse q)]]

def g3_2 (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![(0), (1), (0), (0)], ![(1), ((q^2 - 1) * Ring.inverse q), (0), (0)], ![(0), (0), (q), (0)], ![(0), (0), (0), (q)]]

def g3_2i (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![((1 - q^2) * Ring.inverse q), (1), (0), (0)], ![(1), (0), (0), (0)], ![(0), (0), ((1) * Ring.inverse q), (0)], ![(0), (0), (0), ((1) * Ring.inverse q)]]

def gl3 (q : R) : Letter → Module.End R (Fin 4 → R)
  | (0, false) => g3_0 q | (1, false) => g3_1 q | (2, false) => g3_2 q
  | (0, true) => g3_0i q | (1, true) => g3_1i q | (2, true) => g3_2i q

/-- A braid word on block `z = 3` (product in list order). -/
def word3 (q : R) : List Letter → Module.End R (Fin 4 → R)
  | [] => 1
  | l :: w => gl3 q l * word3 q w

theorem word3_mulVec_cons (q : R) (l : Letter) (w : List Letter) (v : Fin 4 → R) :
    (word3 q (l :: w)) v = (gl3 q l) ((word3 q w) v) := rfl

theorem word3_nil (q : R) : word3 q [] = 1 := rfl

theorem entry_eq_mulVec_single {n : ℕ} (M : Module.End R (Fin n → R)) (i j : Fin n) :
    ent M i j = M (Pi.single j 1) i := rfl

set_option hygiene false in
macro "stepTac" : tactic => `(tactic| (have hq_inv := Ring.mul_inverse_cancel q hq; ext i; fin_cases i <;>
  simp [g1_0, g1_0i, g1_1, g1_1i, g1_2, g1_2i, g2_0, g2_0i, g2_1, g2_1i, g2_2, g2_2i, g3_0, g3_0i, g3_1, g3_1i, g3_2, g3_2i, kop_apply,
    Fin.sum_univ_four, Fin.sum_univ_six, Pi.single_apply] <;> (try ring) <;> (try grind)))

def wL : List Letter :=
  [(0, false), (1, true), (0, false), (1, true), (0, false), (1, true), (2, true), (1, true), (0, true), (0, true), (1, true), (2, true)]

def wAL : List Letter :=
  [(0, false), (1, true), (0, false), (1, true), (0, false), (1, true), (2, true), (2, true)]

def wR : List Letter :=
  [(2, false), (1, true), (2, false), (1, true), (2, false), (1, true), (0, true), (1, true), (2, true), (2, true), (1, true), (0, true)]

/-- `[2]⁴ · E_p` with the nucleon on strands 0–2, on blocks `z = 1, 2, 3`. -/
def tpL (q : R) (W1 W3 : Module.End R (Fin 4 → R)) (W2 : Module.End R (Fin 6 → R)) : R :=
  (1) * ent W2 0 0 + (1) * ent W2 1 1 + (1) * ent W2 3 3 + (q^2) * ent W3 1 1 + (q^2) * ent W3 2 2 + (q^2) * ent W3 3 3

/-- `[2]⁴ · E_n` with the nucleon on strands 0–2, on blocks `z = 1, 2, 3`. -/
def tnL (q : R) (W1 W3 : Module.End R (Fin 4 → R)) (W2 : Module.End R (Fin 6 → R)) : R :=
  ((1) * Ring.inverse q ^ 2) * ent W1 0 0 + ((1) * Ring.inverse q ^ 2) * ent W1 1 1 + ((1) * Ring.inverse q ^ 2) * ent W1 2 2 + (1) * ent W2 2 2 + (1) * ent W2 4 4 + (1) * ent W2 5 5

/-- `[2]⁴ · E_p` with the nucleon on strands 1–3, on blocks `z = 1, 2, 3`. -/
def tpR (q : R) (W1 W3 : Module.End R (Fin 4 → R)) (W2 : Module.End R (Fin 6 → R)) : R :=
  (1) * ent W2 3 3 + (1) * ent W2 4 4 + (1) * ent W2 5 5 + (q^2) * ent W3 0 0 + (q^2) * ent W3 1 1 + (q^2) * ent W3 2 2

/-- `[2]⁴ · E_n` with the nucleon on strands 1–3, on blocks `z = 1, 2, 3`. -/
def tnR (q : R) (W1 W3 : Module.End R (Fin 4 → R)) (W2 : Module.End R (Fin 6 → R)) : R :=
  ((1) * Ring.inverse q ^ 2) * ent W1 1 1 + ((1) * Ring.inverse q ^ 2) * ent W1 2 2 + ((1) * Ring.inverse q ^ 2) * ent W1 3 3 + (1) * ent W2 0 0 + (1) * ent W2 1 1 + (1) * ent W2 2 2

/-! ### Intertwiners and the universal left ratio -/

def P32 (q : R) : ((Fin 4 → R) →ₗ[R] (Fin 6 → R)) :=
  kop ![![((1) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2), (0), (0)], ![((1) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q ^ 2), (0)], ![(0), ((1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)], ![((1) * Ring.inverse q), (0), (0), ((1) * Ring.inverse q ^ 2)], ![(0), ((1) * Ring.inverse q), (0), ((1) * Ring.inverse q)], ![(0), (0), ((1) * Ring.inverse q), (1)]]

def P21 (q : R) : ((Fin 6 → R) →ₗ[R] (Fin 4 → R)) :=
  kop ![![((1) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0), (0), (0)], ![((1) * Ring.inverse q ^ 2), (0), (0), ((1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)], ![(0), ((1) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q), (0), ((1) * Ring.inverse q)], ![(0), (0), ((1) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q), (1)]]

def N32 (q : R) : ((Fin 6 → R) →ₗ[R] (Fin 4 → R)) :=
  kop ![![(0), (0), (0), (0), (0), (0)], ![(0), (0), ((q^2) * Ring.inverse (q^2 + 1)), (0), ((q^3) * Ring.inverse (q^2 + 1)), ((-q^2) * Ring.inverse (q^2 + 1))], ![(0), (0), ((q^3) * Ring.inverse (q^2 + 1)), (0), ((-q^2) * Ring.inverse (q^2 + 1)), ((q) * Ring.inverse (q^2 + 1))], ![(0), (0), ((-q^2) * Ring.inverse (q^2 + 1)), (0), ((q) * Ring.inverse (q^2 + 1)), ((q^2) * Ring.inverse (q^2 + 1))]]

def N21 (q : R) : ((Fin 4 → R) →ₗ[R] (Fin 6 → R)) :=
  kop ![![((q) * Ring.inverse (q^2 + 1)), ((q^2) * Ring.inverse (q^2 + 1)), ((-q) * Ring.inverse (q^2 + 1)), (0)], ![((q^2) * Ring.inverse (q^2 + 1)), ((-q) * Ring.inverse (q^2 + 1)), ((1) * Ring.inverse (q^2 + 1)), (0)], ![(0), (0), (0), (0)], ![((-q) * Ring.inverse (q^2 + 1)), ((1) * Ring.inverse (q^2 + 1)), ((q) * Ring.inverse (q^2 + 1)), (0)], ![(0), (0), (0), (0)], ![(0), (0), (0), (0)]]

def M1 (q : R) : Module.End R (Fin 4 → R) :=
  kdiag ![((1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q ^ 2), (0)]

def M2 (q : R) : Module.End R (Fin 6 → R) :=
  kdiag ![((-1) * Ring.inverse q ^ 2), ((-1) * Ring.inverse q ^ 2), (1), ((-1) * Ring.inverse q ^ 2), (1), (1)]

def M3 (q : R) : Module.End R (Fin 4 → R) :=
  kdiag ![(0), (-1), (-1), (-1)]

set_option hygiene false in
macro "matTac" : tactic => `(tactic| (have hq_inv := Ring.mul_inverse_cancel q hq; (try have h2_inv := Ring.mul_inverse_cancel (q ^ 2 + 1) h2); refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
  simp [g1_0, g1_0i, g1_1, g1_1i, g1_2, g1_2i, g2_0, g2_0i, g2_1, g2_1i, g2_2, g2_2i, g3_0, g3_0i, g3_1, g3_1i, g3_2, g3_2i, P32, P21, N32, N21, M1, M2, M3, kdiag, ent_comp, ent_mul, ent_kop, ent_sub, ent_neg, ent_one,
    Fin.sum_univ_four, Fin.sum_univ_six] <;> (try ring) <;> (try grind)))

theorem P32_g0 (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_0 q = g2_0 q ∘ₗ P32 q := by matTac

theorem P32_g0i (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_0i q = g2_0i q ∘ₗ P32 q := by matTac

theorem P32_g1 (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_1 q = g2_1 q ∘ₗ P32 q := by matTac

theorem P32_g1i (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_1i q = g2_1i q ∘ₗ P32 q := by matTac

theorem P32_g2 (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_2 q = g2_2 q ∘ₗ P32 q := by matTac

theorem P32_g2i (q : R) (hq : IsUnit q) : P32 q ∘ₗ g3_2i q = g2_2i q ∘ₗ P32 q := by matTac


theorem P32_letter (q : R) (hq : IsUnit q) (l : Letter) : P32 q ∘ₗ gl3 q l = gl2 q l ∘ₗ P32 q := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;> simp only [gl3, gl2] <;>
    first
    | exact P32_g0 q hq | exact P32_g1 q hq | exact P32_g2 q hq
    | exact P32_g0i q hq | exact P32_g1i q hq | exact P32_g2i q hq

theorem P32_word (q : R) (hq : IsUnit q) (w : List Letter) :
    P32 q ∘ₗ word3 q w = word2 q w ∘ₗ P32 q := by
  induction w with
  | nil => exact LinearMap.ext fun v => rfl
  | cons l w ih =>
    change P32 q ∘ₗ (gl3 q l ∘ₗ word3 q w) = (gl2 q l ∘ₗ word2 q w) ∘ₗ P32 q
    rw [← LinearMap.comp_assoc, P32_letter q hq l, LinearMap.comp_assoc, ih, LinearMap.comp_assoc]

theorem P21_g0 (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_0 q = g1_0 q ∘ₗ P21 q := by matTac

theorem P21_g0i (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_0i q = g1_0i q ∘ₗ P21 q := by matTac

theorem P21_g1 (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_1 q = g1_1 q ∘ₗ P21 q := by matTac

theorem P21_g1i (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_1i q = g1_1i q ∘ₗ P21 q := by matTac

theorem P21_g2 (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_2 q = g1_2 q ∘ₗ P21 q := by matTac

theorem P21_g2i (q : R) (hq : IsUnit q) : P21 q ∘ₗ g2_2i q = g1_2i q ∘ₗ P21 q := by matTac


theorem P21_letter (q : R) (hq : IsUnit q) (l : Letter) : P21 q ∘ₗ gl2 q l = gl1 q l ∘ₗ P21 q := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;> simp only [gl2, gl1] <;>
    first
    | exact P21_g0 q hq | exact P21_g1 q hq | exact P21_g2 q hq
    | exact P21_g0i q hq | exact P21_g1i q hq | exact P21_g2i q hq

theorem P21_word (q : R) (hq : IsUnit q) (w : List Letter) :
    P21 q ∘ₗ word2 q w = word1 q w ∘ₗ P21 q := by
  induction w with
  | nil => exact LinearMap.ext fun v => rfl
  | cons l w ih =>
    change P21 q ∘ₗ (gl2 q l ∘ₗ word2 q w) = (gl1 q l ∘ₗ word1 q w) ∘ₗ P21 q
    rw [← LinearMap.comp_assoc, P21_letter q hq l, LinearMap.comp_assoc, ih, LinearMap.comp_assoc]


set_option maxHeartbeats 4000000 in
theorem M1_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) : M1 q = P21 q ∘ₗ N21 q := by matTac
set_option maxHeartbeats 4000000 in
theorem M2_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    M2 q = P32 q ∘ₗ N32 q - N21 q ∘ₗ P21 q := by matTac
set_option maxHeartbeats 4000000 in
theorem M3_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) : M3 q = -(N32 q ∘ₗ P32 q) := by matTac

/-- `tn − q⁻² tp` is a sum of weighted block traces. -/
theorem phi_eq_traces (q : R) (hq : IsUnit q) (W1 W3 : Module.End R (Fin 4 → R))
    (W2 : Module.End R (Fin 6 → R)) :
    tnL q W1 W3 W2 - Ring.inverse q ^ 2 * tpL q W1 W3 W2
      = trace (M1 q * W1) + trace (M2 q * W2) + trace (M3 q * W3) := by
  simp only [tnL, tpL, M1, M2, M3, trace, trace_eq_sum, ent_mul, kdiag, ent_kop,
    Fin.sum_univ_four, Fin.sum_univ_six]
  simp
  linear_combination (-(q * Ring.inverse q + 1) * ((ent W3 1 1) + (ent W3 2 2) + (ent W3 3 3))) *
    (Ring.mul_inverse_cancel q hq)

/-- **Left placement keeps the ratio, for every word.** With the nucleon on strands `0–2`
and the ruled functional, `E_n = q⁻² · E_p` for every braid word on four strands. -/
theorem left_ratio (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (w : List Letter) :
    tnL q (word1 q w) (word3 q w) (word2 q w)
      = Ring.inverse q ^ 2 * tpL q (word1 q w) (word3 q w) (word2 q w) := by
  have key := phi_eq_traces q hq (word1 q w) (word3 q w) (word2 q w)
  have i21 := P21_word q hq w
  have i32 := P32_word q hq w
  have t1 : trace ((P21 q ∘ₗ N21 q) * word1 q w) = trace ((N21 q ∘ₗ P21 q) * word2 q w) := by
    simp only [trace, Module.End.mul_eq_comp, LinearMap.comp_assoc]
    rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc, ← i21, ← LinearMap.comp_assoc,
      LinearMap.trace_comp_comm']
  have t2 : trace ((P32 q ∘ₗ N32 q) * word2 q w) = trace ((N32 q ∘ₗ P32 q) * word3 q w) := by
    simp only [trace, Module.End.mul_eq_comp, LinearMap.comp_assoc]
    rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc, ← i32, ← LinearMap.comp_assoc,
      LinearMap.trace_comp_comm']
  have t3 : trace (-(N32 q ∘ₗ P32 q) * word3 q w) = -trace ((N32 q ∘ₗ P32 q) * word3 q w) := by
    simp only [trace, Module.End.mul_eq_comp, LinearMap.neg_comp, map_neg]
  rw [M1_eq q hq h2, M2_eq q hq h2, M3_eq q hq h2, sub_mul, trace_sub, t3, t1, t2] at key
  linear_combination key

@[simp] def wL_2_0_v0 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q), (0), (0), (0), (0), (0)]

theorem wL_2_0_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 0 1) = wL_2_0_v0 q := by
  stepTac

@[simp] def wL_2_0_v1 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0), (0), (0), (0)]

theorem wL_2_0_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_0_v0 q) = wL_2_0_v1 q := by
  stepTac

@[simp] def wL_2_0_v2 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q), (0), (0)]

theorem wL_2_0_s2 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_0_v1 q) = wL_2_0_v2 q := by
  stepTac

@[simp] def wL_2_0_v3 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0), (0)]

theorem wL_2_0_s3 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_0_v2 q) = wL_2_0_v3 q := by
  stepTac

@[simp] def wL_2_0_v4 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1 - q^2) * Ring.inverse q ^ 3), (0), (0)]

theorem wL_2_0_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_0_v3 q) = wL_2_0_v4 q := by
  stepTac

@[simp] def wL_2_0_v5 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0)]

theorem wL_2_0_s5 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wL_2_0_v4 q) = wL_2_0_v5 q := by
  stepTac

@[simp] def wL_2_0_v6 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 7), ((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wL_2_0_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_0_v5 q) = wL_2_0_v6 q := by
  stepTac

@[simp] def wL_2_0_v7 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wL_2_0_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_0_v6 q) = wL_2_0_v7 q := by
  stepTac

@[simp] def wL_2_0_v8 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 7), ((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3)]

theorem wL_2_0_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_0_v7 q) = wL_2_0_v8 q := by
  stepTac

@[simp] def wL_2_0_v9 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2)]

theorem wL_2_0_s9 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_0_v8 q) = wL_2_0_v9 q := by
  stepTac

@[simp] def wL_2_0_v10 (q : R) : Fin 6 → R := ![((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 7), ((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 5), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wL_2_0_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_0_v9 q) = wL_2_0_v10 q := by
  stepTac

@[simp] def wL_2_0_v11 (q : R) : Fin 6 → R := ![((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 6), ((q^12 - 4*q^10 + 9*q^8 - 12*q^6 + 9*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^12 - 5*q^10 + 10*q^8 - 12*q^6 + 9*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 7), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wL_2_0_s11 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_0_v10 q) = wL_2_0_v11 q := by
  stepTac

theorem wL_2_0_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wL) 0 0 = ((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 6) := by
  rw [entry_eq_mulVec_single (word2 q wL) 0 0]
  simp only [wL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wL_2_0_s0 q hq, wL_2_0_s1 q hq, wL_2_0_s2 q hq, wL_2_0_s3 q hq, wL_2_0_s4 q hq, wL_2_0_s5 q hq, wL_2_0_s6 q hq, wL_2_0_s7 q hq, wL_2_0_s8 q hq, wL_2_0_s9 q hq, wL_2_0_s10 q hq, wL_2_0_s11 q hq]
  simp [wL_2_0_v11]

@[simp] def wL_2_1_v0 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q), (1), (0), (0), (0)]

theorem wL_2_1_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 1 1) = wL_2_1_v0 q := by
  stepTac

@[simp] def wL_2_1_v1 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q), (0), ((1) * Ring.inverse q), (0), (0), (0)]

theorem wL_2_1_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_1_v0 q) = wL_2_1_v1 q := by
  stepTac

@[simp] def wL_2_1_v2 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q), (0)]

theorem wL_2_1_s2 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_1_v1 q) = wL_2_1_v2 q := by
  stepTac

@[simp] def wL_2_1_v3 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wL_2_1_s3 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_1_v2 q) = wL_2_1_v3 q := by
  stepTac

@[simp] def wL_2_1_v4 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((q^4 - q^2 + 1) * Ring.inverse q ^ 4), (0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wL_2_1_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_1_v3 q) = wL_2_1_v4 q := by
  stepTac

@[simp] def wL_2_1_v5 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wL_2_1_s5 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wL_2_1_v4 q) = wL_2_1_v5 q := by
  stepTac

@[simp] def wL_2_1_v6 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0)]

theorem wL_2_1_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_1_v5 q) = wL_2_1_v6 q := by
  stepTac

@[simp] def wL_2_1_v7 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wL_2_1_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_1_v6 q) = wL_2_1_v7 q := by
  stepTac

@[simp] def wL_2_1_v8 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wL_2_1_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_1_v7 q) = wL_2_1_v8 q := by
  stepTac

@[simp] def wL_2_1_v9 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wL_2_1_s9 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_1_v8 q) = wL_2_1_v9 q := by
  stepTac

@[simp] def wL_2_1_v10 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2)]

theorem wL_2_1_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_1_v9 q) = wL_2_1_v10 q := by
  stepTac

@[simp] def wL_2_1_v11 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q)]

theorem wL_2_1_s11 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_1_v10 q) = wL_2_1_v11 q := by
  stepTac

theorem wL_2_1_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wL) 1 1 = ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word2 q wL) 1 1]
  simp only [wL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wL_2_1_s0 q hq, wL_2_1_s1 q hq, wL_2_1_s2 q hq, wL_2_1_s3 q hq, wL_2_1_s4 q hq, wL_2_1_s5 q hq, wL_2_1_s6 q hq, wL_2_1_s7 q hq, wL_2_1_s8 q hq, wL_2_1_s9 q hq, wL_2_1_s10 q hq, wL_2_1_s11 q hq]
  simp [wL_2_1_v11]

@[simp] def wL_2_3_v0 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1 - q^2) * Ring.inverse q), (1), (0)]

theorem wL_2_3_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 3 1) = wL_2_3_v0 q := by
  stepTac

@[simp] def wL_2_3_v1 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1 - q^2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (1)]

theorem wL_2_3_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_3_v0 q) = wL_2_3_v1 q := by
  stepTac

@[simp] def wL_2_3_v2 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (0), (0), ((1) * Ring.inverse q)]

theorem wL_2_3_s2 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_3_v1 q) = wL_2_3_v2 q := by
  stepTac

@[simp] def wL_2_3_v3 (q : R) : Fin 6 → R := ![(0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), ((1) * Ring.inverse q ^ 2)]

theorem wL_2_3_s3 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wL_2_3_v2 q) = wL_2_3_v3 q := by
  stepTac

@[simp] def wL_2_3_v4 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), (0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wL_2_3_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_3_v3 q) = wL_2_3_v4 q := by
  stepTac

@[simp] def wL_2_3_v5 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), (0), ((q^6 - q^4 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wL_2_3_s5 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wL_2_3_v4 q) = wL_2_3_v5 q := by
  stepTac

@[simp] def wL_2_3_v6 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), (0), ((q^6 - q^4 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wL_2_3_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_3_v5 q) = wL_2_3_v6 q := by
  stepTac

@[simp] def wL_2_3_v7 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^6 - q^4 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wL_2_3_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_3_v6 q) = wL_2_3_v7 q := by
  stepTac

@[simp] def wL_2_3_v8 (q : R) : Fin 6 → R := ![((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 5), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wL_2_3_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_3_v7 q) = wL_2_3_v8 q := by
  stepTac

@[simp] def wL_2_3_v9 (q : R) : Fin 6 → R := ![((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wL_2_3_s9 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_3_v8 q) = wL_2_3_v9 q := by
  stepTac

@[simp] def wL_2_3_v10 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 9), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7)]

theorem wL_2_3_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wL_2_3_v9 q) = wL_2_3_v10 q := by
  stepTac

@[simp] def wL_2_3_v11 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 6), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 9), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^12 - 4*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10), ((q^10 - 5*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 9), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6)]

theorem wL_2_3_s11 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wL_2_3_v10 q) = wL_2_3_v11 q := by
  stepTac

theorem wL_2_3_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wL) 3 3 = ((q^12 - 4*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10) := by
  rw [entry_eq_mulVec_single (word2 q wL) 3 3]
  simp only [wL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wL_2_3_s0 q hq, wL_2_3_s1 q hq, wL_2_3_s2 q hq, wL_2_3_s3 q hq, wL_2_3_s4 q hq, wL_2_3_s5 q hq, wL_2_3_s6 q hq, wL_2_3_s7 q hq, wL_2_3_s8 q hq, wL_2_3_s9 q hq, wL_2_3_s10 q hq, wL_2_3_s11 q hq]
  simp [wL_2_3_v11]

@[simp] def wL_3_1_v0 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem wL_3_1_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 1 1) = wL_3_1_v0 q := by
  stepTac

@[simp] def wL_3_1_v1 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q), (0), (0), (0)]

theorem wL_3_1_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_1_v0 q) = wL_3_1_v1 q := by
  stepTac

@[simp] def wL_3_1_v2 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wL_3_1_s2 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_1_v1 q) = wL_3_1_v2 q := by
  stepTac

@[simp] def wL_3_1_v3 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 3), (0), (0), (0)]

theorem wL_3_1_s3 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_1_v2 q) = wL_3_1_v3 q := by
  stepTac

@[simp] def wL_3_1_v4 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 4), (0), (0), (0)]

theorem wL_3_1_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_1_v3 q) = wL_3_1_v4 q := by
  stepTac

@[simp] def wL_3_1_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0), (0)]

theorem wL_3_1_s5 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wL_3_1_v4 q) = wL_3_1_v5 q := by
  stepTac

@[simp] def wL_3_1_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0)]

theorem wL_3_1_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_1_v5 q) = wL_3_1_v6 q := by
  stepTac

@[simp] def wL_3_1_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 4)]

theorem wL_3_1_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_1_v6 q) = wL_3_1_v7 q := by
  stepTac

@[simp] def wL_3_1_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5)]

theorem wL_3_1_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_1_v7 q) = wL_3_1_v8 q := by
  stepTac

@[simp] def wL_3_1_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6)]

theorem wL_3_1_s9 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_1_v8 q) = wL_3_1_v9 q := by
  stepTac

@[simp] def wL_3_1_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7)]

theorem wL_3_1_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_1_v9 q) = wL_3_1_v10 q := by
  stepTac

@[simp] def wL_3_1_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8)]

theorem wL_3_1_s11 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_1_v10 q) = wL_3_1_v11 q := by
  stepTac

theorem wL_3_1_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wL) 1 1 = ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word3 q wL) 1 1]
  simp only [wL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wL_3_1_s0 q hq, wL_3_1_s1 q hq, wL_3_1_s2 q hq, wL_3_1_s3 q hq, wL_3_1_s4 q hq, wL_3_1_s5 q hq, wL_3_1_s6 q hq, wL_3_1_s7 q hq, wL_3_1_s8 q hq, wL_3_1_s9 q hq, wL_3_1_s10 q hq, wL_3_1_s11 q hq]
  simp [wL_3_1_v11]

@[simp] def wL_3_2_v0 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q), (0)]

theorem wL_3_2_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 2 1) = wL_3_2_v0 q := by
  stepTac

@[simp] def wL_3_2_v1 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q), (0), (0)]

theorem wL_3_2_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_2_v0 q) = wL_3_2_v1 q := by
  stepTac

@[simp] def wL_3_2_v2 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wL_3_2_s2 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_2_v1 q) = wL_3_2_v2 q := by
  stepTac

@[simp] def wL_3_2_v3 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wL_3_2_s3 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_2_v2 q) = wL_3_2_v3 q := by
  stepTac

@[simp] def wL_3_2_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0)]

theorem wL_3_2_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_2_v3 q) = wL_3_2_v4 q := by
  stepTac

@[simp] def wL_3_2_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 4), (0)]

theorem wL_3_2_s5 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wL_3_2_v4 q) = wL_3_2_v5 q := by
  stepTac

@[simp] def wL_3_2_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0), (0)]

theorem wL_3_2_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_2_v5 q) = wL_3_2_v6 q := by
  stepTac

@[simp] def wL_3_2_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wL_3_2_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_2_v6 q) = wL_3_2_v7 q := by
  stepTac

@[simp] def wL_3_2_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0)]

theorem wL_3_2_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_2_v7 q) = wL_3_2_v8 q := by
  stepTac

@[simp] def wL_3_2_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 3)]

theorem wL_3_2_s9 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_2_v8 q) = wL_3_2_v9 q := by
  stepTac

@[simp] def wL_3_2_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4)]

theorem wL_3_2_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_2_v9 q) = wL_3_2_v10 q := by
  stepTac

@[simp] def wL_3_2_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wL_3_2_s11 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_2_v10 q) = wL_3_2_v11 q := by
  stepTac

theorem wL_3_2_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wL) 2 2 = ((1) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word3 q wL) 2 2]
  simp only [wL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wL_3_2_s0 q hq, wL_3_2_s1 q hq, wL_3_2_s2 q hq, wL_3_2_s3 q hq, wL_3_2_s4 q hq, wL_3_2_s5 q hq, wL_3_2_s6 q hq, wL_3_2_s7 q hq, wL_3_2_s8 q hq, wL_3_2_s9 q hq, wL_3_2_s10 q hq, wL_3_2_s11 q hq]
  simp [wL_3_2_v11]

@[simp] def wL_3_3_v0 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q)]

theorem wL_3_3_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 3 1) = wL_3_3_v0 q := by
  stepTac

@[simp] def wL_3_3_v1 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q ^ 2)]

theorem wL_3_3_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_3_v0 q) = wL_3_3_v1 q := by
  stepTac

@[simp] def wL_3_3_v2 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wL_3_3_s2 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_3_v1 q) = wL_3_3_v2 q := by
  stepTac

@[simp] def wL_3_3_v3 (q : R) : Fin 4 → R := ![(0), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2)]

theorem wL_3_3_s3 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wL_3_3_v2 q) = wL_3_3_v3 q := by
  stepTac

@[simp] def wL_3_3_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 3)]

theorem wL_3_3_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_3_v3 q) = wL_3_3_v4 q := by
  stepTac

@[simp] def wL_3_3_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), (0), ((1) * Ring.inverse q ^ 4)]

theorem wL_3_3_s5 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wL_3_3_v4 q) = wL_3_3_v5 q := by
  stepTac

@[simp] def wL_3_3_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), (0), (0), ((1) * Ring.inverse q ^ 5)]

theorem wL_3_3_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_3_v5 q) = wL_3_3_v6 q := by
  stepTac

@[simp] def wL_3_3_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 5), ((q^2 - 1) * Ring.inverse q ^ 6)]

theorem wL_3_3_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_3_v6 q) = wL_3_3_v7 q := by
  stepTac

@[simp] def wL_3_3_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5), (0), ((q^2 - 1) * Ring.inverse q ^ 7)]

theorem wL_3_3_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_3_v7 q) = wL_3_3_v8 q := by
  stepTac

@[simp] def wL_3_3_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4), ((q^2 - 1) * Ring.inverse q ^ 7), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 8)]

theorem wL_3_3_s9 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_3_v8 q) = wL_3_3_v9 q := by
  stepTac

@[simp] def wL_3_3_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 9)]

theorem wL_3_3_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wL_3_3_v9 q) = wL_3_3_v10 q := by
  stepTac

@[simp] def wL_3_3_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 9), ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 10)]

theorem wL_3_3_s11 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wL_3_3_v10 q) = wL_3_3_v11 q := by
  stepTac

theorem wL_3_3_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wL) 3 3 = ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 10) := by
  rw [entry_eq_mulVec_single (word3 q wL) 3 3]
  simp only [wL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wL_3_3_s0 q hq, wL_3_3_s1 q hq, wL_3_3_s2 q hq, wL_3_3_s3 q hq, wL_3_3_s4 q hq, wL_3_3_s5 q hq, wL_3_3_s6 q hq, wL_3_3_s7 q hq, wL_3_3_s8 q hq, wL_3_3_s9 q hq, wL_3_3_s10 q hq, wL_3_3_s11 q hq]
  simp [wL_3_3_v11]

@[simp] def wAL_2_0_v0 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q), (0), (0), (0), (0), (0)]

theorem wAL_2_0_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 0 1) = wAL_2_0_v0 q := by
  stepTac

@[simp] def wAL_2_0_v1 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q ^ 2), (0), (0), (0), (0), (0)]

theorem wAL_2_0_s1 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wAL_2_0_v0 q) = wAL_2_0_v1 q := by
  stepTac

@[simp] def wAL_2_0_v2 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2), (0), (0), (0), (0)]

theorem wAL_2_0_s2 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_0_v1 q) = wAL_2_0_v2 q := by
  stepTac

@[simp] def wAL_2_0_v3 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), (0), (0), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wAL_2_0_s3 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_0_v2 q) = wAL_2_0_v3 q := by
  stepTac

@[simp] def wAL_2_0_v4 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wAL_2_0_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_0_v3 q) = wAL_2_0_v4 q := by
  stepTac

@[simp] def wAL_2_0_v5 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1) * Ring.inverse q ^ 3), (0), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), (0), (0)]

theorem wAL_2_0_s5 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_0_v4 q) = wAL_2_0_v5 q := by
  stepTac

@[simp] def wAL_2_0_v6 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), (0), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), (0), (0)]

theorem wAL_2_0_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_0_v5 q) = wAL_2_0_v6 q := by
  stepTac

@[simp] def wAL_2_0_v7 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), (0), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), (0), (0)]

theorem wAL_2_0_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_0_v6 q) = wAL_2_0_v7 q := by
  stepTac

theorem wAL_2_0_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wAL) 0 0 = ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2) := by
  rw [entry_eq_mulVec_single (word2 q wAL) 0 0]
  simp only [wAL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wAL_2_0_s0 q hq, wAL_2_0_s1 q hq, wAL_2_0_s2 q hq, wAL_2_0_s3 q hq, wAL_2_0_s4 q hq, wAL_2_0_s5 q hq, wAL_2_0_s6 q hq, wAL_2_0_s7 q hq]
  simp [wAL_2_0_v7]

@[simp] def wAL_2_1_v0 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q), (1), (0), (0), (0)]

theorem wAL_2_1_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 1 1) = wAL_2_1_v0 q := by
  stepTac

@[simp] def wAL_2_1_v1 (q : R) : Fin 6 → R := ![(0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (0), (0), (0)]

theorem wAL_2_1_s1 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wAL_2_1_v0 q) = wAL_2_1_v1 q := by
  stepTac

@[simp] def wAL_2_1_v2 (q : R) : Fin 6 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 2), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wAL_2_1_s2 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_1_v1 q) = wAL_2_1_v2 q := by
  stepTac

@[simp] def wAL_2_1_v3 (q : R) : Fin 6 → R := ![((q^4 - q^2 + 1) * Ring.inverse q), (0), (0), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wAL_2_1_s3 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_1_v2 q) = wAL_2_1_v3 q := by
  stepTac

@[simp] def wAL_2_1_v4 (q : R) : Fin 6 → R := ![((-q^6 + 2*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((q^4 - q^2 + 1) * Ring.inverse q), (0), (0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wAL_2_1_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_1_v3 q) = wAL_2_1_v4 q := by
  stepTac

@[simp] def wAL_2_1_v5 (q : R) : Fin 6 → R := ![((-q^6 + 2*q^4 - 2*q^2 + 1) * Ring.inverse q), (0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - q^2 + 1) * Ring.inverse q), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q)]

theorem wAL_2_1_s5 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_1_v4 q) = wAL_2_1_v5 q := by
  stepTac

@[simp] def wAL_2_1_v6 (q : R) : Fin 6 → R := ![((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 2), ((-q^6 + 2*q^4 - 2*q^2 + 1) * Ring.inverse q), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((-q^8 + 3*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wAL_2_1_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_1_v5 q) = wAL_2_1_v6 q := by
  stepTac

@[simp] def wAL_2_1_v7 (q : R) : Fin 6 → R := ![((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q), ((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((-q^8 + 3*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((-q^8 + 3*q^6 - 4*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 3), ((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 6), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 3)]

theorem wAL_2_1_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_1_v6 q) = wAL_2_1_v7 q := by
  stepTac

theorem wAL_2_1_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wAL) 1 1 = ((q^4 - q^2 + 1) * Ring.inverse q ^ 2) := by
  rw [entry_eq_mulVec_single (word2 q wAL) 1 1]
  simp only [wAL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wAL_2_1_s0 q hq, wAL_2_1_s1 q hq, wAL_2_1_s2 q hq, wAL_2_1_s3 q hq, wAL_2_1_s4 q hq, wAL_2_1_s5 q hq, wAL_2_1_s6 q hq, wAL_2_1_s7 q hq]
  simp [wAL_2_1_v7]

@[simp] def wAL_2_3_v0 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1 - q^2) * Ring.inverse q), (1), (0)]

theorem wAL_2_3_s0 (q : R) (hq : IsUnit q) :
    (g2_2i q) (Pi.single 3 1) = wAL_2_3_v0 q := by
  stepTac

@[simp] def wAL_2_3_v1 (q : R) : Fin 6 → R := ![(0), (0), (0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (0)]

theorem wAL_2_3_s1 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wAL_2_3_v0 q) = wAL_2_3_v1 q := by
  stepTac

@[simp] def wAL_2_3_v2 (q : R) : Fin 6 → R := ![(0), (0), (0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wAL_2_3_s2 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_3_v1 q) = wAL_2_3_v2 q := by
  stepTac

@[simp] def wAL_2_3_v3 (q : R) : Fin 6 → R := ![(0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 3), (1 - q^2)]

theorem wAL_2_3_s3 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_3_v2 q) = wAL_2_3_v3 q := by
  stepTac

@[simp] def wAL_2_3_v4 (q : R) : Fin 6 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 3), (0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((-q^8 + 3*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 3)]

theorem wAL_2_3_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_3_v3 q) = wAL_2_3_v4 q := by
  stepTac

@[simp] def wAL_2_3_v5 (q : R) : Fin 6 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((-q^8 + 3*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), ((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 5), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 2)]

theorem wAL_2_3_s5 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_3_v4 q) = wAL_2_3_v5 q := by
  stepTac

@[simp] def wAL_2_3_v6 (q : R) : Fin 6 → R := ![((-q^8 + 3*q^6 - 4*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - q^2 + 1) * Ring.inverse q ^ 2), ((-q^8 + 3*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((q^12 - 4*q^10 + 8*q^8 - 11*q^6 + 10*q^4 - 5*q^2 + 1) * Ring.inverse q ^ 6), ((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 5)]

theorem wAL_2_3_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wAL_2_3_v5 q) = wAL_2_3_v6 q := by
  stepTac

@[simp] def wAL_2_3_v7 (q : R) : Fin 6 → R := ![((-q^8 + 3*q^6 - 4*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 4), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((q^12 - 4*q^10 + 8*q^8 - 11*q^6 + 10*q^4 - 5*q^2 + 1) * Ring.inverse q ^ 6), ((2*q^10 - 5*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((q^14 - 5*q^12 + 11*q^10 - 16*q^8 + 16*q^6 - 11*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 7), ((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 4)]

theorem wAL_2_3_s7 (q : R) (hq : IsUnit q) :
    (g2_0 q) (wAL_2_3_v6 q) = wAL_2_3_v7 q := by
  stepTac

theorem wAL_2_3_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wAL) 3 3 = ((2*q^10 - 5*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8) := by
  rw [entry_eq_mulVec_single (word2 q wAL) 3 3]
  simp only [wAL, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wAL_2_3_s0 q hq, wAL_2_3_s1 q hq, wAL_2_3_s2 q hq, wAL_2_3_s3 q hq, wAL_2_3_s4 q hq, wAL_2_3_s5 q hq, wAL_2_3_s6 q hq, wAL_2_3_s7 q hq]
  simp [wAL_2_3_v7]

@[simp] def wAL_3_1_v0 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem wAL_3_1_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 1 1) = wAL_3_1_v0 q := by
  stepTac

@[simp] def wAL_3_1_v1 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q), (1), (0), (0)]

theorem wAL_3_1_s1 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wAL_3_1_v0 q) = wAL_3_1_v1 q := by
  stepTac

@[simp] def wAL_3_1_v2 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (1), (0)]

theorem wAL_3_1_s2 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_1_v1 q) = wAL_3_1_v2 q := by
  stepTac

@[simp] def wAL_3_1_v3 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q), (1 - q^2), (0), (1)]

theorem wAL_3_1_s3 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_1_v2 q) = wAL_3_1_v3 q := by
  stepTac

@[simp] def wAL_3_1_v4 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((q^4 - 2*q^2 + 1) * Ring.inverse q), (1 - q^2), ((1) * Ring.inverse q)]

theorem wAL_3_1_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_1_v3 q) = wAL_3_1_v4 q := by
  stepTac

@[simp] def wAL_3_1_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q), (q^4 - 2*q^2 + 1), ((1) * Ring.inverse q), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 2)]

theorem wAL_3_1_s5 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_1_v4 q) = wAL_3_1_v5 q := by
  stepTac

@[simp] def wAL_3_1_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q), (q^4 - 2*q^2 + 1), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 3)]

theorem wAL_3_1_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_1_v5 q) = wAL_3_1_v6 q := by
  stepTac

@[simp] def wAL_3_1_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q), (-q^6 + 3*q^4 - 3*q^2 + 2), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 3), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 4)]

theorem wAL_3_1_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_1_v6 q) = wAL_3_1_v7 q := by
  stepTac

theorem wAL_3_1_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wAL) 1 1 = (-q^6 + 3*q^4 - 3*q^2 + 2) := by
  rw [entry_eq_mulVec_single (word3 q wAL) 1 1]
  simp only [wAL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wAL_3_1_s0 q hq, wAL_3_1_s1 q hq, wAL_3_1_s2 q hq, wAL_3_1_s3 q hq, wAL_3_1_s4 q hq, wAL_3_1_s5 q hq, wAL_3_1_s6 q hq, wAL_3_1_s7 q hq]
  simp [wAL_3_1_v7]

@[simp] def wAL_3_2_v0 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q), (0)]

theorem wAL_3_2_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 2 1) = wAL_3_2_v0 q := by
  stepTac

@[simp] def wAL_3_2_v1 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wAL_3_2_s1 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wAL_3_2_v0 q) = wAL_3_2_v1 q := by
  stepTac

@[simp] def wAL_3_2_v2 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wAL_3_2_s2 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_2_v1 q) = wAL_3_2_v2 q := by
  stepTac

@[simp] def wAL_3_2_v3 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q), (0), (0)]

theorem wAL_3_2_s3 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_2_v2 q) = wAL_3_2_v3 q := by
  stepTac

@[simp] def wAL_3_2_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)]

theorem wAL_3_2_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_2_v3 q) = wAL_3_2_v4 q := by
  stepTac

@[simp] def wAL_3_2_v5 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q), (0), ((1) * Ring.inverse q)]

theorem wAL_3_2_s5 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_2_v4 q) = wAL_3_2_v5 q := by
  stepTac

@[simp] def wAL_3_2_v6 (q : R) : Fin 4 → R := ![(0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), ((1) * Ring.inverse q ^ 2)]

theorem wAL_3_2_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_2_v5 q) = wAL_3_2_v6 q := by
  stepTac

@[simp] def wAL_3_2_v7 (q : R) : Fin 4 → R := ![(0), ((q^4 - 2*q^2 + 1) * Ring.inverse q), ((1) * Ring.inverse q ^ 2), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 3)]

theorem wAL_3_2_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_2_v6 q) = wAL_3_2_v7 q := by
  stepTac

theorem wAL_3_2_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wAL) 2 2 = ((1) * Ring.inverse q ^ 2) := by
  rw [entry_eq_mulVec_single (word3 q wAL) 2 2]
  simp only [wAL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wAL_3_2_s0 q hq, wAL_3_2_s1 q hq, wAL_3_2_s2 q hq, wAL_3_2_s3 q hq, wAL_3_2_s4 q hq, wAL_3_2_s5 q hq, wAL_3_2_s6 q hq, wAL_3_2_s7 q hq]
  simp [wAL_3_2_v7]

@[simp] def wAL_3_3_v0 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q)]

theorem wAL_3_3_s0 (q : R) (hq : IsUnit q) :
    (g3_2i q) (Pi.single 3 1) = wAL_3_3_v0 q := by
  stepTac

@[simp] def wAL_3_3_v1 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q ^ 2)]

theorem wAL_3_3_s1 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wAL_3_3_v0 q) = wAL_3_3_v1 q := by
  stepTac

@[simp] def wAL_3_3_v2 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q ^ 3)]

theorem wAL_3_3_s2 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_3_v1 q) = wAL_3_3_v2 q := by
  stepTac

@[simp] def wAL_3_3_v3 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q ^ 3), ((q^2 - 1) * Ring.inverse q ^ 4)]

theorem wAL_3_3_s3 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_3_v2 q) = wAL_3_3_v3 q := by
  stepTac

@[simp] def wAL_3_3_v4 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 3), (0), ((q^2 - 1) * Ring.inverse q ^ 5)]

theorem wAL_3_3_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_3_v3 q) = wAL_3_3_v4 q := by
  stepTac

@[simp] def wAL_3_3_v5 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 2), ((q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6)]

theorem wAL_3_3_s5 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_3_v4 q) = wAL_3_3_v5 q := by
  stepTac

@[simp] def wAL_3_3_v6 (q : R) : Fin 4 → R := ![(0), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 2), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 7)]

theorem wAL_3_3_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wAL_3_3_v5 q) = wAL_3_3_v6 q := by
  stepTac

@[simp] def wAL_3_3_v7 (q : R) : Fin 4 → R := ![(0), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 7), ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 8)]

theorem wAL_3_3_s7 (q : R) (hq : IsUnit q) :
    (g3_0 q) (wAL_3_3_v6 q) = wAL_3_3_v7 q := by
  stepTac

theorem wAL_3_3_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wAL) 3 3 = ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 8) := by
  rw [entry_eq_mulVec_single (word3 q wAL) 3 3]
  simp only [wAL, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wAL_3_3_s0 q hq, wAL_3_3_s1 q hq, wAL_3_3_s2 q hq, wAL_3_3_s3 q hq, wAL_3_3_s4 q hq, wAL_3_3_s5 q hq, wAL_3_3_s6 q hq, wAL_3_3_s7 q hq]
  simp [wAL_3_3_v7]

@[simp] def wR_1_1_v0 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem wR_1_1_s0 (q : R) (hq : IsUnit q) :
    (g1_0i q) (Pi.single 1 1) = wR_1_1_v0 q := by
  stepTac

@[simp] def wR_1_1_v1 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q), (0), (0), (0)]

theorem wR_1_1_s1 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_1_v0 q) = wR_1_1_v1 q := by
  stepTac

@[simp] def wR_1_1_v2 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wR_1_1_s2 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_1_v1 q) = wR_1_1_v2 q := by
  stepTac

@[simp] def wR_1_1_v3 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 3), (0), (0), (0)]

theorem wR_1_1_s3 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_1_v2 q) = wR_1_1_v3 q := by
  stepTac

@[simp] def wR_1_1_v4 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 4), (0), (0), (0)]

theorem wR_1_1_s4 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_1_v3 q) = wR_1_1_v4 q := by
  stepTac

@[simp] def wR_1_1_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0), (0)]

theorem wR_1_1_s5 (q : R) (hq : IsUnit q) :
    (g1_0i q) (wR_1_1_v4 q) = wR_1_1_v5 q := by
  stepTac

@[simp] def wR_1_1_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0)]

theorem wR_1_1_s6 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_1_v5 q) = wR_1_1_v6 q := by
  stepTac

@[simp] def wR_1_1_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 4)]

theorem wR_1_1_s7 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_1_v6 q) = wR_1_1_v7 q := by
  stepTac

@[simp] def wR_1_1_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5)]

theorem wR_1_1_s8 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_1_v7 q) = wR_1_1_v8 q := by
  stepTac

@[simp] def wR_1_1_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6)]

theorem wR_1_1_s9 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_1_v8 q) = wR_1_1_v9 q := by
  stepTac

@[simp] def wR_1_1_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7)]

theorem wR_1_1_s10 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_1_v9 q) = wR_1_1_v10 q := by
  stepTac

@[simp] def wR_1_1_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8)]

theorem wR_1_1_s11 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_1_v10 q) = wR_1_1_v11 q := by
  stepTac

theorem wR_1_1_entry (q : R) (hq : IsUnit q) :
    ent (word1 q wR) 1 1 = ((-q^6 + 3*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word1 q wR) 1 1]
  simp only [wR, word1_mulVec_cons, word1_nil, Module.End.one_apply, gl1]
  rw [wR_1_1_s0 q hq, wR_1_1_s1 q hq, wR_1_1_s2 q hq, wR_1_1_s3 q hq, wR_1_1_s4 q hq, wR_1_1_s5 q hq, wR_1_1_s6 q hq, wR_1_1_s7 q hq, wR_1_1_s8 q hq, wR_1_1_s9 q hq, wR_1_1_s10 q hq, wR_1_1_s11 q hq]
  simp [wR_1_1_v11]

@[simp] def wR_1_2_v0 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q), (0)]

theorem wR_1_2_s0 (q : R) (hq : IsUnit q) :
    (g1_0i q) (Pi.single 2 1) = wR_1_2_v0 q := by
  stepTac

@[simp] def wR_1_2_v1 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q), (0), (0)]

theorem wR_1_2_s1 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_2_v0 q) = wR_1_2_v1 q := by
  stepTac

@[simp] def wR_1_2_v2 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wR_1_2_s2 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_2_v1 q) = wR_1_2_v2 q := by
  stepTac

@[simp] def wR_1_2_v3 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wR_1_2_s3 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_2_v2 q) = wR_1_2_v3 q := by
  stepTac

@[simp] def wR_1_2_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0)]

theorem wR_1_2_s4 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_2_v3 q) = wR_1_2_v4 q := by
  stepTac

@[simp] def wR_1_2_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 4), (0)]

theorem wR_1_2_s5 (q : R) (hq : IsUnit q) :
    (g1_0i q) (wR_1_2_v4 q) = wR_1_2_v5 q := by
  stepTac

@[simp] def wR_1_2_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 4), (0), (0)]

theorem wR_1_2_s6 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_2_v5 q) = wR_1_2_v6 q := by
  stepTac

@[simp] def wR_1_2_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wR_1_2_s7 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_2_v6 q) = wR_1_2_v7 q := by
  stepTac

@[simp] def wR_1_2_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3), (0)]

theorem wR_1_2_s8 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_2_v7 q) = wR_1_2_v8 q := by
  stepTac

@[simp] def wR_1_2_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 3)]

theorem wR_1_2_s9 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_2_v8 q) = wR_1_2_v9 q := by
  stepTac

@[simp] def wR_1_2_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4)]

theorem wR_1_2_s10 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_2_v9 q) = wR_1_2_v10 q := by
  stepTac

@[simp] def wR_1_2_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wR_1_2_s11 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_2_v10 q) = wR_1_2_v11 q := by
  stepTac

theorem wR_1_2_entry (q : R) (hq : IsUnit q) :
    ent (word1 q wR) 2 2 = ((1) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word1 q wR) 2 2]
  simp only [wR, word1_mulVec_cons, word1_nil, Module.End.one_apply, gl1]
  rw [wR_1_2_s0 q hq, wR_1_2_s1 q hq, wR_1_2_s2 q hq, wR_1_2_s3 q hq, wR_1_2_s4 q hq, wR_1_2_s5 q hq, wR_1_2_s6 q hq, wR_1_2_s7 q hq, wR_1_2_s8 q hq, wR_1_2_s9 q hq, wR_1_2_s10 q hq, wR_1_2_s11 q hq]
  simp [wR_1_2_v11]

@[simp] def wR_1_3_v0 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q)]

theorem wR_1_3_s0 (q : R) (hq : IsUnit q) :
    (g1_0i q) (Pi.single 3 1) = wR_1_3_v0 q := by
  stepTac

@[simp] def wR_1_3_v1 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) * Ring.inverse q ^ 2)]

theorem wR_1_3_s1 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_3_v0 q) = wR_1_3_v1 q := by
  stepTac

@[simp] def wR_1_3_v2 (q : R) : Fin 4 → R := ![(0), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wR_1_3_s2 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_3_v1 q) = wR_1_3_v2 q := by
  stepTac

@[simp] def wR_1_3_v3 (q : R) : Fin 4 → R := ![(0), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2)]

theorem wR_1_3_s3 (q : R) (hq : IsUnit q) :
    (g1_2i q) (wR_1_3_v2 q) = wR_1_3_v3 q := by
  stepTac

@[simp] def wR_1_3_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 3)]

theorem wR_1_3_s4 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_3_v3 q) = wR_1_3_v4 q := by
  stepTac

@[simp] def wR_1_3_v5 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), (0), ((1) * Ring.inverse q ^ 4)]

theorem wR_1_3_s5 (q : R) (hq : IsUnit q) :
    (g1_0i q) (wR_1_3_v4 q) = wR_1_3_v5 q := by
  stepTac

@[simp] def wR_1_3_v6 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), (0), (0), ((1) * Ring.inverse q ^ 5)]

theorem wR_1_3_s6 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_3_v5 q) = wR_1_3_v6 q := by
  stepTac

@[simp] def wR_1_3_v7 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 5), ((q^2 - 1) * Ring.inverse q ^ 6)]

theorem wR_1_3_s7 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_3_v6 q) = wR_1_3_v7 q := by
  stepTac

@[simp] def wR_1_3_v8 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 5), (0), ((q^2 - 1) * Ring.inverse q ^ 7)]

theorem wR_1_3_s8 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_3_v7 q) = wR_1_3_v8 q := by
  stepTac

@[simp] def wR_1_3_v9 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 4), ((q^2 - 1) * Ring.inverse q ^ 7), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 8)]

theorem wR_1_3_s9 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_3_v8 q) = wR_1_3_v9 q := by
  stepTac

@[simp] def wR_1_3_v10 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 9)]

theorem wR_1_3_s10 (q : R) (hq : IsUnit q) :
    (g1_1i q) (wR_1_3_v9 q) = wR_1_3_v10 q := by
  stepTac

@[simp] def wR_1_3_v11 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 9), ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 10)]

theorem wR_1_3_s11 (q : R) (hq : IsUnit q) :
    (g1_2 q) (wR_1_3_v10 q) = wR_1_3_v11 q := by
  stepTac

theorem wR_1_3_entry (q : R) (hq : IsUnit q) :
    ent (word1 q wR) 3 3 = ((2*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 10) := by
  rw [entry_eq_mulVec_single (word1 q wR) 3 3]
  simp only [wR, word1_mulVec_cons, word1_nil, Module.End.one_apply, gl1]
  rw [wR_1_3_s0 q hq, wR_1_3_s1 q hq, wR_1_3_s2 q hq, wR_1_3_s3 q hq, wR_1_3_s4 q hq, wR_1_3_s5 q hq, wR_1_3_s6 q hq, wR_1_3_s7 q hq, wR_1_3_s8 q hq, wR_1_3_s9 q hq, wR_1_3_s10 q hq, wR_1_3_s11 q hq]
  simp [wR_1_3_v11]

@[simp] def wR_2_0_v0 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q), (0), (0), (0), (0), (0)]

theorem wR_2_0_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 0 1) = wR_2_0_v0 q := by
  stepTac

@[simp] def wR_2_0_v1 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0), (0), (0), (0)]

theorem wR_2_0_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_0_v0 q) = wR_2_0_v1 q := by
  stepTac

@[simp] def wR_2_0_v2 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0), (0), (0)]

theorem wR_2_0_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_0_v1 q) = wR_2_0_v2 q := by
  stepTac

@[simp] def wR_2_0_v3 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wR_2_0_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_0_v2 q) = wR_2_0_v3 q := by
  stepTac

@[simp] def wR_2_0_v4 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), (0), (0)]

theorem wR_2_0_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_0_v3 q) = wR_2_0_v4 q := by
  stepTac

@[simp] def wR_2_0_v5 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0)]

theorem wR_2_0_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_0_v4 q) = wR_2_0_v5 q := by
  stepTac

@[simp] def wR_2_0_v6 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 7), ((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_2_0_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_0_v5 q) = wR_2_0_v6 q := by
  stepTac

@[simp] def wR_2_0_v7 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_2_0_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_0_v6 q) = wR_2_0_v7 q := by
  stepTac

@[simp] def wR_2_0_v8 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 7), ((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3)]

theorem wR_2_0_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_0_v7 q) = wR_2_0_v8 q := by
  stepTac

@[simp] def wR_2_0_v9 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2)]

theorem wR_2_0_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_0_v8 q) = wR_2_0_v9 q := by
  stepTac

@[simp] def wR_2_0_v10 (q : R) : Fin 6 → R := ![((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 7), ((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 5), ((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wR_2_0_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_0_v9 q) = wR_2_0_v10 q := by
  stepTac

@[simp] def wR_2_0_v11 (q : R) : Fin 6 → R := ![((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 6), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((q^12 - 4*q^10 + 9*q^8 - 12*q^6 + 9*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 6), ((q^12 - 5*q^10 + 10*q^8 - 12*q^6 + 9*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 7), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wR_2_0_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_0_v10 q) = wR_2_0_v11 q := by
  stepTac

theorem wR_2_0_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 0 0 = ((-q^12 + 4*q^10 - 7*q^8 + 8*q^6 - 4*q^4 + 1) * Ring.inverse q ^ 6) := by
  rw [entry_eq_mulVec_single (word2 q wR) 0 0]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_0_s0 q hq, wR_2_0_s1 q hq, wR_2_0_s2 q hq, wR_2_0_s3 q hq, wR_2_0_s4 q hq, wR_2_0_s5 q hq, wR_2_0_s6 q hq, wR_2_0_s7 q hq, wR_2_0_s8 q hq, wR_2_0_s9 q hq, wR_2_0_s10 q hq, wR_2_0_s11 q hq]
  simp [wR_2_0_v11]

@[simp] def wR_2_1_v0 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q), (0), (1), (0), (0)]

theorem wR_2_1_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 1 1) = wR_2_1_v0 q := by
  stepTac

@[simp] def wR_2_1_v1 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q), (0), (0), ((1) * Ring.inverse q), (0), (0)]

theorem wR_2_1_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_1_v0 q) = wR_2_1_v1 q := by
  stepTac

@[simp] def wR_2_1_v2 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), (0), (0), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)]

theorem wR_2_1_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_1_v1 q) = wR_2_1_v2 q := by
  stepTac

@[simp] def wR_2_1_v3 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), (0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wR_2_1_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_1_v2 q) = wR_2_1_v3 q := by
  stepTac

@[simp] def wR_2_1_v4 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((q^4 - q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_2_1_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_1_v3 q) = wR_2_1_v4 q := by
  stepTac

@[simp] def wR_2_1_v5 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_2_1_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_1_v4 q) = wR_2_1_v5 q := by
  stepTac

@[simp] def wR_2_1_v6 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0)]

theorem wR_2_1_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_1_v5 q) = wR_2_1_v6 q := by
  stepTac

@[simp] def wR_2_1_v7 (q : R) : Fin 6 → R := ![((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wR_2_1_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_1_v6 q) = wR_2_1_v7 q := by
  stepTac

@[simp] def wR_2_1_v8 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^6 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_2_1_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_1_v7 q) = wR_2_1_v8 q := by
  stepTac

@[simp] def wR_2_1_v9 (q : R) : Fin 6 → R := ![((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wR_2_1_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_1_v8 q) = wR_2_1_v9 q := by
  stepTac

@[simp] def wR_2_1_v10 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((-q^8 + 2*q^6 - q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2)]

theorem wR_2_1_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_1_v9 q) = wR_2_1_v10 q := by
  stepTac

@[simp] def wR_2_1_v11 (q : R) : Fin 6 → R := ![((q^10 - 3*q^8 + 4*q^6 - 2*q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4), ((q^4 - 3*q^2 + 2) * Ring.inverse q)]

theorem wR_2_1_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_1_v10 q) = wR_2_1_v11 q := by
  stepTac

theorem wR_2_1_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 1 1 = ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word2 q wR) 1 1]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_1_s0 q hq, wR_2_1_s1 q hq, wR_2_1_s2 q hq, wR_2_1_s3 q hq, wR_2_1_s4 q hq, wR_2_1_s5 q hq, wR_2_1_s6 q hq, wR_2_1_s7 q hq, wR_2_1_s8 q hq, wR_2_1_s9 q hq, wR_2_1_s10 q hq, wR_2_1_s11 q hq]
  simp [wR_2_1_v11]

@[simp] def wR_2_2_v0 (q : R) : Fin 6 → R := ![(0), (0), ((1 - q^2) * Ring.inverse q), (0), (1), (0)]

theorem wR_2_2_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 2 1) = wR_2_2_v0 q := by
  stepTac

@[simp] def wR_2_2_v1 (q : R) : Fin 6 → R := ![(0), (0), ((1 - q^2) * Ring.inverse q ^ 2), (0), ((1 - q^2) * Ring.inverse q), (1)]

theorem wR_2_2_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_2_v0 q) = wR_2_2_v1 q := by
  stepTac

@[simp] def wR_2_2_v2 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 2), (0), ((1 - q^2) * Ring.inverse q), (0), ((1) * Ring.inverse q)]

theorem wR_2_2_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_2_v1 q) = wR_2_2_v2 q := by
  stepTac

@[simp] def wR_2_2_v3 (q : R) : Fin 6 → R := ![(0), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), ((1) * Ring.inverse q ^ 2)]

theorem wR_2_2_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_2_v2 q) = wR_2_2_v3 q := by
  stepTac

@[simp] def wR_2_2_v4 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wR_2_2_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_2_v3 q) = wR_2_2_v4 q := by
  stepTac

@[simp] def wR_2_2_v5 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^6 - q^4 + 1) * Ring.inverse q ^ 4), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_2_2_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_2_v4 q) = wR_2_2_v5 q := by
  stepTac

@[simp] def wR_2_2_v6 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^6 - q^4 + 1) * Ring.inverse q ^ 5), (0), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_2_2_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_2_v5 q) = wR_2_2_v6 q := by
  stepTac

@[simp] def wR_2_2_v7 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^6 - q^4 + 1) * Ring.inverse q ^ 5), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_2_2_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_2_v6 q) = wR_2_2_v7 q := by
  stepTac

@[simp] def wR_2_2_v8 (q : R) : Fin 6 → R := ![((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((1 - q^2) * Ring.inverse q ^ 5), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wR_2_2_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_2_v7 q) = wR_2_2_v8 q := by
  stepTac

@[simp] def wR_2_2_v9 (q : R) : Fin 6 → R := ![((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^8 - q^6 - q^4 + 2*q^2 - 1) * Ring.inverse q ^ 7), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wR_2_2_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_2_v8 q) = wR_2_2_v9 q := by
  stepTac

@[simp] def wR_2_2_v10 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((2*q^4 - 3*q^2 + 2) * Ring.inverse q ^ 4), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 9), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7)]

theorem wR_2_2_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_2_v9 q) = wR_2_2_v10 q := by
  stepTac

@[simp] def wR_2_2_v11 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 6), ((q^10 - q^8 - 2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 9), ((q^12 - 4*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^10 - 5*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 9), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6)]

theorem wR_2_2_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_2_v10 q) = wR_2_2_v11 q := by
  stepTac

theorem wR_2_2_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 2 2 = ((q^12 - 4*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10) := by
  rw [entry_eq_mulVec_single (word2 q wR) 2 2]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_2_s0 q hq, wR_2_2_s1 q hq, wR_2_2_s2 q hq, wR_2_2_s3 q hq, wR_2_2_s4 q hq, wR_2_2_s5 q hq, wR_2_2_s6 q hq, wR_2_2_s7 q hq, wR_2_2_s8 q hq, wR_2_2_s9 q hq, wR_2_2_s10 q hq, wR_2_2_s11 q hq]
  simp [wR_2_2_v11]

@[simp] def wR_2_3_v0 (q : R) : Fin 6 → R := ![(0), (1), (0), (0), (0), (0)]

theorem wR_2_3_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 3 1) = wR_2_3_v0 q := by
  stepTac

@[simp] def wR_2_3_v1 (q : R) : Fin 6 → R := ![(1), (0), (0), (0), (0), (0)]

theorem wR_2_3_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_3_v0 q) = wR_2_3_v1 q := by
  stepTac

@[simp] def wR_2_3_v2 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q), (0), (0), (0), (0), (0)]

theorem wR_2_3_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_3_v1 q) = wR_2_3_v2 q := by
  stepTac

@[simp] def wR_2_3_v3 (q : R) : Fin 6 → R := ![((1) * Ring.inverse q ^ 2), (0), (0), (0), (0), (0)]

theorem wR_2_3_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_3_v2 q) = wR_2_3_v3 q := by
  stepTac

@[simp] def wR_2_3_v4 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2), (0), (0), (0), (0)]

theorem wR_2_3_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_3_v3 q) = wR_2_3_v4 q := by
  stepTac

@[simp] def wR_2_3_v5 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wR_2_3_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_3_v4 q) = wR_2_3_v5 q := by
  stepTac

@[simp] def wR_2_3_v6 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 3), (0), (0)]

theorem wR_2_3_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_3_v5 q) = wR_2_3_v6 q := by
  stepTac

@[simp] def wR_2_3_v7 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 4), (0), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1) * Ring.inverse q ^ 3), (0)]

theorem wR_2_3_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_3_v6 q) = wR_2_3_v7 q := by
  stepTac

@[simp] def wR_2_3_v8 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 5), (0), ((1 - q^2) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 3)]

theorem wR_2_3_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_3_v7 q) = wR_2_3_v8 q := by
  stepTac

@[simp] def wR_2_3_v9 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 5), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 4), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 2)]

theorem wR_2_3_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_3_v8 q) = wR_2_3_v9 q := by
  stepTac

@[simp] def wR_2_3_v10 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((1 - q^2) * Ring.inverse q ^ 5), ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5)]

theorem wR_2_3_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_3_v9 q) = wR_2_3_v10 q := by
  stepTac

@[simp] def wR_2_3_v11 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wR_2_3_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_3_v10 q) = wR_2_3_v11 q := by
  stepTac

theorem wR_2_3_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 3 3 = ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6) := by
  rw [entry_eq_mulVec_single (word2 q wR) 3 3]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_3_s0 q hq, wR_2_3_s1 q hq, wR_2_3_s2 q hq, wR_2_3_s3 q hq, wR_2_3_s4 q hq, wR_2_3_s5 q hq, wR_2_3_s6 q hq, wR_2_3_s7 q hq, wR_2_3_s8 q hq, wR_2_3_s9 q hq, wR_2_3_s10 q hq, wR_2_3_s11 q hq]
  simp [wR_2_3_v11]

@[simp] def wR_2_4_v0 (q : R) : Fin 6 → R := ![(0), (0), (1), (0), (0), (0)]

theorem wR_2_4_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 4 1) = wR_2_4_v0 q := by
  stepTac

@[simp] def wR_2_4_v1 (q : R) : Fin 6 → R := ![(0), (0), ((1) * Ring.inverse q), (0), (0), (0)]

theorem wR_2_4_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_4_v0 q) = wR_2_4_v1 q := by
  stepTac

@[simp] def wR_2_4_v2 (q : R) : Fin 6 → R := ![(0), ((1) * Ring.inverse q), (0), (0), (0), (0)]

theorem wR_2_4_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_4_v1 q) = wR_2_4_v2 q := by
  stepTac

@[simp] def wR_2_4_v3 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0), (0), (0)]

theorem wR_2_4_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_4_v2 q) = wR_2_4_v3 q := by
  stepTac

@[simp] def wR_2_4_v4 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wR_2_4_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_4_v3 q) = wR_2_4_v4 q := by
  stepTac

@[simp] def wR_2_4_v5 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wR_2_4_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_4_v4 q) = wR_2_4_v5 q := by
  stepTac

@[simp] def wR_2_4_v6 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 4), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2)]

theorem wR_2_4_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_4_v5 q) = wR_2_4_v6 q := by
  stepTac

@[simp] def wR_2_4_v7 (q : R) : Fin 6 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 4), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 3), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((1) * Ring.inverse q)]

theorem wR_2_4_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_4_v6 q) = wR_2_4_v7 q := by
  stepTac

@[simp] def wR_2_4_v8 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 4), ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 5), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4)]

theorem wR_2_4_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_4_v7 q) = wR_2_4_v8 q := by
  stepTac

@[simp] def wR_2_4_v9 (q : R) : Fin 6 → R := ![((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((-2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 7), ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 5), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 3)]

theorem wR_2_4_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_4_v8 q) = wR_2_4_v9 q := by
  stepTac

@[simp] def wR_2_4_v10 (q : R) : Fin 6 → R := ![((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 4*q^2 + 2) * Ring.inverse q ^ 3), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((q^6 - 2*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((-q^10 + 3*q^8 - 5*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 7), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6)]

theorem wR_2_4_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_4_v9 q) = wR_2_4_v10 q := by
  stepTac

@[simp] def wR_2_4_v11 (q : R) : Fin 6 → R := ![((q^10 - 4*q^8 + 7*q^6 - 8*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 5), ((q^8 - 4*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8), ((-q^12 + 4*q^10 - 9*q^8 + 12*q^6 - 10*q^4 + 5*q^2 - 1) * Ring.inverse q ^ 9), ((-q^10 + 3*q^8 - 5*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 7), ((-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 5)]

theorem wR_2_4_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_4_v10 q) = wR_2_4_v11 q := by
  stepTac

theorem wR_2_4_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 4 4 = ((-q^12 + 4*q^10 - 7*q^8 + 9*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8) := by
  rw [entry_eq_mulVec_single (word2 q wR) 4 4]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_4_s0 q hq, wR_2_4_s1 q hq, wR_2_4_s2 q hq, wR_2_4_s3 q hq, wR_2_4_s4 q hq, wR_2_4_s5 q hq, wR_2_4_s6 q hq, wR_2_4_s7 q hq, wR_2_4_s8 q hq, wR_2_4_s9 q hq, wR_2_4_s10 q hq, wR_2_4_s11 q hq]
  simp [wR_2_4_v11]

@[simp] def wR_2_5_v0 (q : R) : Fin 6 → R := ![(0), (0), (0), (0), (0), ((1) * Ring.inverse q)]

theorem wR_2_5_s0 (q : R) (hq : IsUnit q) :
    (g2_0i q) (Pi.single 5 1) = wR_2_5_v0 q := by
  stepTac

@[simp] def wR_2_5_v1 (q : R) : Fin 6 → R := ![(0), (0), (0), (0), ((1) * Ring.inverse q), (0)]

theorem wR_2_5_s1 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_5_v0 q) = wR_2_5_v1 q := by
  stepTac

@[simp] def wR_2_5_v2 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1) * Ring.inverse q), (0), (0)]

theorem wR_2_5_s2 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_5_v1 q) = wR_2_5_v2 q := by
  stepTac

@[simp] def wR_2_5_v3 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)]

theorem wR_2_5_s3 (q : R) (hq : IsUnit q) :
    (g2_2i q) (wR_2_5_v2 q) = wR_2_5_v3 q := by
  stepTac

@[simp] def wR_2_5_v4 (q : R) : Fin 6 → R := ![(0), (0), (0), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q)]

theorem wR_2_5_s4 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_5_v3 q) = wR_2_5_v4 q := by
  stepTac

@[simp] def wR_2_5_v5 (q : R) : Fin 6 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0), (0), ((1) * Ring.inverse q ^ 2)]

theorem wR_2_5_s5 (q : R) (hq : IsUnit q) :
    (g2_0i q) (wR_2_5_v4 q) = wR_2_5_v5 q := by
  stepTac

@[simp] def wR_2_5_v6 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 3), (0), ((1 - q^2) * Ring.inverse q ^ 3), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wR_2_5_s6 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_5_v5 q) = wR_2_5_v6 q := by
  stepTac

@[simp] def wR_2_5_v7 (q : R) : Fin 6 → R := ![((1 - q^2) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q ^ 3), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((1) * Ring.inverse q ^ 2), ((q^2 - 1) * Ring.inverse q ^ 3), (0)]

theorem wR_2_5_s7 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_5_v6 q) = wR_2_5_v7 q := by
  stepTac

@[simp] def wR_2_5_v8 (q : R) : Fin 6 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1) * Ring.inverse q ^ 3), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((q^2 - 1) * Ring.inverse q ^ 3)]

theorem wR_2_5_s8 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_5_v7 q) = wR_2_5_v8 q := by
  stepTac

@[simp] def wR_2_5_v9 (q : R) : Fin 6 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((-q^6 + 3*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^2 - 1) * Ring.inverse q ^ 2)]

theorem wR_2_5_s9 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_5_v8 q) = wR_2_5_v9 q := by
  stepTac

@[simp] def wR_2_5_v10 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 2), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((-q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), ((-q^6 + 3*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5)]

theorem wR_2_5_s10 (q : R) (hq : IsUnit q) :
    (g2_1i q) (wR_2_5_v9 q) = wR_2_5_v10 q := by
  stepTac

@[simp] def wR_2_5_v11 (q : R) : Fin 6 → R := ![((-q^8 + 4*q^6 - 6*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 4), ((-2*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((q^10 - 5*q^8 + 8*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 6), ((q^10 - 4*q^8 + 6*q^6 - 5*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((-q^6 + 3*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4)]

theorem wR_2_5_s11 (q : R) (hq : IsUnit q) :
    (g2_2 q) (wR_2_5_v10 q) = wR_2_5_v11 q := by
  stepTac

theorem wR_2_5_entry (q : R) (hq : IsUnit q) :
    ent (word2 q wR) 5 5 = ((-q^6 + 3*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4) := by
  rw [entry_eq_mulVec_single (word2 q wR) 5 5]
  simp only [wR, word2_mulVec_cons, word2_nil, Module.End.one_apply, gl2]
  rw [wR_2_5_s0 q hq, wR_2_5_s1 q hq, wR_2_5_s2 q hq, wR_2_5_s3 q hq, wR_2_5_s4 q hq, wR_2_5_s5 q hq, wR_2_5_s6 q hq, wR_2_5_s7 q hq, wR_2_5_s8 q hq, wR_2_5_s9 q hq, wR_2_5_s10 q hq, wR_2_5_s11 q hq]
  simp [wR_2_5_v11]

@[simp] def wR_3_0_v0 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q), (0), (0), (0)]

theorem wR_3_0_s0 (q : R) (hq : IsUnit q) :
    (g3_0i q) (Pi.single 0 1) = wR_3_0_v0 q := by
  stepTac

@[simp] def wR_3_0_v1 (q : R) : Fin 4 → R := ![((1) * Ring.inverse q ^ 2), (0), (0), (0)]

theorem wR_3_0_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_0_v0 q) = wR_3_0_v1 q := by
  stepTac

@[simp] def wR_3_0_v2 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 3), ((1) * Ring.inverse q ^ 2), (0), (0)]

theorem wR_3_0_s2 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_0_v1 q) = wR_3_0_v2 q := by
  stepTac

@[simp] def wR_3_0_v3 (q : R) : Fin 4 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0), (0)]

theorem wR_3_0_s3 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_0_v2 q) = wR_3_0_v3 q := by
  stepTac

@[simp] def wR_3_0_v4 (q : R) : Fin 4 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3), (0)]

theorem wR_3_0_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_0_v3 q) = wR_3_0_v4 q := by
  stepTac

@[simp] def wR_3_0_v5 (q : R) : Fin 4 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_0_s5 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wR_3_0_v4 q) = wR_3_0_v5 q := by
  stepTac

@[simp] def wR_3_0_v6 (q : R) : Fin 4 → R := ![((q^4 - q^2 + 1) * Ring.inverse q ^ 7), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4)]

theorem wR_3_0_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_0_v5 q) = wR_3_0_v6 q := by
  stepTac

@[simp] def wR_3_0_v7 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_0_s7 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_0_v6 q) = wR_3_0_v7 q := by
  stepTac

@[simp] def wR_3_0_v8 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 7), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 4)]

theorem wR_3_0_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_0_v7 q) = wR_3_0_v8 q := by
  stepTac

@[simp] def wR_3_0_v9 (q : R) : Fin 4 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 6), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_0_s9 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_0_v8 q) = wR_3_0_v9 q := by
  stepTac

@[simp] def wR_3_0_v10 (q : R) : Fin 4 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 7), ((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((1 - q^2) * Ring.inverse q ^ 4)]

theorem wR_3_0_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_0_v9 q) = wR_3_0_v10 q := by
  stepTac

@[simp] def wR_3_0_v11 (q : R) : Fin 4 → R := ![((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 9), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_0_s11 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_0_v10 q) = wR_3_0_v11 q := by
  stepTac

theorem wR_3_0_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wR) 0 0 = ((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8) := by
  rw [entry_eq_mulVec_single (word3 q wR) 0 0]
  simp only [wR, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wR_3_0_s0 q hq, wR_3_0_s1 q hq, wR_3_0_s2 q hq, wR_3_0_s3 q hq, wR_3_0_s4 q hq, wR_3_0_s5 q hq, wR_3_0_s6 q hq, wR_3_0_s7 q hq, wR_3_0_s8 q hq, wR_3_0_s9 q hq, wR_3_0_s10 q hq, wR_3_0_s11 q hq]
  simp [wR_3_0_v11]

@[simp] def wR_3_1_v0 (q : R) : Fin 4 → R := ![(0), ((1) * Ring.inverse q), (0), (0)]

theorem wR_3_1_s0 (q : R) (hq : IsUnit q) :
    (g3_0i q) (Pi.single 1 1) = wR_3_1_v0 q := by
  stepTac

@[simp] def wR_3_1_v1 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q), (0)]

theorem wR_3_1_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_1_v0 q) = wR_3_1_v1 q := by
  stepTac

@[simp] def wR_3_1_v2 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q ^ 2), (0), ((1) * Ring.inverse q ^ 2), (0)]

theorem wR_3_1_s2 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_1_v1 q) = wR_3_1_v2 q := by
  stepTac

@[simp] def wR_3_1_v3 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), ((1) * Ring.inverse q ^ 3), (0)]

theorem wR_3_1_s3 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_1_v2 q) = wR_3_1_v3 q := by
  stepTac

@[simp] def wR_3_1_v4 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2), (0)]

theorem wR_3_1_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_1_v3 q) = wR_3_1_v4 q := by
  stepTac

@[simp] def wR_3_1_v5 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_1_s5 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wR_3_1_v4 q) = wR_3_1_v5 q := by
  stepTac

@[simp] def wR_3_1_v6 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6), ((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_1_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_1_v5 q) = wR_3_1_v6 q := by
  stepTac

@[simp] def wR_3_1_v7 (q : R) : Fin 4 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 5), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_1_s7 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_1_v6 q) = wR_3_1_v7 q := by
  stepTac

@[simp] def wR_3_1_v8 (q : R) : Fin 4 → R := ![((q^4 - 3*q^2 + 2) * Ring.inverse q ^ 6), ((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_1_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_1_v7 q) = wR_3_1_v8 q := by
  stepTac

@[simp] def wR_3_1_v9 (q : R) : Fin 4 → R := ![((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 7), ((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_1_s9 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_1_v8 q) = wR_3_1_v9 q := by
  stepTac

@[simp] def wR_3_1_v10 (q : R) : Fin 4 → R := ![((2*q^6 - 4*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 8), ((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 9), ((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((1 - q^2) * Ring.inverse q ^ 3)]

theorem wR_3_1_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_1_v9 q) = wR_3_1_v10 q := by
  stepTac

@[simp] def wR_3_1_v11 (q : R) : Fin 4 → R := ![((-q^10 + 4*q^8 - 7*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 9), ((-q^12 + 5*q^10 - 9*q^8 + 10*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10), ((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 7), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_1_s11 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_1_v10 q) = wR_3_1_v11 q := by
  stepTac

theorem wR_3_1_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wR) 1 1 = ((-q^12 + 5*q^10 - 9*q^8 + 10*q^6 - 7*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 10) := by
  rw [entry_eq_mulVec_single (word3 q wR) 1 1]
  simp only [wR, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wR_3_1_s0 q hq, wR_3_1_s1 q hq, wR_3_1_s2 q hq, wR_3_1_s3 q hq, wR_3_1_s4 q hq, wR_3_1_s5 q hq, wR_3_1_s6 q hq, wR_3_1_s7 q hq, wR_3_1_s8 q hq, wR_3_1_s9 q hq, wR_3_1_s10 q hq, wR_3_1_s11 q hq]
  simp [wR_3_1_v11]

@[simp] def wR_3_2_v0 (q : R) : Fin 4 → R := ![(0), (0), ((1 - q^2) * Ring.inverse q), (1)]

theorem wR_3_2_s0 (q : R) (hq : IsUnit q) :
    (g3_0i q) (Pi.single 2 1) = wR_3_2_v0 q := by
  stepTac

@[simp] def wR_3_2_v1 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) * Ring.inverse q), (0), ((1) * Ring.inverse q)]

theorem wR_3_2_s1 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_2_v0 q) = wR_3_2_v1 q := by
  stepTac

@[simp] def wR_3_2_v2 (q : R) : Fin 4 → R := ![((1 - q^2) * Ring.inverse q), (0), (0), ((1) * Ring.inverse q ^ 2)]

theorem wR_3_2_s2 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_2_v1 q) = wR_3_2_v2 q := by
  stepTac

@[simp] def wR_3_2_v3 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), (0), ((1) * Ring.inverse q ^ 3)]

theorem wR_3_2_s3 (q : R) (hq : IsUnit q) :
    (g3_2i q) (wR_3_2_v2 q) = wR_3_2_v3 q := by
  stepTac

@[simp] def wR_3_2_v4 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q), ((1) * Ring.inverse q ^ 4)]

theorem wR_3_2_s4 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_2_v3 q) = wR_3_2_v4 q := by
  stepTac

@[simp] def wR_3_2_v5 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((q^6 - 2*q^4 + q^2 + 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q)]

theorem wR_3_2_s5 (q : R) (hq : IsUnit q) :
    (g3_0i q) (wR_3_2_v4 q) = wR_3_2_v5 q := by
  stepTac

@[simp] def wR_3_2_v6 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 4), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 3), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_2_s6 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_2_v5 q) = wR_3_2_v6 q := by
  stepTac

@[simp] def wR_3_2_v7 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 4), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((q^4 - 2*q^2 + 1) * Ring.inverse q ^ 2), ((1 - q^2) * Ring.inverse q)]

theorem wR_3_2_s7 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_2_v6 q) = wR_3_2_v7 q := by
  stepTac

@[simp] def wR_3_2_v8 (q : R) : Fin 4 → R := ![((q^4 - 2*q^2 + 2) * Ring.inverse q ^ 5), ((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 5), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_2_s8 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_2_v7 q) = wR_3_2_v8 q := by
  stepTac

@[simp] def wR_3_2_v9 (q : R) : Fin 4 → R := ![((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 6), ((q^8 - 3*q^6 + 4*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 7), ((q^6 - 2*q^4 + 2*q^2 - 1) * Ring.inverse q ^ 4), ((1 - q^2) * Ring.inverse q)]

theorem wR_3_2_s9 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_2_v8 q) = wR_3_2_v9 q := by
  stepTac

@[simp] def wR_3_2_v10 (q : R) : Fin 4 → R := ![((q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 7), ((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((q^8 - 3*q^6 + 4*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 7), ((1 - q^2) * Ring.inverse q ^ 2)]

theorem wR_3_2_s10 (q : R) (hq : IsUnit q) :
    (g3_1i q) (wR_3_2_v9 q) = wR_3_2_v10 q := by
  stepTac

@[simp] def wR_3_2_v11 (q : R) : Fin 4 → R := ![((2*q^8 - 5*q^6 + 5*q^4 - 3*q^2 + 1) * Ring.inverse q ^ 8), ((2*q^10 - 6*q^8 + 7*q^6 - 5*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 9), ((q^8 - 3*q^6 + 4*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6), ((1 - q^2) * Ring.inverse q)]

theorem wR_3_2_s11 (q : R) (hq : IsUnit q) :
    (g3_2 q) (wR_3_2_v10 q) = wR_3_2_v11 q := by
  stepTac

theorem wR_3_2_entry (q : R) (hq : IsUnit q) :
    ent (word3 q wR) 2 2 = ((q^8 - 3*q^6 + 4*q^4 - 2*q^2 + 1) * Ring.inverse q ^ 6) := by
  rw [entry_eq_mulVec_single (word3 q wR) 2 2]
  simp only [wR, word3_mulVec_cons, word3_nil, Module.End.one_apply, gl3]
  rw [wR_3_2_s0 q hq, wR_3_2_s1 q hq, wR_3_2_s2 q hq, wR_3_2_s3 q hq, wR_3_2_s4 q hq, wR_3_2_s5 q hq, wR_3_2_s6 q hq, wR_3_2_s7 q hq, wR_3_2_s8 q hq, wR_3_2_s9 q hq, wR_3_2_s10 q hq, wR_3_2_s11 q hq]
  simp [wR_3_2_v11]

theorem wL_tp (q : R) (hq : IsUnit q) :
    tpL q (word1 q wL) (word3 q wL) (word2 q wL) = ((-q^16 + 3*q^14 - 3*q^12 + 7*q^10 - 6*q^8 + 7*q^6 - 3*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 10) := by
  simp only [tpL, wL_2_0_entry q hq, wL_2_1_entry q hq, wL_2_3_entry q hq, wL_3_1_entry q hq, wL_3_2_entry q hq, wL_3_3_entry q hq]
  have e := Ring.mul_inverse_cancel q hq
  · linear_combination (Ring.inverse q^4*(q*Ring.inverse q + 1)*(q^14*Ring.inverse q^4 - 3*q^12*Ring.inverse q^4 + q^12*Ring.inverse q^2
      + 4*q^10*Ring.inverse q^4 - 3*q^10*Ring.inverse q^2 - 7*q^8*Ring.inverse q^4 + 4*q^8*Ring.inverse q^2 + q^8
      + 4*q^6*Ring.inverse q^4 - 7*q^6*Ring.inverse q^2 - 3*q^6 - 2*q^4*Ring.inverse q^4 + 4*q^4*Ring.inverse q^2
      + q^4 - q^2*Ring.inverse q^4 - 2*q^2*Ring.inverse q^2 - Ring.inverse q^2 - 2)) * e

/-- The ruled split `ε = (tp − tn)/[2]⁴` on `wL`, using `left_ratio`. -/
theorem wL_eps (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (tpL q (word1 q wL) (word3 q wL) (word2 q wL) - tnL q (word1 q wL) (word3 q wL) (word2 q wL)) * Ring.inverse (q + Ring.inverse q) ^ 4 = ((-q^18 + 4*q^16 - 6*q^14 + 10*q^12 - 13*q^10 + 13*q^8 - 10*q^6 + 6*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 8 * Ring.inverse (q^2 + 1) ^ 4) := by
  rw [left_ratio q hq h2, wL_tp q hq]
  have e := Ring.mul_inverse_cancel q hq
  have hqplus : IsUnit (q + Ring.inverse q) := by
    have hmul : q * (q + Ring.inverse q) = q ^ 2 + 1 := by linear_combination e
    exact isUnit_of_mul_isUnit_right (hmul.symm ▸ h2)
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h2
  have es := Ring.mul_inverse_cancel (q + Ring.inverse q) hqplus
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e)
  subst hST
  · linear_combination (T^4*Ring.inverse q^8*(q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 - q^2 + 1)*(q^16 - 3*q^14
      + 3*q^12 - 7*q^10 + 6*q^8 - 7*q^6 + 3*q^4 - 3*q^2 + 1)) * e

theorem wAL_tp (q : R) (hq : IsUnit q) :
    tpL q (word1 q wAL) (word3 q wAL) (word2 q wAL) = ((-q^16 + 3*q^14 - 4*q^12 + 8*q^10 - 6*q^8 + 8*q^6 - 4*q^4 + 3*q^2 - 1) * Ring.inverse q ^ 8) := by
  simp only [tpL, wAL_2_0_entry q hq, wAL_2_1_entry q hq, wAL_2_3_entry q hq, wAL_3_1_entry q hq, wAL_3_2_entry q hq, wAL_3_3_entry q hq]
  have e := Ring.mul_inverse_cancel q hq
  · linear_combination ((q*Ring.inverse q + 1)*(q^14*Ring.inverse q^6 - 3*q^12*Ring.inverse q^6 + q^12*Ring.inverse q^4
      + 4*q^10*Ring.inverse q^6 - 3*q^10*Ring.inverse q^4 + q^10*Ring.inverse q^2 - 6*q^8*Ring.inverse q^6 + 4*q^8*Ring.inverse q^4 - 3*q^8*Ring.inverse q^2 + q^8
      + 3*q^6*Ring.inverse q^6 - 6*q^6*Ring.inverse q^4 + 4*q^6*Ring.inverse q^2 - 3*q^6 - 3*q^4*Ring.inverse q^6 + 3*q^4*Ring.inverse q^4 - 6*q^4*Ring.inverse q^2
      + 3*q^4 - 3*q^2*Ring.inverse q^4 + 3*q^2*Ring.inverse q^2 - 2*q^2 - 3*Ring.inverse q^2)) * e

/-- The ruled split `ε = (tp − tn)/[2]⁴` on `wAL`, using `left_ratio`. -/
theorem wAL_eps (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (tpL q (word1 q wAL) (word3 q wAL) (word2 q wAL) - tnL q (word1 q wAL) (word3 q wAL) (word2 q wAL)) * Ring.inverse (q + Ring.inverse q) ^ 4 = ((-q^18 + 4*q^16 - 7*q^14 + 12*q^12 - 14*q^10 + 14*q^8 - 12*q^6 + 7*q^4 - 4*q^2 + 1) * Ring.inverse q ^ 6 * Ring.inverse (q^2 + 1) ^ 4) := by
  rw [left_ratio q hq h2, wAL_tp q hq]
  have e := Ring.mul_inverse_cancel q hq
  have hqplus : IsUnit (q + Ring.inverse q) := by
    have hmul : q * (q + Ring.inverse q) = q ^ 2 + 1 := by linear_combination e
    exact isUnit_of_mul_isUnit_right (hmul.symm ▸ h2)
  have e2 := Ring.mul_inverse_cancel (q ^ 2 + 1) h2
  have es := Ring.mul_inverse_cancel (q + Ring.inverse q) hqplus
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e)
  subst hST
  · linear_combination (T^4*Ring.inverse q^6*(q^4 + 1)*(q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 - q^2 + 1)*(q^12 - 3*q^10
      + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e

theorem wR_tp (q : R) (hq : IsUnit q) :
    tpR q (word1 q wR) (word3 q wR) (word2 q wR) = ((-q^12 + 5*q^10 - 6*q^8 + 9*q^6 - 5*q^4 + 6*q^2 - 2) * Ring.inverse q ^ 8) := by
  simp only [tpR, wR_1_1_entry q hq, wR_1_2_entry q hq, wR_1_3_entry q hq, wR_2_0_entry q hq, wR_2_1_entry q hq, wR_2_2_entry q hq, wR_2_3_entry q hq, wR_2_4_entry q hq, wR_2_5_entry q hq, wR_3_0_entry q hq, wR_3_1_entry q hq, wR_3_2_entry q hq]
  have e := Ring.mul_inverse_cancel q hq
  · linear_combination (-Ring.inverse q^4*(q*Ring.inverse q + 1)*(q^12*Ring.inverse q^4 - 5*q^10*Ring.inverse q^4 + q^10*Ring.inverse q^2
      + 9*q^8*Ring.inverse q^4 - 4*q^8*Ring.inverse q^2 - 10*q^6*Ring.inverse q^4 + 8*q^6*Ring.inverse q^2 - q^6 + 7*q^4*Ring.inverse q^4 - 6*q^4*Ring.inverse q^2
      + 3*q^4 - 4*q^2*Ring.inverse q^4 + 5*q^2*Ring.inverse q^2 - 2*q^2 + Ring.inverse q^4 - Ring.inverse q^2 + 1)) * e

theorem wR_tn (q : R) (hq : IsUnit q) :
    tnR q (word1 q wR) (word3 q wR) (word2 q wR) = ((-q^18 + 4*q^16 - 6*q^14 + 9*q^12 - 8*q^10 + 7*q^8 - q^6 + q^4 + 2*q^2 - 1) * Ring.inverse q ^ 12) := by
  simp only [tnR, wR_1_1_entry q hq, wR_1_2_entry q hq, wR_1_3_entry q hq, wR_2_0_entry q hq, wR_2_1_entry q hq, wR_2_2_entry q hq, wR_2_3_entry q hq, wR_2_4_entry q hq, wR_2_5_entry q hq, wR_3_0_entry q hq, wR_3_1_entry q hq, wR_3_2_entry q hq]
  have e := Ring.mul_inverse_cancel q hq
  · linear_combination (Ring.inverse q^4*(q*Ring.inverse q + 1)*(q^16*Ring.inverse q^6 - 4*q^14*Ring.inverse q^6 + q^14*Ring.inverse q^4
      + 6*q^12*Ring.inverse q^6 - 4*q^12*Ring.inverse q^4 + q^12*Ring.inverse q^2 - 9*q^10*Ring.inverse q^6 + 7*q^10*Ring.inverse q^4 - 4*q^10*Ring.inverse q^2
      + 8*q^8*Ring.inverse q^6 - 9*q^8*Ring.inverse q^4 + 7*q^8*Ring.inverse q^2 - 7*q^6*Ring.inverse q^6 + 4*q^6*Ring.inverse q^4 - 9*q^6*Ring.inverse q^2
      + 3*q^4*Ring.inverse q^6 + q^4*Ring.inverse q^4 + 4*q^4*Ring.inverse q^2 - 2*q^4 - 4*q^2*Ring.inverse q^6 - 4*q^2*Ring.inverse q^4 + q^2*Ring.inverse q^2
      + 3*q^2 + Ring.inverse q^6 - 4*Ring.inverse q^2 - 2)) * e

/-- **Right placement breaks the ratio:** the defect `E_n − q⁻²E_p`, of order `h²`. -/
theorem wR_defect (q : R) (hq : IsUnit q) :
    tnR q (word1 q wR) (word3 q wR) (word2 q wR) - Ring.inverse q ^ 2 * tpR q (word1 q wR) (word3 q wR) (word2 q wR) = ((-q^18 + 4*q^16 - 5*q^14 + 4*q^12 - 2*q^10 - 2*q^8 + 4*q^6 - 5*q^4 + 4*q^2 - 1) * Ring.inverse q ^ 12) := by
  rw [wR_tp q hq, wR_tn q hq]
  have e := Ring.mul_inverse_cancel q hq
  · linear_combination (-Ring.inverse q^10*(q*Ring.inverse q + 1)*(q^12 - 5*q^10 + 6*q^8 - 9*q^6 + 5*q^4 - 6*q^2 + 2)) * e

end

end QOU.QBeta.HydrogenFlavourSplit

#print axioms QOU.QBeta.HydrogenFlavourSplit.left_ratio
#print axioms QOU.QBeta.HydrogenFlavourSplit.wL_eps
#print axioms QOU.QBeta.HydrogenFlavourSplit.wAL_eps
#print axioms QOU.QBeta.HydrogenFlavourSplit.wR_defect
