import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The hydrogen capture braid on four strands: the weight-space reduction

Level-2 Jimbo braiding on `(C²)^{⊗4}`, `h = q - q⁻¹`:
`Ř e₀₀ = q e₀₀`, `Ř e₀₁ = e₁₀`, `Ř e₁₀ = e₀₁ + h e₁₀`, `Ř e₁₁ = q e₁₁`.
`Ř` preserves the number of zeros, so every braid word is block diagonal over the weights.

* `A i` is `σ_i` on the weight space with one zero (basis: the zero on strand `0, 1, 2, 3`).
* `B i` is `σ_i` on the weight space with one one (basis index `k` = the one on strand `3 - k`).
* `Ai i`, `Bi i` are the inverses `σ_i⁻¹ = σ_i - h` (Hecke relation; checked in `A_mul_Ai`).

Every operator is an `R`-linear endomorphism of the coordinate space `Fin n → R`, written
`kop M` from its kernel `M`; `ent X i j = X eⱼ i` reads an entry back.

**Intertwiner.** An explicit invertible `P` (`det P = -q⁶(q⁴ + q² + 1)`, inverse `Pinv`) satisfies
`P · A i = B i · P` for `i = 0, 1, 2`. So every braid word has the same trace on the two weight
spaces (`trace_wordA_eq_wordB`), as for three strands in
`NucleonWeightSpaceTraces.trace_word_eq`.

**The functional.** In the four-strand probe of the m_n own-identity work (draft PR #8804,
`mn_hydrogen_capture_chirality_probe`), `F(O) = tr(T³ · W · Π_O)` with `T³ = (#0 − #1)/2`, and
`Π_O` projects onto states whose three proton strands carry two zeros (`O₊`) or one zero (`O₋`).
On those states `T³ = z − 2` with `z` the number of zeros, and `z = 2` contributes `T³ = 0`.
So with the proton on strands `0–2` only the two four-dimensional weight spaces enter:

  `F(O₊) = W_B 1 1 + W_B 2 2 + W_B 3 3`,   `F(O₋) = −(W_A 0 0 + W_A 1 1 + W_A 2 2)`.

This reduction is proved for any word in `F16_reduction` (last section), where `F(O₊)`, `F(O₋)`
are defined directly on the sixteen-dimensional space; `capL_S_full` states the capture value
there. The placement mirror (proton on strands `1–3`) is proved on the weight spaces only.

**Results (generic field `R`, `q ≠ 0`, `q⁴ + q² + 1 ≠ 0`).**
* `S_eq_entry_diff`: `S = F(O₊) + F(O₋) = W_A 3 3 − W_B 0 0` for every braid word. So the
  orientation asymmetry is the minority-spin-on-the-electron diagonal entry of one weight space
  minus that of the other.
* The capture word `W_L = (σ₀σ₁⁻¹)³ · (σ₂σ₁σ₀σ₀σ₁σ₂)⁻¹` (proton strands `0–2`, electron strand
  `3`): `W_A 3 3 = 1` and `W_B 0 0 = (q⁸ − q² + 1)/q⁶`, hence
  `S = −(q² − 1)²(q⁴ + q² + 1)/q⁶ = −h²[3]_q/q²`.
* `F(O₊; W_L) = −P(q)/q¹⁰` with `P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`. This is the same
  polynomial as the numerator of `ε_flavour(V³) = (q² − 1)P/(q⁴(q² + 1)³)` in
  `FlavourWeightSplit`. That match is recorded as a computed fact; no link between the two
  objects is derived here.
* Placement mirror: the capture word with the proton on strands `1–3`
  (`(σ₁σ₂⁻¹)³ · (σ₀σ₁σ₂σ₂σ₁σ₀)⁻¹`) gives `S = +(q² − 1)²(q⁴ + q² + 1)/q⁶`.

`(σ₀σ₁⁻¹)³` is the γγ product of the photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`
(`borromeanV3A_eq_switched_photon_product`). No numerical value enters.
-/

namespace QOU.BraidsAndKnots.HydrogenCaptureWeightSpace

variable {R : Type*} [Field R]

-- The generated step vectors do not all mention `q`, and not every step needs `hq`.
set_option linter.unusedVariables false

section Kernel

/-! ### Operators from kernels -/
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

/-- The `(i, j)` entry of an operator on coordinate spaces. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) : (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext j; by_cases h : j = k <;> simp [Pi.single_apply, h]

theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  simp only [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

theorem ent_comp [DecidableEq p] (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : ent (X + Y) i j = ent X i j + ent Y i j := rfl
theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : ent (c • X) i j = c * ent X i j := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) : ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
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

/-! ### Generators on the one-zero weight space -/
def A0 (q : R) : Module.End R (Fin 4 → R) := kop ![![0, 1, 0, 0], ![1, q - q⁻¹, 0, 0], ![0, 0, q, 0], ![0, 0, 0, q]]
def A1 (q : R) : Module.End R (Fin 4 → R) := kop ![![q, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, q - q⁻¹, 0], ![0, 0, 0, q]]
def A2 (q : R) : Module.End R (Fin 4 → R) := kop ![![q, 0, 0, 0], ![0, q, 0, 0], ![0, 0, 0, 1], ![0, 0, 1, q - q⁻¹]]
def A0i (q : R) : Module.End R (Fin 4 → R) := kop ![![-(q - q⁻¹), 1, 0, 0], ![1, 0, 0, 0], ![0, 0, q⁻¹, 0], ![0, 0, 0, q⁻¹]]
def A1i (q : R) : Module.End R (Fin 4 → R) := kop ![![q⁻¹, 0, 0, 0], ![0, -(q - q⁻¹), 1, 0], ![0, 1, 0, 0], ![0, 0, 0, q⁻¹]]
def A2i (q : R) : Module.End R (Fin 4 → R) := kop ![![q⁻¹, 0, 0, 0], ![0, q⁻¹, 0, 0], ![0, 0, -(q - q⁻¹), 1], ![0, 0, 1, 0]]

/-! ### Generators on the one-one weight space -/
def B0 (q : R) : Module.End R (Fin 4 → R) := kop ![![q, 0, 0, 0], ![0, q, 0, 0], ![0, 0, 0, 1], ![0, 0, 1, q - q⁻¹]]
def B1 (q : R) : Module.End R (Fin 4 → R) := kop ![![q, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, q - q⁻¹, 0], ![0, 0, 0, q]]
def B2 (q : R) : Module.End R (Fin 4 → R) := kop ![![0, 1, 0, 0], ![1, q - q⁻¹, 0, 0], ![0, 0, q, 0], ![0, 0, 0, q]]
def B0i (q : R) : Module.End R (Fin 4 → R) := kop ![![q⁻¹, 0, 0, 0], ![0, q⁻¹, 0, 0], ![0, 0, -(q - q⁻¹), 1], ![0, 0, 1, 0]]
def B1i (q : R) : Module.End R (Fin 4 → R) := kop ![![q⁻¹, 0, 0, 0], ![0, -(q - q⁻¹), 1, 0], ![0, 1, 0, 0], ![0, 0, 0, q⁻¹]]
def B2i (q : R) : Module.End R (Fin 4 → R) := kop ![![-(q - q⁻¹), 1, 0, 0], ![1, 0, 0, 0], ![0, 0, q⁻¹, 0], ![0, 0, 0, q⁻¹]]

set_option hygiene false in
macro "matTac" : tactic => `(tactic| (
  refine LinearMap.ext fun v => funext fun i => ?_
  fin_cases i <;>
  simp [A0, A1, A2, A0i, A1i, A2i, B0, B1, B2, B0i, B1i, B2i, P, Pinv, kop_apply,
    Fin.sum_univ_four] <;> (try field_simp) <;> (try ring_nf) <;> (try simp)))

