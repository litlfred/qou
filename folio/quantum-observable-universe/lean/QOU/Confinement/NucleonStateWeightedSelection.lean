/-
# State-weighted reading 3: can the γγ selection tell the neutron from the proton?

Bean `qou-99qc` (Q_β derived, not chosen), `qou-ales` (γγ + reading-3 word selection).
Owner 2026-11-20: derive `n` and `p` as distinct γγ-selected elements instead of the
typed-crossing definition `Δ_S = 𝓑_n − 𝓑_p`.

The ruled reading 3 (`χ_λ(w) ≥ 0` on every block with `y_λ > 0`) takes no state argument,
so it selects the same word for every nucleon by definition. The only place a nucleon
label can enter is a **state-weighted** reading 3: positivity of `tr(Π^λ_s ρ_s(w))` on the
`H₃`-isotypic components of the nucleon's own weight space `s`. This file proves what that
reading can and cannot see.

## Part A — three strands (scope b)

`W_n` (basis `udd, dud, ddu`) and `W_p` (basis `duu, udu, uud`) are the `T³ = ∓½` weight
spaces of `V^{⊗3}` under the Jimbo `Ř` (the matrices of `IsospinRaisingRoundTrip.lean`,
#8632). The upper unitriangular `D = [[1, h, qh], [0, 1, h], [0, 0, 1]]`, `h = q − q⁻¹`,
intertwines them: `D σᵢ|_{W_n} = σᵢ|_{W_p} D` (`D_s1`, `D_s2`), it is invertible over any
commutative ring (`D_mul_Dinv`, `Dinv_mul_D`), and it carries the `(3)`-isotypic projector
of `W_n` to that of `W_p` (`D_Pi3`). Hence for **every** word in `σ₁^{±1}, σ₂^{±1}` the two
isotypic characters agree (`isoChar_eq`), and the state-weighted feasibility predicate is
the same for `n` and `p` (`feasible_iff`). This is the invariant behind #8616's
`trace_ρn_eq_trace_ρp`, extended from plain traces to isotypic traces.

## Part B — four strands, strand 4 a lepton line (named choice C-lep)

On the `T³ = 0` space of `V^{⊗4}`, `N = n ⊗ ν` (strand 4 = `u`) and `P = p ⊗ e` (strand
4 = `d`) are `H₃`-stable, with the Part-A matrices. The letter `σ₃` maps `N` to `P`; its
diagonal compressions are `diag(h, h, q)` on `N` and `diag(0, 0, q)` on `P`
(`compN3`, `compP3`; the compressions are computed and checked against the full 16-dim
`Ř`-action in `n2_state_weighted_selection_probe.py`, not derived in this file).
The γγ word `V₁V₂ = σ₁σ₂⁻¹·σ₂σ₃⁻¹ = σ₁σ₃⁻¹` has, on the two states, the isotypic characters
`charN3`, `charN21`, `charP3`, `charP21` below. They differ (`stateDiff_21`): the
isospin-`½` difference is `−(q²−1)(2q⁴+q²+1)/(q²(q⁴+q²+1))`, first order in `q − 1`.
Yet over an ordered field with `1 < q`, the `N` characters are positive, and the `P`
`(3)`-character is non-negative exactly when `q⁶ − q² − 1 ≤ 0` (`charP3_nonneg_iff`). So the
word is feasible for both states below `q* = √ρ` (`ρ` the plastic number), and for `n`
only above it. The proton pin `q₀ ≈ 1.10998` lies below `q* ≈ 1.15096`.

## Scope

Model statements. `C-lep` (strand 4 is a lepton doublet on the same `V`) and the
state-weighted reading are named choices, not rulings. Nothing empirical enters.

No `sorry`, no axiom, no `native_decide`, no class.

-- Ref: [humphreys1990] §7.4 (Hecke algebra; Wedderburn decomposition for generic q)
-- Ref: [jimbo1986] (the R-matrix of U_q(gl_2) and q-Schur–Weyl duality)
-/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.QStep

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace QOU.QuarkState.NucleonStateWeighted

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

/-- The trace of an operator on `K³`. -/
noncomputable def trace {K : Type*} [CommRing K] (X : Module.End K (Fin 3 → K)) : K :=
  LinearMap.trace K (Fin 3 → K) X

theorem trace_fin_three {K : Type*} [CommRing K] (X : Module.End K (Fin 3 → K)) :
    trace X = ent X 0 0 + ent X 1 1 + ent X 2 2 := by
  rw [trace, trace_eq_sum, Fin.sum_univ_three]

theorem trace_sub {K : Type*} [CommRing K] (X Y : Module.End K (Fin 3 → K)) :
    trace (X - Y) = trace X - trace Y := map_sub _ X Y

theorem trace_mul_cycle {K : Type*} [CommRing K] (X Y Z : Module.End K (Fin 3 → K)) :
    trace (X * Y * Z) = trace (Z * X * Y) := by
  rw [trace, LinearMap.trace_mul_cycle]; rfl


local macro "mat3" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_three] <;> (try ring)))

section Generic

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (ri q)
/-- `σ₁` on `W_n` (basis `udd, dud, ddu`). -/
noncomputable def sm1 (q : K) : Module.End K (Fin 3 → K) := kop ![![0, 1, 0], ![1, q - ri q, 0], ![0, 0, q]]
/-- `σ₂` on `W_n`. -/
noncomputable def sm2 (q : K) : Module.End K (Fin 3 → K) := kop ![![q, 0, 0], ![0, 0, 1], ![0, 1, q - ri q]]
/-- `σ₁` on `W_p` (basis `duu, udu, uud`). -/
noncomputable def sp1 (q : K) : Module.End K (Fin 3 → K) := kop ![![q - ri q, 1, 0], ![1, 0, 0], ![0, 0, q]]
/-- `σ₂` on `W_p`. -/
noncomputable def sp2 (q : K) : Module.End K (Fin 3 → K) := kop ![![q, 0, 0], ![0, q - ri q, 1], ![0, 1, 0]]

/-- The intertwiner `W_n → W_p`: upper unitriangular. -/
noncomputable def D (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![1, q - ri q, q * (q - ri q)], ![0, 1, q - ri q], ![0, 0, 1]]
/-- Its inverse. -/
noncomputable def Dinv (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![1, -(q - ri q), (q - ri q) ^ 2 - q * (q - ri q)], ![0, 1, -(q - ri q)], ![0, 0, 1]]

/-- `(3)`-isotypic projector on `W_n`: `v vᵀ / (q⁴+q²+1)`, `v = (1, q, q²)`. -/
noncomputable def Pi3N (q : K) : Module.End K (Fin 3 → K) :=
  ri (q ^ 4 + q ^ 2 + 1) • kop ![![1, q, q ^ 2], ![q, q ^ 2, q ^ 3], ![q ^ 2, q ^ 3, q ^ 4]]
/-- `(3)`-isotypic projector on `W_p`: `w wᵀ / (q⁴+q²+1)`, `w = (q², q, 1)`. -/
noncomputable def Pi3P (q : K) : Module.End K (Fin 3 → K) :=
  ri (q ^ 4 + q ^ 2 + 1) • kop ![![q ^ 4, q ^ 3, q ^ 2], ![q ^ 3, q ^ 2, q], ![q ^ 2, q, 1]]

/-- The two isotypic blocks present in a nucleon weight space. -/
inductive Block | triv | half
  deriving DecidableEq

/-- Isotypic projector of a block on `W_n` / `W_p` (`(2,1)` is the complement of `(3)`). -/
noncomputable def PiN (q : K) : Block → Module.End K (Fin 3 → K)
  | .triv => Pi3N q
  | .half => 1 - Pi3N q
/-- See `PiN`. -/
noncomputable def PiP (q : K) : Block → Module.End K (Fin 3 → K)
  | .triv => Pi3P q
  | .half => 1 - Pi3P q

/-- A three-strand letter. -/
inductive Letter | s1 | s2 | s1i | s2i
  deriving DecidableEq

/-- The letter on `W_n` (`σ⁻¹ = σ − h`). -/
noncomputable def onN (q : K) : Letter → Module.End K (Fin 3 → K)
  | .s1 => sm1 q
  | .s2 => sm2 q
  | .s1i => sm1 q - (q - ri q) • 1
  | .s2i => sm2 q - (q - ri q) • 1
/-- The letter on `W_p`. -/
noncomputable def onP (q : K) : Letter → Module.End K (Fin 3 → K)
  | .s1 => sp1 q
  | .s2 => sp2 q
  | .s1i => sp1 q - (q - ri q) • 1
  | .s2i => sp2 q - (q - ri q) • 1