/-- The intertwiner. -/
def P (q : R) : Module.End R (Fin 4 → R) :=
  kop ![![1, q, q ^ 2, 0], ![q, q ^ 2, 0, q ^ 2], ![q ^ 2, 0, q ^ 2, q ^ 3], ![0, q ^ 2, q ^ 3, q ^ 4]]

/-- The inverse of the intertwiner, `D = q⁴ + q² + 1`. -/
def Pinv (q : R) : Module.End R (Fin 4 → R) :=
  let D := q ^ 4 + q ^ 2 + 1
  kop ![![1 / D, q / D, q ^ 2 / D, -(q ^ 2 + 1) / (q * D)],
    ![q / D, q ^ 2 / D, -(q ^ 2 + 1) / (q * D), 1 / (q ^ 2 * D)],
    ![q ^ 2 / D, -(q ^ 2 + 1) / (q * D), 1 / (q ^ 2 * D), 1 / (q * D)],
    ![-(q ^ 2 + 1) / (q * D), 1 / (q ^ 2 * D), 1 / (q * D), 1 / D]]

theorem P_mul_Pinv (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) : P q * Pinv q = 1 := by
  have h3' : (1 + q ^ 2 + q ^ 4 : R) ≠ 0 := by
    rwa [show (1 + q ^ 2 + q ^ 4 : R) = q ^ 4 + q ^ 2 + 1 by ring]
  have h3'' : (q ^ 2 * (q ^ 2 + 1) + 1 : R) ≠ 0 := by
    rwa [show (q ^ 2 * (q ^ 2 + 1) + 1 : R) = q ^ 4 + q ^ 2 + 1 by ring]
  matTac

theorem Pinv_mul_P (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) : Pinv q * P q = 1 := by
  have h3' : (1 + q ^ 2 + q ^ 4 : R) ≠ 0 := by
    rwa [show (1 + q ^ 2 + q ^ 4 : R) = q ^ 4 + q ^ 2 + 1 by ring]
  have h3'' : (q ^ 2 * (q ^ 2 + 1) + 1 : R) ≠ 0 := by
    rwa [show (q ^ 2 * (q ^ 2 + 1) + 1 : R) = q ^ 4 + q ^ 2 + 1 by ring]
  matTac

theorem A0_mul_A0i (q : R) (hq : q ≠ 0) : A0 q * A0i q = 1 := by matTac
theorem A1_mul_A1i (q : R) (hq : q ≠ 0) : A1 q * A1i q = 1 := by matTac
theorem A2_mul_A2i (q : R) (hq : q ≠ 0) : A2 q * A2i q = 1 := by matTac
theorem B0_mul_B0i (q : R) (hq : q ≠ 0) : B0 q * B0i q = 1 := by matTac
theorem B1_mul_B1i (q : R) (hq : q ≠ 0) : B1 q * B1i q = 1 := by matTac
theorem B2_mul_B2i (q : R) (hq : q ≠ 0) : B2 q * B2i q = 1 := by matTac