/-- A word acts on `W_n` / `W_p` as the ordered product of its letters. -/
noncomputable def wordN (q : K) (w : List Letter) : Module.End K (Fin 3 → K) := (w.map (onN q)).prod
/-- See `wordN`. -/
noncomputable def wordP (q : K) (w : List Letter) : Module.End K (Fin 3 → K) := (w.map (onP q)).prod

/-- State-weighted isotypic character `tr(Π^λ ρ(w))`. -/
noncomputable def isoCharN (q : K) (b : Block) (w : List Letter) : K := trace (PiN q b * wordN q w)
/-- See `isoCharN`. -/
noncomputable def isoCharP (q : K) (b : Block) (w : List Letter) : K := trace (PiP q b * wordP q w)

variable {q : K} (hq : IsUnit q)
include hq

/-! ### Part A -/

theorem D_mul_Dinv : D q * Dinv q = 1 := by unfold D Dinv; mat3
theorem Dinv_mul_D : Dinv q * D q = 1 := by unfold D Dinv; mat3

/-- `D` intertwines `σ₁`. -/
theorem D_s1 : D q * sm1 q = sp1 q * D q := by
  have e := Ring.mul_inverse_cancel q hq
  unfold D sm1 sp1
  refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_three]
  · ring
  · linear_combination (-(ri q) + q) * e
  · ring
/-- `D` intertwines `σ₂`. -/
theorem D_s2 : D q * sm2 q = sp2 q * D q := by
  have e := Ring.mul_inverse_cancel q hq
  unfold D sm2 sp2
  refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_three]
  · linear_combination ((ri q) - q) * e
  · ring

/-- `D` intertwines every letter. -/
theorem D_letter (l : Letter) : D q * onN q l = onP q l * D q := by
  cases l
  · exact D_s1 hq
  · exact D_s2 hq
  · simp only [onN, onP, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
      mul_one, one_mul, D_s1 hq]
  · simp only [onN, onP, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
      mul_one, one_mul, D_s2 hq]

/-- `D` intertwines every word. -/
theorem D_word (w : List Letter) : D q * wordN q w = wordP q w * D q := by
  induction w with
  | nil => simp [wordN, wordP]
  | cons l w ih =>
    simp only [wordN, wordP, List.map_cons, List.prod_cons] at ih ⊢
    rw [← mul_assoc, D_letter hq l, mul_assoc, ih, mul_assoc]

theorem D_Pi3 (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) : D q * Pi3N q = Pi3P q * D q := by
  have e := Ring.mul_inverse_cancel q hq
  unfold D Pi3N Pi3P
  refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_smul, Fin.sum_univ_three]
  · linear_combination (-(ri (q ^ 4 + q ^ 2 + 1))*(q^2 + 1)) * e
  · linear_combination (-q*(ri (q ^ 4 + q ^ 2 + 1))) * e
  · ring
  · linear_combination (-q*(ri (q ^ 4 + q ^ 2 + 1))) * e
  · ring
  · linear_combination (q*(ri (q ^ 4 + q ^ 2 + 1))) * e
  · linear_combination (q*(ri (q ^ 4 + q ^ 2 + 1))) * e
  · linear_combination ((ri (q ^ 4 + q ^ 2 + 1))*(q^2 + 1)) * e

theorem D_Pi (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) (b : Block) : D q * PiN q b = PiP q b * D q := by
  cases b
  · exact D_Pi3 hq hD
  · simp only [PiN, PiP, mul_sub, sub_mul, mul_one, one_mul,
      D_Pi3 hq hD]

/-- **The state-weighted isotypic characters of every three-strand word are equal on the
neutron and the proton weight spaces.** -/
theorem isoChar_eq (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) (b : Block) (w : List Letter) :
    isoCharN q b w = isoCharP q b w := by
  unfold isoCharN isoCharP
  have key : PiP q b * wordP q w = D q * (PiN q b * wordN q w) * Dinv q := by
    calc PiP q b * wordP q w = PiP q b * wordP q w * (D q * Dinv q) := by
          rw [D_mul_Dinv hq, mul_one]
      _ = PiP q b * (wordP q w * D q) * Dinv q := by simp only [mul_assoc]
      _ = PiP q b * (D q * wordN q w) * Dinv q := by rw [D_word hq w]
      _ = (PiP q b * D q) * wordN q w * Dinv q := by simp only [mul_assoc]
      _ = D q * PiN q b * wordN q w * Dinv q := by rw [D_Pi hq hD b]
      _ = D q * (PiN q b * wordN q w) * Dinv q := by simp only [mul_assoc]
  rw [key, trace_mul_cycle, ← mul_assoc, Dinv_mul_D hq, one_mul]

/-! ### Part B: the four-strand quark–lepton letter `σ₃` -/

/-- Diagonal compression of `σ₃⁻¹ = σ₃ − h` to `N` (`σ₃|_N = diag(h, h, q)`). -/
noncomputable def compN3i (q : K) : Module.End K (Fin 3 → K) := kop ![![0, 0, 0], ![0, 0, 0], ![0, 0, ri q]]
/-- Diagonal compression of `σ₃⁻¹` to `P` (`σ₃|_P = diag(0, 0, q)`). -/
noncomputable def compP3i (q : K) : Module.End K (Fin 3 → K) :=
  kop ![![-(q - ri q), 0, 0], ![0, -(q - ri q), 0], ![0, 0, ri q]]

/-- `σ₃|_N − h = compN3i`. -/
theorem compN3 : kop ![![q - ri q, 0, 0], ![0, q - ri q, 0], ![0, 0, q]] - (q - ri q) • (1 : Module.End K (Fin 3 → K))
    = compN3i q := by unfold compN3i; mat3
/-- `σ₃|_P − h = compP3i`. -/
theorem compP3 : kop ![![0, 0, 0], ![0, 0, 0], ![0, 0, q]] - (q - ri q) • (1 : Module.End K (Fin 3 → K))
    = compP3i q := by unfold compP3i; mat3

/-- `V₁V₂ = σ₁σ₃⁻¹` compressed to `N` (σ₁ preserves `N`). -/
noncomputable def wN (q : K) : Module.End K (Fin 3 → K) := sm1 q * compN3i q
/-- `V₁V₂ = σ₁σ₃⁻¹` compressed to `P`. -/
noncomputable def wP (q : K) : Module.End K (Fin 3 → K) := sp1 q * compP3i q

variable (hD : IsUnit (q ^ 4 + q ^ 2 + 1))
include hD