theorem det_P (q : R) : LinearMap.det (P q) = -(q ^ 6 * (q ^ 4 + q ^ 2 + 1)) := by
  set M := LinearMap.toMatrix' (P q) with hM
  rw [← LinearMap.det_toMatrix', ← hM, M.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  rw [(M.submatrix Fin.succ (Fin.succAbove 0)).det_fin_three,
    (M.submatrix Fin.succ (Fin.succAbove (Fin.succ 0))).det_fin_three,
    (M.submatrix Fin.succ (Fin.succAbove (Fin.succ (Fin.succ 0)))).det_fin_three,
    (M.submatrix Fin.succ (Fin.succAbove (Fin.succ (Fin.succ (Fin.succ 0))))).det_fin_three]
  simp [hM, LinearMap.toMatrix'_apply, P, kop_apply, Fin.succAbove, Fin.sum_univ_four]
  ring

theorem intertwine0 (q : R) (hq : q ≠ 0) : P q * A0 q = B0 q * P q := by matTac
theorem intertwine1 (q : R) (hq : q ≠ 0) : P q * A1 q = B1 q * P q := by matTac
theorem intertwine2 (q : R) (hq : q ≠ 0) : P q * A2 q = B2 q * P q := by matTac
theorem intertwine0i (q : R) (hq : q ≠ 0) : P q * A0i q = B0i q * P q := by matTac
theorem intertwine1i (q : R) (hq : q ≠ 0) : P q * A1i q = B1i q * P q := by matTac
theorem intertwine2i (q : R) (hq : q ≠ 0) : P q * A2i q = B2i q * P q := by matTac

/-- A letter: strand index and `true` for an inverse crossing. -/
abbrev Letter := Fin 3 × Bool

def gA (q : R) : Letter → Module.End R (Fin 4 → R)
  | (0, false) => A0 q | (1, false) => A1 q | (2, false) => A2 q
  | (0, true) => A0i q | (1, true) => A1i q | (2, true) => A2i q

def gB (q : R) : Letter → Module.End R (Fin 4 → R)
  | (0, false) => B0 q | (1, false) => B1 q | (2, false) => B2 q
  | (0, true) => B0i q | (1, true) => B1i q | (2, true) => B2i q

/-- A braid word acting on the one-zero weight space (product in list order). -/
def wordA (q : R) : List Letter → Module.End R (Fin 4 → R)
  | [] => 1
  | l :: w => gA q l * wordA q w

/-- A braid word acting on the one-one weight space. -/
def wordB (q : R) : List Letter → Module.End R (Fin 4 → R)
  | [] => 1
  | l :: w => gB q l * wordB q w

theorem intertwine_letter (q : R) (hq : q ≠ 0) (l : Letter) :
    P q * gA q l = gB q l * P q := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;> simp only [gA, gB] <;>
    first
    | exact intertwine0 q hq | exact intertwine1 q hq | exact intertwine2 q hq
    | exact intertwine0i q hq | exact intertwine1i q hq | exact intertwine2i q hq

theorem intertwine_word (q : R) (hq : q ≠ 0) (w : List Letter) :
    P q * wordA q w = wordB q w * P q := by
  induction w with
  | nil => simp [wordA, wordB]
  | cons l w ih =>
    simp only [wordA, wordB]
    rw [← mul_assoc, intertwine_letter q hq l, mul_assoc, ih, mul_assoc]

/-- **Equal traces.** Every braid word has the same trace on the two weight spaces. -/
theorem trace_wordA_eq_wordB (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (w : List Letter) :
    LinearMap.trace R _ (wordA q w) = LinearMap.trace R _ (wordB q w) := by
  have key : wordB q w = P q * wordA q w * Pinv q := by
    rw [intertwine_word q hq w, mul_assoc, P_mul_Pinv q hq h3, mul_one]
  rw [key, LinearMap.trace_mul_cycle, Pinv_mul_P q hq h3, one_mul]

/-- `F(O₊)` with the proton on strands `0–2`, on the one-one weight space. -/
def FplusL (WB : Module.End R (Fin 4 → R)) : R := ent WB 1 1 + ent WB 2 2 + ent WB 3 3
/-- `F(O₋)` with the proton on strands `0–2`, on the one-zero weight space. -/
def FminusL (WA : Module.End R (Fin 4 → R)) : R := -(ent WA 0 0 + ent WA 1 1 + ent WA 2 2)

/-- **The orientation sum is one entry minus another** (proton on strands `0–2`). -/
theorem S_eq_entry_diff (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (w : List Letter) :
    FplusL (wordB q w) + FminusL (wordA q w) = ent (wordA q w) 3 3 - ent (wordB q w) 0 0 := by
  have ht := trace_wordA_eq_wordB q hq h3 w
  simp only [trace_eq_sum, Fin.sum_univ_four] at ht
  simp only [FplusL, FminusL]
  linear_combination -ht

/-- Same, with the proton on strands `1–3` (electron strand `0`). -/
theorem S_eq_entry_diff_right (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (w : List Letter) :
    (ent (wordB q w) 0 0 + ent (wordB q w) 1 1 + ent (wordB q w) 2 2)
      - (ent (wordA q w) 1 1 + ent (wordA q w) 2 2 + ent (wordA q w) 3 3)
      = ent (wordA q w) 0 0 - ent (wordB q w) 3 3 := by
  have ht := trace_wordA_eq_wordB q hq h3 w
  simp only [trace_eq_sum, Fin.sum_univ_four] at ht
  linear_combination -ht

/-! ### The capture words -/

/-- `(σ₀σ₁⁻¹)³ · (σ₂σ₁σ₀σ₀σ₁σ₂)⁻¹`: proton on strands `0–2`, electron strand `3`. -/
def capL : List Letter :=
  [(0, false), (1, true), (0, false), (1, true), (0, false), (1, true),
   (2, true), (1, true), (0, true), (0, true), (1, true), (2, true)]

/-- `(σ₁σ₂⁻¹)³ · (σ₀σ₁σ₂σ₂σ₁σ₀)⁻¹`: proton on strands `1–3`, electron strand `0`. -/
def capR : List Letter :=
  [(1, false), (2, true), (1, false), (2, true), (1, false), (2, true),
   (0, true), (1, true), (2, true), (2, true), (1, true), (0, true)]

theorem wordA_mulVec_cons (q : R) (l : Letter) (w : List Letter) (v : Fin 4 → R) :
    wordA q (l :: w) v = gA q l (wordA q w v) := rfl

theorem wordB_mulVec_cons (q : R) (l : Letter) (w : List Letter) (v : Fin 4 → R) :
    wordB q (l :: w) v = gB q l (wordB q w v) := rfl

set_option hygiene false in
macro "stepTac" : tactic => `(tactic| (funext i; fin_cases i <;>
  simp [A0, A1, A2, A0i, A1i, A2i, B0, B1, B2, B0i, B1i, B2i, kop_apply,
    Fin.sum_univ_four, Pi.single_apply] <;> (try field_simp) <;> (try ring)))

@[simp] def capLA3_v0 (q : R) : Fin 4 → R := ![(0), (0), (1), (0)]

theorem capLA3_step0 (q : R) (hq : q ≠ 0) :
    A2i q (Pi.single 3 1) = capLA3_v0 q := by
  stepTac

@[simp] def capLA3_v1 (q : R) : Fin 4 → R := ![(0), (1), (0), (0)]

theorem capLA3_step1 (q : R) (hq : q ≠ 0) :
    A1i q (capLA3_v0 q) = capLA3_v1 q := by
  stepTac

@[simp] def capLA3_v2 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem capLA3_step2 (q : R) (hq : q ≠ 0) :
    A0i q (capLA3_v1 q) = capLA3_v2 q := by
  stepTac

@[simp] def capLA3_v3 (q : R) : Fin 4 → R := ![((1 - q^2) / q), (1), (0), (0)]

theorem capLA3_step3 (q : R) (hq : q ≠ 0) :
    A0i q (capLA3_v2 q) = capLA3_v3 q := by
  stepTac

@[simp] def capLA3_v4 (q : R) : Fin 4 → R := ![((1 - q^2) / q^2), ((1 - q^2) / q), (1), (0)]

theorem capLA3_step4 (q : R) (hq : q ≠ 0) :
    A1i q (capLA3_v3 q) = capLA3_v4 q := by
  stepTac

@[simp] def capLA3_v5 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capLA3_step5 (q : R) (hq : q ≠ 0) :
    A2i q (capLA3_v4 q) = capLA3_v5 q := by
  stepTac

@[simp] def capLA3_v6 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capLA3_step6 (q : R) (hq : q ≠ 0) :
    A1i q (capLA3_v5 q) = capLA3_v6 q := by
  stepTac

@[simp] def capLA3_v7 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capLA3_step7 (q : R) (hq : q ≠ 0) :
    A0 q (capLA3_v6 q) = capLA3_v7 q := by
  stepTac

@[simp] def capLA3_v8 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capLA3_step8 (q : R) (hq : q ≠ 0) :
    A1i q (capLA3_v7 q) = capLA3_v8 q := by
  stepTac

@[simp] def capLA3_v9 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capLA3_step9 (q : R) (hq : q ≠ 0) :
    A0 q (capLA3_v8 q) = capLA3_v9 q := by
  stepTac

@[simp] def capLA3_v10 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capLA3_step10 (q : R) (hq : q ≠ 0) :
    A1i q (capLA3_v9 q) = capLA3_v10 q := by
  stepTac

@[simp] def capLA3_v11 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capLA3_step11 (q : R) (hq : q ≠ 0) :
    A0 q (capLA3_v10 q) = capLA3_v11 q := by
  stepTac



@[simp] def capLB0_v0 (q : R) : Fin 4 → R := ![((1 - q^2) / q), (1), (0), (0)]

theorem capLB0_step0 (q : R) (hq : q ≠ 0) :
    B2i q (Pi.single 0 1) = capLB0_v0 q := by
  stepTac

@[simp] def capLB0_v1 (q : R) : Fin 4 → R := ![((1 - q^2) / q^2), ((1 - q^2) / q), (1), (0)]

theorem capLB0_step1 (q : R) (hq : q ≠ 0) :
    B1i q (capLB0_v0 q) = capLB0_v1 q := by
  stepTac

@[simp] def capLB0_v2 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capLB0_step2 (q : R) (hq : q ≠ 0) :
    B0i q (capLB0_v1 q) = capLB0_v2 q := by
  stepTac

@[simp] def capLB0_v3 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((q^4 - q^2 + 1) / q^2), ((1 - q^2) / q)]

theorem capLB0_step3 (q : R) (hq : q ≠ 0) :
    B0i q (capLB0_v2 q) = capLB0_v3 q := by
  stepTac

@[simp] def capLB0_v4 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((q^6 - q^2 + 1) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2)]

theorem capLB0_step4 (q : R) (hq : q ≠ 0) :
    B1i q (capLB0_v3 q) = capLB0_v4 q := by
  stepTac

@[simp] def capLB0_v5 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capLB0_step5 (q : R) (hq : q ≠ 0) :
    B2i q (capLB0_v4 q) = capLB0_v5 q := by
  stepTac

@[simp] def capLB0_v6 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capLB0_step6 (q : R) (hq : q ≠ 0) :
    B1i q (capLB0_v5 q) = capLB0_v6 q := by
  stepTac

@[simp] def capLB0_v7 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capLB0_step7 (q : R) (hq : q ≠ 0) :
    B0 q (capLB0_v6 q) = capLB0_v7 q := by
  stepTac

@[simp] def capLB0_v8 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capLB0_step8 (q : R) (hq : q ≠ 0) :
    B1i q (capLB0_v7 q) = capLB0_v8 q := by
  stepTac

@[simp] def capLB0_v9 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capLB0_step9 (q : R) (hq : q ≠ 0) :
    B0 q (capLB0_v8 q) = capLB0_v9 q := by
  stepTac

@[simp] def capLB0_v10 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capLB0_step10 (q : R) (hq : q ≠ 0) :
    B1i q (capLB0_v9 q) = capLB0_v10 q := by
  stepTac

@[simp] def capLB0_v11 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capLB0_step11 (q : R) (hq : q ≠ 0) :
    B0 q (capLB0_v10 q) = capLB0_v11 q := by
  stepTac



@[simp] def capLB1_v0 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem capLB1_step0 (q : R) (hq : q ≠ 0) :
    B2i q (Pi.single 1 1) = capLB1_v0 q := by
  stepTac

@[simp] def capLB1_v1 (q : R) : Fin 4 → R := ![((1) / q), (0), (0), (0)]

theorem capLB1_step1 (q : R) (hq : q ≠ 0) :
    B1i q (capLB1_v0 q) = capLB1_v1 q := by
  stepTac

@[simp] def capLB1_v2 (q : R) : Fin 4 → R := ![((1) / q^2), (0), (0), (0)]

theorem capLB1_step2 (q : R) (hq : q ≠ 0) :
    B0i q (capLB1_v1 q) = capLB1_v2 q := by
  stepTac

@[simp] def capLB1_v3 (q : R) : Fin 4 → R := ![((1) / q^3), (0), (0), (0)]

theorem capLB1_step3 (q : R) (hq : q ≠ 0) :
    B0i q (capLB1_v2 q) = capLB1_v3 q := by
  stepTac

@[simp] def capLB1_v4 (q : R) : Fin 4 → R := ![((1) / q^4), (0), (0), (0)]

theorem capLB1_step4 (q : R) (hq : q ≠ 0) :
    B1i q (capLB1_v3 q) = capLB1_v4 q := by
  stepTac

@[simp] def capLB1_v5 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((1) / q^4), (0), (0)]

theorem capLB1_step5 (q : R) (hq : q ≠ 0) :
    B2i q (capLB1_v4 q) = capLB1_v5 q := by
  stepTac

@[simp] def capLB1_v6 (q : R) : Fin 4 → R := ![((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1) / q^4), (0)]

theorem capLB1_step6 (q : R) (hq : q ≠ 0) :
    B1i q (capLB1_v5 q) = capLB1_v6 q := by
  stepTac

@[simp] def capLB1_v7 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((1 - q^2) / q^4), (0), ((1) / q^4)]

theorem capLB1_step7 (q : R) (hq : q ≠ 0) :
    B0 q (capLB1_v6 q) = capLB1_v7 q := by
  stepTac

@[simp] def capLB1_v8 (q : R) : Fin 4 → R := ![((1 - q^2) / q^6), ((q^4 - 2*q^2 + 1) / q^5), ((1 - q^2) / q^4), ((1) / q^5)]

theorem capLB1_step8 (q : R) (hq : q ≠ 0) :
    B1i q (capLB1_v7 q) = capLB1_v8 q := by
  stepTac

@[simp] def capLB1_v9 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((q^4 - 2*q^2 + 1) / q^4), ((1) / q^5), ((-q^4 + 2*q^2 - 1) / q^6)]

theorem capLB1_step9 (q : R) (hq : q ≠ 0) :
    B0 q (capLB1_v8 q) = capLB1_v9 q := by
  stepTac

@[simp] def capLB1_v10 (q : R) : Fin 4 → R := ![((1 - q^2) / q^6), ((-q^6 + 3*q^4 - 3*q^2 + 2) / q^5), ((q^4 - 2*q^2 + 1) / q^4), ((-q^4 + 2*q^2 - 1) / q^7)]

theorem capLB1_step10 (q : R) (hq : q ≠ 0) :
    B1i q (capLB1_v9 q) = capLB1_v10 q := by
  stepTac

@[simp] def capLB1_v11 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((-q^6 + 3*q^4 - 3*q^2 + 2) / q^4), ((-q^4 + 2*q^2 - 1) / q^7), ((q^8 - 3*q^6 + 4*q^4 - 3*q^2 + 1) / q^8)]

theorem capLB1_step11 (q : R) (hq : q ≠ 0) :
    B0 q (capLB1_v10 q) = capLB1_v11 q := by
  stepTac



@[simp] def capLB2_v0 (q : R) : Fin 4 → R := ![(0), (0), ((1) / q), (0)]

theorem capLB2_step0 (q : R) (hq : q ≠ 0) :
    B2i q (Pi.single 2 1) = capLB2_v0 q := by
  stepTac

@[simp] def capLB2_v1 (q : R) : Fin 4 → R := ![(0), ((1) / q), (0), (0)]

theorem capLB2_step1 (q : R) (hq : q ≠ 0) :
    B1i q (capLB2_v0 q) = capLB2_v1 q := by
  stepTac

@[simp] def capLB2_v2 (q : R) : Fin 4 → R := ![(0), ((1) / q^2), (0), (0)]

theorem capLB2_step2 (q : R) (hq : q ≠ 0) :
    B0i q (capLB2_v1 q) = capLB2_v2 q := by
  stepTac

@[simp] def capLB2_v3 (q : R) : Fin 4 → R := ![(0), ((1) / q^3), (0), (0)]

theorem capLB2_step3 (q : R) (hq : q ≠ 0) :
    B0i q (capLB2_v2 q) = capLB2_v3 q := by
  stepTac

@[simp] def capLB2_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) / q^4), ((1) / q^3), (0)]

theorem capLB2_step4 (q : R) (hq : q ≠ 0) :
    B1i q (capLB2_v3 q) = capLB2_v4 q := by
  stepTac

@[simp] def capLB2_v5 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), (0), ((1) / q^4), (0)]

theorem capLB2_step5 (q : R) (hq : q ≠ 0) :
    B2i q (capLB2_v4 q) = capLB2_v5 q := by
  stepTac

@[simp] def capLB2_v6 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((1) / q^4), (0), (0)]

theorem capLB2_step6 (q : R) (hq : q ≠ 0) :
    B1i q (capLB2_v5 q) = capLB2_v6 q := by
  stepTac

@[simp] def capLB2_v7 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1) / q^3), (0), (0)]

theorem capLB2_step7 (q : R) (hq : q ≠ 0) :
    B0 q (capLB2_v6 q) = capLB2_v7 q := by
  stepTac

@[simp] def capLB2_v8 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1) / q^3), (0)]

theorem capLB2_step8 (q : R) (hq : q ≠ 0) :
    B1i q (capLB2_v7 q) = capLB2_v8 q := by
  stepTac

@[simp] def capLB2_v9 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), (0), ((1) / q^3)]

theorem capLB2_step9 (q : R) (hq : q ≠ 0) :
    B0 q (capLB2_v8 q) = capLB2_v9 q := by
  stepTac

@[simp] def capLB2_v10 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((q^4 - 2*q^2 + 1) / q^4), ((1 - q^2) / q^3), ((1) / q^4)]

theorem capLB2_step10 (q : R) (hq : q ≠ 0) :
    B1i q (capLB2_v9 q) = capLB2_v10 q := by
  stepTac

@[simp] def capLB2_v11 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((q^4 - 2*q^2 + 1) / q^3), ((1) / q^4), ((-q^4 + 2*q^2 - 1) / q^5)]

theorem capLB2_step11 (q : R) (hq : q ≠ 0) :
    B0 q (capLB2_v10 q) = capLB2_v11 q := by
  stepTac



@[simp] def capLB3_v0 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) / q)]

theorem capLB3_step0 (q : R) (hq : q ≠ 0) :
    B2i q (Pi.single 3 1) = capLB3_v0 q := by
  stepTac

@[simp] def capLB3_v1 (q : R) : Fin 4 → R := ![(0), (0), (0), ((1) / q^2)]

theorem capLB3_step1 (q : R) (hq : q ≠ 0) :
    B1i q (capLB3_v0 q) = capLB3_v1 q := by
  stepTac

@[simp] def capLB3_v2 (q : R) : Fin 4 → R := ![(0), (0), ((1) / q^2), (0)]

theorem capLB3_step2 (q : R) (hq : q ≠ 0) :
    B0i q (capLB3_v1 q) = capLB3_v2 q := by
  stepTac

@[simp] def capLB3_v3 (q : R) : Fin 4 → R := ![(0), (0), ((1 - q^2) / q^3), ((1) / q^2)]

theorem capLB3_step3 (q : R) (hq : q ≠ 0) :
    B0i q (capLB3_v2 q) = capLB3_v3 q := by
  stepTac

@[simp] def capLB3_v4 (q : R) : Fin 4 → R := ![(0), ((1 - q^2) / q^3), (0), ((1) / q^3)]

theorem capLB3_step4 (q : R) (hq : q ≠ 0) :
    B1i q (capLB3_v3 q) = capLB3_v4 q := by
  stepTac

@[simp] def capLB3_v5 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), (0), (0), ((1) / q^4)]

theorem capLB3_step5 (q : R) (hq : q ≠ 0) :
    B2i q (capLB3_v4 q) = capLB3_v5 q := by
  stepTac

@[simp] def capLB3_v6 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), (0), (0), ((1) / q^5)]

theorem capLB3_step6 (q : R) (hq : q ≠ 0) :
    B1i q (capLB3_v5 q) = capLB3_v6 q := by
  stepTac

@[simp] def capLB3_v7 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), (0), ((1) / q^5), ((q^2 - 1) / q^6)]

theorem capLB3_step7 (q : R) (hq : q ≠ 0) :
    B0 q (capLB3_v6 q) = capLB3_v7 q := by
  stepTac

@[simp] def capLB3_v8 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1) / q^5), (0), ((q^2 - 1) / q^7)]

theorem capLB3_step8 (q : R) (hq : q ≠ 0) :
    B1i q (capLB3_v7 q) = capLB3_v8 q := by
  stepTac

@[simp] def capLB3_v9 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1) / q^4), ((q^2 - 1) / q^7), ((q^4 - 2*q^2 + 1) / q^8)]

theorem capLB3_step9 (q : R) (hq : q ≠ 0) :
    B0 q (capLB3_v8 q) = capLB3_v9 q := by
  stepTac

@[simp] def capLB3_v10 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((-q^4 + 2*q^2 - 1) / q^7), ((1) / q^4), ((q^4 - 2*q^2 + 1) / q^9)]

theorem capLB3_step10 (q : R) (hq : q ≠ 0) :
    B1i q (capLB3_v9 q) = capLB3_v10 q := by
  stepTac

@[simp] def capLB3_v11 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((-q^4 + 2*q^2 - 1) / q^6), ((q^4 - 2*q^2 + 1) / q^9), ((2*q^6 - 3*q^4 + 3*q^2 - 1) / q^10)]

theorem capLB3_step11 (q : R) (hq : q ≠ 0) :
    B0 q (capLB3_v10 q) = capLB3_v11 q := by
  stepTac



@[simp] def capRA0_v0 (q : R) : Fin 4 → R := ![((1 - q^2) / q), (1), (0), (0)]

theorem capRA0_step0 (q : R) (hq : q ≠ 0) :
    A0i q (Pi.single 0 1) = capRA0_v0 q := by
  stepTac

@[simp] def capRA0_v1 (q : R) : Fin 4 → R := ![((1 - q^2) / q^2), ((1 - q^2) / q), (1), (0)]

theorem capRA0_step1 (q : R) (hq : q ≠ 0) :
    A1i q (capRA0_v0 q) = capRA0_v1 q := by
  stepTac

@[simp] def capRA0_v2 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capRA0_step2 (q : R) (hq : q ≠ 0) :
    A2i q (capRA0_v1 q) = capRA0_v2 q := by
  stepTac

@[simp] def capRA0_v3 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((q^4 - q^2 + 1) / q^2), ((1 - q^2) / q)]

theorem capRA0_step3 (q : R) (hq : q ≠ 0) :
    A2i q (capRA0_v2 q) = capRA0_v3 q := by
  stepTac

@[simp] def capRA0_v4 (q : R) : Fin 4 → R := ![((1 - q^2) / q^5), ((q^6 - q^2 + 1) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2)]

theorem capRA0_step4 (q : R) (hq : q ≠ 0) :
    A1i q (capRA0_v3 q) = capRA0_v4 q := by
  stepTac

@[simp] def capRA0_v5 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capRA0_step5 (q : R) (hq : q ≠ 0) :
    A0i q (capRA0_v4 q) = capRA0_v5 q := by
  stepTac

@[simp] def capRA0_v6 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capRA0_step6 (q : R) (hq : q ≠ 0) :
    A2i q (capRA0_v5 q) = capRA0_v6 q := by
  stepTac

@[simp] def capRA0_v7 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capRA0_step7 (q : R) (hq : q ≠ 0) :
    A1 q (capRA0_v6 q) = capRA0_v7 q := by
  stepTac

@[simp] def capRA0_v8 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capRA0_step8 (q : R) (hq : q ≠ 0) :
    A2i q (capRA0_v7 q) = capRA0_v8 q := by
  stepTac

@[simp] def capRA0_v9 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capRA0_step9 (q : R) (hq : q ≠ 0) :
    A1 q (capRA0_v8 q) = capRA0_v9 q := by
  stepTac

@[simp] def capRA0_v10 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^7), ((1 - q^2) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4)]

theorem capRA0_step10 (q : R) (hq : q ≠ 0) :
    A2i q (capRA0_v9 q) = capRA0_v10 q := by
  stepTac

@[simp] def capRA0_v11 (q : R) : Fin 4 → R := ![((q^8 - q^2 + 1) / q^6), ((1 - q^2) / q^5), ((1 - q^2) / q^4), ((1 - q^2) / q^3)]

theorem capRA0_step11 (q : R) (hq : q ≠ 0) :
    A1 q (capRA0_v10 q) = capRA0_v11 q := by
  stepTac



@[simp] def capRB3_v0 (q : R) : Fin 4 → R := ![(0), (0), (1), (0)]

theorem capRB3_step0 (q : R) (hq : q ≠ 0) :
    B0i q (Pi.single 3 1) = capRB3_v0 q := by
  stepTac

@[simp] def capRB3_v1 (q : R) : Fin 4 → R := ![(0), (1), (0), (0)]

theorem capRB3_step1 (q : R) (hq : q ≠ 0) :
    B1i q (capRB3_v0 q) = capRB3_v1 q := by
  stepTac

@[simp] def capRB3_v2 (q : R) : Fin 4 → R := ![(1), (0), (0), (0)]

theorem capRB3_step2 (q : R) (hq : q ≠ 0) :
    B2i q (capRB3_v1 q) = capRB3_v2 q := by
  stepTac

@[simp] def capRB3_v3 (q : R) : Fin 4 → R := ![((1 - q^2) / q), (1), (0), (0)]

theorem capRB3_step3 (q : R) (hq : q ≠ 0) :
    B2i q (capRB3_v2 q) = capRB3_v3 q := by
  stepTac

@[simp] def capRB3_v4 (q : R) : Fin 4 → R := ![((1 - q^2) / q^2), ((1 - q^2) / q), (1), (0)]

theorem capRB3_step4 (q : R) (hq : q ≠ 0) :
    B1i q (capRB3_v3 q) = capRB3_v4 q := by
  stepTac

@[simp] def capRB3_v5 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capRB3_step5 (q : R) (hq : q ≠ 0) :
    B0i q (capRB3_v4 q) = capRB3_v5 q := by
  stepTac

@[simp] def capRB3_v6 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capRB3_step6 (q : R) (hq : q ≠ 0) :
    B2i q (capRB3_v5 q) = capRB3_v6 q := by
  stepTac

@[simp] def capRB3_v7 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capRB3_step7 (q : R) (hq : q ≠ 0) :
    B1 q (capRB3_v6 q) = capRB3_v7 q := by
  stepTac

@[simp] def capRB3_v8 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capRB3_step8 (q : R) (hq : q ≠ 0) :
    B2i q (capRB3_v7 q) = capRB3_v8 q := by
  stepTac

@[simp] def capRB3_v9 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capRB3_step9 (q : R) (hq : q ≠ 0) :
    B1 q (capRB3_v8 q) = capRB3_v9 q := by
  stepTac

@[simp] def capRB3_v10 (q : R) : Fin 4 → R := ![((1 - q^2) / q^4), ((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1) / q)]

theorem capRB3_step10 (q : R) (hq : q ≠ 0) :
    B2i q (capRB3_v9 q) = capRB3_v10 q := by
  stepTac

@[simp] def capRB3_v11 (q : R) : Fin 4 → R := ![((1 - q^2) / q^3), ((1 - q^2) / q^2), ((1 - q^2) / q), (1)]

theorem capRB3_step11 (q : R) (hq : q ≠ 0) :
    B1 q (capRB3_v10 q) = capRB3_v11 q := by
  stepTac



/-! ### Chaining the steps: matrix entries of the capture words -/

theorem wordA_nil (q : R) : wordA q [] = 1 := rfl
theorem wordB_nil (q : R) : wordB q [] = 1 := rfl

theorem capLA3_col (q : R) (hq : q ≠ 0) :
    wordA q capL (Pi.single 3 1) = capLA3_v11 q := by
  simp only [capL, wordA_mulVec_cons, wordA_nil, Module.End.one_apply, gA]
  rw [capLA3_step0 q hq, capLA3_step1 q hq, capLA3_step2 q hq, capLA3_step3 q hq, capLA3_step4 q hq, capLA3_step5 q hq, capLA3_step6 q hq, capLA3_step7 q hq, capLA3_step8 q hq, capLA3_step9 q hq, capLA3_step10 q hq, capLA3_step11 q hq]

theorem capLB0_col (q : R) (hq : q ≠ 0) :
    wordB q capL (Pi.single 0 1) = capLB0_v11 q := by
  simp only [capL, wordB_mulVec_cons, wordB_nil, Module.End.one_apply, gB]
  rw [capLB0_step0 q hq, capLB0_step1 q hq, capLB0_step2 q hq, capLB0_step3 q hq, capLB0_step4 q hq, capLB0_step5 q hq, capLB0_step6 q hq, capLB0_step7 q hq, capLB0_step8 q hq, capLB0_step9 q hq, capLB0_step10 q hq, capLB0_step11 q hq]

theorem capLB1_col (q : R) (hq : q ≠ 0) :
    wordB q capL (Pi.single 1 1) = capLB1_v11 q := by
  simp only [capL, wordB_mulVec_cons, wordB_nil, Module.End.one_apply, gB]
  rw [capLB1_step0 q hq, capLB1_step1 q hq, capLB1_step2 q hq, capLB1_step3 q hq, capLB1_step4 q hq, capLB1_step5 q hq, capLB1_step6 q hq, capLB1_step7 q hq, capLB1_step8 q hq, capLB1_step9 q hq, capLB1_step10 q hq, capLB1_step11 q hq]

theorem capLB2_col (q : R) (hq : q ≠ 0) :
    wordB q capL (Pi.single 2 1) = capLB2_v11 q := by
  simp only [capL, wordB_mulVec_cons, wordB_nil, Module.End.one_apply, gB]
  rw [capLB2_step0 q hq, capLB2_step1 q hq, capLB2_step2 q hq, capLB2_step3 q hq, capLB2_step4 q hq, capLB2_step5 q hq, capLB2_step6 q hq, capLB2_step7 q hq, capLB2_step8 q hq, capLB2_step9 q hq, capLB2_step10 q hq, capLB2_step11 q hq]

theorem capLB3_col (q : R) (hq : q ≠ 0) :
    wordB q capL (Pi.single 3 1) = capLB3_v11 q := by
  simp only [capL, wordB_mulVec_cons, wordB_nil, Module.End.one_apply, gB]
  rw [capLB3_step0 q hq, capLB3_step1 q hq, capLB3_step2 q hq, capLB3_step3 q hq, capLB3_step4 q hq, capLB3_step5 q hq, capLB3_step6 q hq, capLB3_step7 q hq, capLB3_step8 q hq, capLB3_step9 q hq, capLB3_step10 q hq, capLB3_step11 q hq]

theorem capRA0_col (q : R) (hq : q ≠ 0) :
    wordA q capR (Pi.single 0 1) = capRA0_v11 q := by
  simp only [capR, wordA_mulVec_cons, wordA_nil, Module.End.one_apply, gA]
  rw [capRA0_step0 q hq, capRA0_step1 q hq, capRA0_step2 q hq, capRA0_step3 q hq, capRA0_step4 q hq, capRA0_step5 q hq, capRA0_step6 q hq, capRA0_step7 q hq, capRA0_step8 q hq, capRA0_step9 q hq, capRA0_step10 q hq, capRA0_step11 q hq]

theorem capRB3_col (q : R) (hq : q ≠ 0) :
    wordB q capR (Pi.single 3 1) = capRB3_v11 q := by
  simp only [capR, wordB_mulVec_cons, wordB_nil, Module.End.one_apply, gB]
  rw [capRB3_step0 q hq, capRB3_step1 q hq, capRB3_step2 q hq, capRB3_step3 q hq, capRB3_step4 q hq, capRB3_step5 q hq, capRB3_step6 q hq, capRB3_step7 q hq, capRB3_step8 q hq, capRB3_step9 q hq, capRB3_step10 q hq, capRB3_step11 q hq]

/-- Proton left: `W_A 3 3 = 1`. -/
theorem capL_WA33 (q : R) (hq : q ≠ 0) : ent (wordA q capL) 3 3 = 1 := by
  rw [ent, capLA3_col q hq]; simp [capLA3_v11]

/-- Proton left: `W_B 0 0 = (q⁸ − q² + 1)/q⁶`. -/
theorem capL_WB00 (q : R) (hq : q ≠ 0) : ent (wordB q capL) 0 0 = (q ^ 8 - q ^ 2 + 1) / q ^ 6 := by
  rw [ent, capLB0_col q hq]; simp [capLB0_v11]

/-- **Proton left: `S = −(q² − 1)²(q⁴ + q² + 1)/q⁶ = −h²[3]_q/q²`.** -/
theorem capL_S (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    FplusL (wordB q capL) + FminusL (wordA q capL)
      = -((q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1)) / q ^ 6 := by
  rw [S_eq_entry_diff q hq h3, capL_WA33 q hq, capL_WB00 q hq]
  try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  first
    | ring1
    | linear_combination (-(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq
    | linear_combination (q⁻¹^4*(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)*(q^6 - 3*q^4 + 3*q^2 - 3)) * mul_inv_cancel₀ hq
    | linear_combination ((q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq

/-- `S` in terms of `h = q − q⁻¹` and `[3]_q = q² + 1 + q⁻²`. -/
theorem capL_S_h (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    FplusL (wordB q capL) + FminusL (wordA q capL)
      = -((q - q⁻¹) ^ 2 * (q ^ 2 + 1 + q⁻¹ ^ 2)) / q ^ 2 := by
  rw [capL_S q hq h3]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q⁻¹^2*(q^7*q⁻¹^3 + q^6*q⁻¹^2 - q^5*q⁻¹^3 + q^5*q⁻¹ - q^4*q⁻¹^2
      + q^4 - q^3*q⁻¹ + q^2 - q*q⁻¹^3 - 2*q*q⁻¹ + q⁻¹^2)) * (mul_inv_cancel₀ hq)

/-- **`F(O₊; W_L) = −P(q)/q¹⁰`**, `P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`. -/
theorem capL_Fplus (q : R) (hq : q ≠ 0) :
    FplusL (wordB q capL)
      = -(q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) / q ^ 10 := by
  simp only [FplusL]
  rw [ent, ent,
    ent, capLB1_col q hq, capLB2_col q hq, capLB3_col q hq]
  simp [capLB1_v11, capLB2_v11, capLB3_v11]
  try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  first
    | ring1
    | linear_combination (-(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq
    | linear_combination (q⁻¹^4*(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)*(q^6 - 3*q^4 + 3*q^2 - 3)) * mul_inv_cancel₀ hq
    | linear_combination ((q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq

/-- **Placement mirror, proton right: `S = +(q² − 1)²(q⁴ + q² + 1)/q⁶`.** -/
theorem capR_S (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (ent (wordB q capR) 0 0 + ent (wordB q capR) 1 1 + ent (wordB q capR) 2 2)
      - (ent (wordA q capR) 1 1 + ent (wordA q capR) 2 2 + ent (wordA q capR) 3 3)
      = (q ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) / q ^ 6 := by
  rw [S_eq_entry_diff_right q hq h3, ent,
    ent, capRA0_col q hq, capRB3_col q hq]
  simp [capRA0_v11, capRB3_v11]
  try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  first
    | ring1
    | linear_combination (-(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq
    | linear_combination (q⁻¹^4*(q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)*(q^6 - 3*q^4 + 3*q^2 - 3)) * mul_inv_cancel₀ hq
    | linear_combination ((q⁻¹*q + 1)*(q⁻¹^2*q^2 - q⁻¹*q + 1)*(q⁻¹^2*q^2 + q⁻¹*q + 1)) * mul_inv_cancel₀ hq

/-- **Chirality × placement sign:** the two placements give opposite `S`. -/
theorem capL_S_add_capR_S (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (FplusL (wordB q capL) + FminusL (wordA q capL))
      + ((ent (wordB q capR) 0 0 + ent (wordB q capR) 1 1 + ent (wordB q capR) 2 2)
        - (ent (wordA q capR) 1 1 + ent (wordA q capR) 2 2 + ent (wordA q capR) 3 3)) = 0 := by
  rw [capL_S q hq h3, capR_S q hq h3]; ring



/-! ### The full sixteen-dimensional space: the weight-space reduction (D1)

Basis states of `(C²)^{⊗4}` are indexed by `s : Fin 16`; bit `j` of `s` is the spin on strand `j`
(`false` = zero, `true` = one). `gen16 q i` is `Ř` on strands `i, i + 1` exactly as in the module
docstring. The one-zero states are `idxA k` (the zero on strand `k`) and the one-one states are
`idxB k` (the one on strand `3 - k`). -/

/-- The kernel of `Ř` on strands `i, i+1` of `(C²)^{⊗4}` (column `s` is `Ř e_s`). -/
def gen16K (q : R) (i : ℕ) : Fin 16 → Fin 16 → R := fun t s =>
  if s.val.testBit i = s.val.testBit (i + 1) then (if t = s then q else 0)
  else if s.val.testBit i = false then (if t.val = s.val ^^^ (3 <<< i) then 1 else 0)
  else (if t.val = s.val ^^^ (3 <<< i) then 1 else 0) + (if t = s then q - q⁻¹ else 0)

/-- `Ř` on strands `i, i+1` of `(C²)^{⊗4}`. -/
def gen16 (q : R) (i : ℕ) : Module.End R (Fin 16 → R) := kop (gen16K q i)

/-- A letter on the full space; the inverse crossing is `σ_i⁻¹ = σ_i − h` (Hecke relation). -/
def g16 (q : R) : Letter → Module.End R (Fin 16 → R)
  | (i, false) => gen16 q i.val
  | (i, true) => gen16 q i.val - (q - q⁻¹) • 1

/-- A braid word on the full space. -/
def word16 (q : R) : List Letter → Module.End R (Fin 16 → R)
  | [] => 1
  | l :: w => g16 q l * word16 q w

/-- The zero on strand `k`. -/
def idxA : Fin 4 → Fin 16 := ![14, 13, 11, 7]
/-- The one on strand `3 - k`. -/
def idxB : Fin 4 → Fin 16 := ![8, 4, 2, 1]

theorem idxA_0 : idxA 0 = 14 := rfl
theorem idxA_1 : idxA 1 = 13 := rfl
theorem idxA_2 : idxA 2 = 11 := rfl
theorem idxA_3 : idxA 3 = 7 := rfl
theorem idxB_0 : idxB 0 = 8 := rfl
theorem idxB_1 : idxB 1 = 4 := rfl
theorem idxB_2 : idxB 2 = 2 := rfl
theorem idxB_3 : idxB 3 = 1 := rfl

/-- Kernel of the inclusion of the one-zero weight space. -/
def eaK : Fin 16 → Fin 4 → R := fun s k => if s = idxA k then 1 else 0
/-- Kernel of the inclusion of the one-one weight space. -/
def ebK : Fin 16 → Fin 4 → R := fun s k => if s = idxB k then 1 else 0

/-- Inclusion of the one-zero weight space. -/
def EA : (Fin 4 → R) →ₗ[R] (Fin 16 → R) := kop eaK
/-- Inclusion of the one-one weight space. -/
def EB : (Fin 4 → R) →ₗ[R] (Fin 16 → R) := kop ebK

theorem EA_single (k : Fin 4) : EA (Pi.single k (1 : R)) = Pi.single (idxA k) 1 := by
  funext s
  simp only [EA, kop_apply, eaK, Pi.single_apply, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem EB_single (k : Fin 4) : EB (Pi.single k (1 : R)) = Pi.single (idxB k) 1 := by
  funext s
  simp only [EB, kop_apply, ebK, Pi.single_apply, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem EA_apply_idxA (v : Fin 4 → R) (k : Fin 4) : EA v (idxA k) = v k := by
  simp only [EA, kop_apply, eaK, Fin.sum_univ_four]
  fin_cases k <;> simp [idxA]

theorem EB_apply_idxB (v : Fin 4 → R) (k : Fin 4) : EB v (idxB k) = v k := by
  simp only [EB, kop_apply, ebK, Fin.sum_univ_four]
  fin_cases k <;> simp [idxB]

theorem mul_EA (M : Module.End R (Fin 16 → R)) (s : Fin 16) (k : Fin 4) :
    ent (M ∘ₗ EA) s k = ent M s (idxA k) := by
  simp only [ent, LinearMap.comp_apply, EA_single]

theorem mul_EB (M : Module.End R (Fin 16 → R)) (s : Fin 16) (k : Fin 4) :
    ent (M ∘ₗ EB) s k = ent M s (idxB k) := by
  simp only [ent, LinearMap.comp_apply, EB_single]

theorem EA_mul_apply (M : Module.End R (Fin 4 → R)) (k : Fin 4) :
    ent (EA ∘ₗ M) (idxA k) k = ent M k k := by
  simp only [ent, LinearMap.comp_apply, EA_apply_idxA]

theorem EB_mul_apply (M : Module.End R (Fin 4 → R)) (k : Fin 4) :
    ent (EB ∘ₗ M) (idxB k) k = ent M k k := by
  simp only [ent, LinearMap.comp_apply, EB_apply_idxB]

theorem kmul_eaK (M : Fin 16 → Fin 16 → R) (s : Fin 16) (k : Fin 4) :
    kmul M eaK s k = M s (idxA k) := by
  simp [kmul, eaK]

theorem kmul_ebK (M : Fin 16 → Fin 16 → R) (s : Fin 16) (k : Fin 4) :
    kmul M ebK s k = M s (idxB k) := by
  simp [kmul, ebK]

set_option hygiene false in
macro "embTac" : tactic => `(tactic| (
  simp only [gen16, EA, EB, A0, A1, A2, B0, B1, B2, kop_comp]
  congr 1; funext s k
  first | rw [kmul_eaK] | rw [kmul_ebK]
  simp only [kmul, Fin.sum_univ_four]
  fin_cases s <;> fin_cases k <;> simp +decide [gen16K, eaK, ebK, idxA, idxB]))

theorem embA0 (q : R) : gen16 q 0 ∘ₗ EA = EA ∘ₗ A0 q := by embTac
theorem embA1 (q : R) : gen16 q 1 ∘ₗ EA = EA ∘ₗ A1 q := by embTac
theorem embA2 (q : R) : gen16 q 2 ∘ₗ EA = EA ∘ₗ A2 q := by embTac
theorem embB0 (q : R) : gen16 q 0 ∘ₗ EB = EB ∘ₗ B0 q := by embTac
theorem embB1 (q : R) : gen16 q 1 ∘ₗ EB = EB ∘ₗ B1 q := by embTac
theorem embB2 (q : R) : gen16 q 2 ∘ₗ EB = EB ∘ₗ B2 q := by embTac

theorem A0i_eq (q : R) (hq : q ≠ 0) : A0i q = A0 q - (q - q⁻¹) • 1 := by matTac
theorem A1i_eq (q : R) (hq : q ≠ 0) : A1i q = A1 q - (q - q⁻¹) • 1 := by matTac
theorem A2i_eq (q : R) (hq : q ≠ 0) : A2i q = A2 q - (q - q⁻¹) • 1 := by matTac
theorem B0i_eq (q : R) (hq : q ≠ 0) : B0i q = B0 q - (q - q⁻¹) • 1 := by matTac
theorem B1i_eq (q : R) (hq : q ≠ 0) : B1i q = B1 q - (q - q⁻¹) • 1 := by matTac
theorem B2i_eq (q : R) (hq : q ≠ 0) : B2i q = B2 q - (q - q⁻¹) • 1 := by matTac

/-- An intertwining relation survives the Hecke shift `X ↦ X − c`. -/
theorem comp_shift {m n : Type*} (E : (n → R) →ₗ[R] (m → R)) (X : Module.End R (m → R))
    (Y : Module.End R (n → R)) (c : R) (h : X ∘ₗ E = E ∘ₗ Y) :
    (X - c • 1) ∘ₗ E = E ∘ₗ (Y - c • 1) := by
  rw [LinearMap.sub_comp, LinearMap.smul_comp, LinearMap.comp_sub, LinearMap.comp_smul, h]
  rfl

theorem embA_letter (q : R) (hq : q ≠ 0) (l : Letter) :
    g16 q l ∘ₗ EA = EA ∘ₗ gA q l := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;> simp only [g16, gA]
  · exact embA0 q
  · rw [A0i_eq q hq]; exact comp_shift _ _ _ _ (embA0 q)
  · exact embA1 q
  · rw [A1i_eq q hq]; exact comp_shift _ _ _ _ (embA1 q)
  · exact embA2 q
  · rw [A2i_eq q hq]; exact comp_shift _ _ _ _ (embA2 q)

theorem embA_word (q : R) (hq : q ≠ 0) (w : List Letter) :
    word16 q w ∘ₗ EA = EA ∘ₗ wordA q w := by
  induction w with
  | nil => rfl
  | cons l w ih =>
    simp only [word16, wordA, Module.End.mul_eq_comp]
    rw [LinearMap.comp_assoc, ih, ← LinearMap.comp_assoc, embA_letter q hq l, LinearMap.comp_assoc]

/-- The diagonal of a word on the full space, at a weight-space state, is the weight-space diagonal. -/
theorem diagA (q : R) (hq : q ≠ 0) (w : List Letter) (k : Fin 4) :
    ent (word16 q w) (idxA k) (idxA k) = ent (wordA q w) k k := by
  rw [← mul_EA (word16 q w) (idxA k) k, embA_word q hq w, EA_mul_apply]

theorem embB_letter (q : R) (hq : q ≠ 0) (l : Letter) :
    g16 q l ∘ₗ EB = EB ∘ₗ gB q l := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;> simp only [g16, gB]
  · exact embB0 q
  · rw [B0i_eq q hq]; exact comp_shift _ _ _ _ (embB0 q)
  · exact embB1 q
  · rw [B1i_eq q hq]; exact comp_shift _ _ _ _ (embB1 q)
  · exact embB2 q
  · rw [B2i_eq q hq]; exact comp_shift _ _ _ _ (embB2 q)

theorem embB_word (q : R) (hq : q ≠ 0) (w : List Letter) :
    word16 q w ∘ₗ EB = EB ∘ₗ wordB q w := by
  induction w with
  | nil => rfl
  | cons l w ih =>
    simp only [word16, wordB, Module.End.mul_eq_comp]
    rw [LinearMap.comp_assoc, ih, ← LinearMap.comp_assoc, embB_letter q hq l, LinearMap.comp_assoc]

/-- The diagonal of a word on the full space, at a weight-space state, is the weight-space diagonal. -/
theorem diagB (q : R) (hq : q ≠ 0) (w : List Letter) (k : Fin 4) :
    ent (word16 q w) (idxB k) (idxB k) = ent (wordB q w) k k := by
  rw [← mul_EB (word16 q w) (idxB k) k, embB_word q hq w, EB_mul_apply]

/-! ### The functional on the full space -/

/-- Number of zeros (`false` bits) among strands `0, …, n-1` of the basis state `s`. -/
def zerosBelow (n : ℕ) (s : Fin 16) : ℕ := ((List.range n).filter (fun j => !s.val.testBit j)).length
/-- Table of `zerosBelow 4`, checked by `decide`. -/
def zTab : Fin 16 → ℕ := ![4, 3, 3, 2, 3, 2, 2, 1, 3, 2, 2, 1, 2, 1, 1, 0]
/-- Table of `zerosBelow 3`. -/
def pTab : Fin 16 → ℕ := ![3, 2, 2, 1, 2, 1, 1, 0, 3, 2, 2, 1, 2, 1, 1, 0]
theorem zeros4_eq : ∀ s, zerosBelow 4 s = zTab s := by decide
theorem zeros3_eq : ∀ s, zerosBelow 3 s = pTab s := by decide
/-- `F(O₊) = tr(T³ · W · Π_{O₊})` on the full space: `O₊` = the three proton strands carry two
zeros, `T³ = (#0 − #1)/2 = z − 2`. -/
def Fplus16 (W : Module.End R (Fin 16 → R)) : R :=
  ∑ s, if zerosBelow 3 s = 2 then (((zerosBelow 4 s : ℕ) : R) - 2) * ent W s s else 0
/-- `F(O₋)`: the proton strands carry one zero. -/
def Fminus16 (W : Module.End R (Fin 16 → R)) : R :=
  ∑ s, if zerosBelow 3 s = 1 then (((zerosBelow 4 s : ℕ) : R) - 2) * ent W s s else 0
theorem Fplus16_eq (W : Module.End R (Fin 16 → R)) :
    Fplus16 W = ent W 1 1 + ent W 2 2 + ent W 4 4 := by
  simp only [Fplus16, zeros4_eq, zeros3_eq, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [zTab, pTab, Fin.succ]
  norm_num; ring
theorem Fminus16_eq (W : Module.End R (Fin 16 → R)) :
    Fminus16 W = -(ent W 14 14 + ent W 13 13 + ent W 11 11) := by
  simp only [Fminus16, zeros4_eq, zeros3_eq, Fin.sum_univ_succ, Fin.sum_univ_zero]
  simp [zTab, pTab, Fin.succ]
  norm_num

/-- **D1 (weight reduction), proton on strands `0–2`.** On the full sixteen-dimensional space,
`F(O₊) + F(O₋)` of any braid word equals the weight-space expression used above. -/
theorem F16_reduction (q : R) (hq : q ≠ 0) (w : List Letter) :
    Fplus16 (word16 q w) + Fminus16 (word16 q w) = FplusL (wordB q w) + FminusL (wordA q w) := by
  have b1 := diagB q hq w 3
  have b2 := diagB q hq w 2
  have b3 := diagB q hq w 1
  have a0 := diagA q hq w 0
  have a1 := diagA q hq w 1
  have a2 := diagA q hq w 2
  simp only [idxA_0, idxA_1, idxA_2, idxB_1, idxB_2, idxB_3] at b1 b2 b3 a0 a1 a2
  rw [Fplus16_eq, Fminus16_eq, FplusL, FminusL]
  rw [b1, b2, b3, a0, a1, a2]
  ring

/-- **The capture asymmetry on the full space:** `S(W_L) = −h²[3]_q/q²`, now with no
weight-space step left to the docstring. -/
theorem capL_S_full (q : R) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    Fplus16 (word16 q capL) + Fminus16 (word16 q capL)
      = -((q - q⁻¹) ^ 2 * (q ^ 2 + 1 + q⁻¹ ^ 2)) / q ^ 2 := by
  rw [F16_reduction q hq, capL_S_h q hq h3]

end QOU.BraidsAndKnots.HydrogenCaptureWeightSpace