theorem charN3 : trace (Pi3N q * wN q) = q ^ 4 * ri (q ^ 4 + q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [trace_fin_three, ent_mul, ent_kop, ent_smul, Pi3N, wN, sm1, compN3i, Fin.sum_univ_three]
  · linear_combination (q^4*(ri (q ^ 4 + q ^ 2 + 1))) * e

theorem traceWN : trace (wN q) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [trace_fin_three, ent_mul, ent_kop, ent_smul, wN, sm1, compN3i, Fin.sum_univ_three]
  · linear_combination (1) * e

theorem charN21 :
    trace ((1 - Pi3N q) * wN q) = (q ^ 2 + 1) * ri (q ^ 4 + q ^ 2 + 1) := by
  have eD := Ring.mul_inverse_cancel _ hD
  rw [sub_mul, one_mul, trace_sub, traceWN hq hD, charN3 hq hD]
  linear_combination (-1 : K) * eD

theorem charP3 : trace (Pi3P q * wP q) = -(q ^ 6 - q ^ 2 - 1) * ri (q ^ 4 + q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [trace_fin_three, ent_mul, ent_kop, ent_smul, Pi3P, wP, sp1, compP3i, Fin.sum_univ_three]
  · linear_combination (-(ri (q ^ 4 + q ^ 2 + 1))*((ri q)*q^3 - 2*q^4 - q^2 - 1)) * e

theorem traceWP : trace (wP q) = (3 * q ^ 2 - q ^ 4 - 1) * ri (q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [trace_fin_three, ent_mul, ent_kop, ent_smul, wP, sp1, compP3i, Fin.sum_univ_three]
  rw [← Ring.inverse_pow]
  · linear_combination (q*((ri q)*q^2 - 3*(ri q) + q)) * e

theorem charP21 :
    trace ((1 - Pi3P q) * wP q)
      = (2 * q ^ 6 + q ^ 2 - 1) * ri (q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have eD := Ring.mul_inverse_cancel _ hD
  rw [sub_mul, one_mul, trace_sub, traceWP hq hD, charP3 hq hD,
    Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-(3 * q ^ 2 - q ^ 4 - 1) * ri q ^ 2) * eD
    + (-(q ^ 6 - q ^ 2 - 1) * ri (q ^ 4 + q ^ 2 + 1) * (q * ri q + 1)) * e

/-- **The isospin-`½` state difference of the selected word**, first order in `q² − 1`. -/
theorem stateDiff_21 :
    trace ((1 - Pi3N q) * wN q) - trace ((1 - Pi3P q) * wP q)
      = -((q ^ 2 - 1) * (2 * q ^ 4 + q ^ 2 + 1)) * ri (q ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have eD := Ring.mul_inverse_cancel _ hD
  rw [charN21 hq hD, charP21 hq hD, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-(ri (q ^ 4 + q ^ 2 + 1))*(q^2 + 1)*((ri q)*q + 1)) * e

/-- The `(3)` state difference of the selected word. -/
theorem stateDiff_3 :
    trace (Pi3N q * wN q) - trace (Pi3P q * wP q)
      = (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * ri (q ^ 4 + q ^ 2 + 1) := by
  rw [charN3 hq hD, charP3 hq hD]; ring

end Generic

/-! ### The feasibility threshold (ordered commutative ring)

Over an ordered field the unit hypotheses below are automatic (`q ≠ 0`, and `q⁴ + q² + 1 > 0`). -/

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The ring inverse of a positive unit is positive. -/
private theorem inverse_pos_of_unit {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  by_contra hneg
  push_neg at hneg
  have h := mul_nonpos_of_nonneg_of_nonpos hx.le hneg
  rw [Ring.mul_inverse_cancel _ hu] at h
  exact absurd h (not_le.mpr zero_lt_one)

theorem D4_pos (q : K) : 0 < q ^ 4 + q ^ 2 + 1 := by positivity

/-- **State-weighted feasibility of a three-strand word is the same for `n` and `p`.** -/
theorem feasible_iff {q : K} (hq : IsUnit q) (hD : IsUnit (q ^ 4 + q ^ 2 + 1))
    (w : List Letter) :
    (∀ b, 0 ≤ isoCharN q b w) ↔ (∀ b, 0 ≤ isoCharP q b w) := by
  simp only [isoChar_eq hq hD]

/-- On `N` both characters of `σ₁σ₃⁻¹` are positive for every `q > 0`. -/
theorem charN_pos {q : K} (hq : 0 < q) (hu : IsUnit q) (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 < trace (Pi3N q * wN q) ∧ 0 < trace ((1 - Pi3N q) * wN q) := by
  rw [charN3 hu hD, charN21 hu hD]
  have hr := inverse_pos_of_unit (D4_pos q) hD
  exact ⟨by positivity, by positivity⟩

/-- On `P` the `(3)`-character of `σ₁σ₃⁻¹` is non-negative exactly when `q⁶ ≤ q² + 1`. -/
theorem charP3_nonneg_iff {q : K} (hu : IsUnit q) (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 ≤ trace (Pi3P q * wP q) ↔ q ^ 6 - q ^ 2 - 1 ≤ 0 := by
  rw [charP3 hu hD]
  have hr := inverse_pos_of_unit (D4_pos q) hD
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    have : -(q ^ 6 - q ^ 2 - 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) < 0 :=
      mul_neg_of_neg_of_pos (by linarith) hr
    linarith
  · intro h
    exact mul_nonneg (by linarith) hr.le

/-- On `P` the `(2,1)`-character of `σ₁σ₃⁻¹` is positive for `q ≥ 1`. -/
theorem charP21_pos {q : K} (hq : 1 ≤ q) (hu : IsUnit q) (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 < trace ((1 - Pi3P q) * wP q) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  rw [charP21 hu hD]
  have hr := inverse_pos_of_unit (by positivity : (0 : K) < q ^ 2 * (q ^ 4 + q ^ 2 + 1))
    ((hu.pow 2).mul hD)
  have : 0 < 2 * q ^ 6 + q ^ 2 - 1 := by
    have h1 : 1 ≤ q ^ 2 := one_le_pow₀ hq
    nlinarith [pow_pos hq0 6, one_le_pow₀ (n := 6) hq]
  exact mul_pos this hr

end Ordered

end QOU.QuarkState.NucleonStateWeighted
