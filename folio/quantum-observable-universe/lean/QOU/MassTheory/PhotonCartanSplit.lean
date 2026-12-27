import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import QOU.MassTheory.PhotonCartanSplitPeirce

/-!
# The photon on the `(2,1)` block of `H₃(q)`: Cartan split, `V = σ₁σ₂⁻¹`, and `κ₄`

Owner task 2026-11-30 (row P6, `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md`):
"Check these assertions and prove them and lean". The photon is (owner ruling 2026-11-20)
`γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ ∈ H₃(R, q)`, written here 1-indexed as `σ₁, σ₂, V = σ₁σ₂⁻¹`.

Everything is over a commutative ring `R` with `u = q⁻¹` and `b = [2]⁻¹` carried as
**inverse witnesses** `hu : q * u = 1`, `hb : (q + u) * b = 1` (the `QouUniversalInput` data:
`q` and `q² + 1 = q·[2]` units). `[3] = q² + 1 + u²`, `h = q − u`.

## Representation (basis- and flag-dependent)
The Gelfand–Tsetlin (GT) basis of `V_[2,1]` along `H₂ ⊂ H₃` diagonalises `σ₁`:
`s1 = diag(q, −u)`, `s2 = b·[[−u², [3]], [1, q²]]` (`s2_quad`, `braid`; the corpus
`QOU.Molecular.H2RuledElectron.stdTwo` is this matrix up to the diagonal rescaling of the second
basis vector). `V = s1·s2⁻¹ = b·[[−q³, q[3]], [−u, −u³]]` (`V_eq`).

## Flag-independent content
`tr s2 = h`, `det s2 = −1`; `tr V = −(1 + h²)`, `det V = 1` (traces and determinants: invariant
under simultaneous conjugation). The off-diagonal product of any `M` in the GT basis is a function
of `tr M`, `tr(s1·M)` and `det M` (`offdiag_product_traces`), so `c₊c₋(V)` is an invariant of the
PAIR `(σ₁, V)` up to simultaneous conjugation, not of `V` alone; it is unchanged by the diagonal
rescalings that fix the GT flag (`offdiag_product_diag_conj`), and it is NOT invariant under a
general change of basis.

## The 𝔨 / 𝔭 split
`𝔨` = diagonal matrices, `𝔭` = off-diagonal matrices: the ±1 eigenspaces of `Ad(diag(1, −1))`.
This involution is the GT flag; another flag gives another split. `[𝔭, 𝔭] ⊆ 𝔨`, `[𝔨, 𝔭] ⊆ 𝔭`,
hence `[[𝔭, 𝔭], 𝔭] ⊆ 𝔭` (a Lie triple system): `comm_off_off`, `comm_diag_off`, `triple_off`.
`σ₁ ∈ 𝔨`; `σ₂` and `V` have non-zero `𝔭` parts (entries `b`, `−u·b`, both units).

## `c₊c₋(V) = −τ_D(P₊) = κ₄` and why
`V₀₁·V₁₀ = −[3]·b² = −(1 − b²)` (`V_offdiag`); `τ_D(P₊) = b·(z_D + u) = 1 − b²` with
`z_D = q − b` (`tauP`); the corpus `κ₄ = (z − q)(qz + 1)/q` equals `−(1 − b²)` (`kappa4`). The
common value is `−([2]² − 1)/[2]²`, and `[2]² − 1 = [1][3]` is the case `n = 1` of the
Chebyshev–Cassini identity `[n+1]² − 1 = [n][n+2]` (`qint_cassini`, any `s = q + u`): the
Hoefsmit off-diagonal product at axial distance 2 and the quantum-dimension ratio of
`V_{1/2} ⊗ V_{1/2} = V_0 ⊕ V_1` are the same identity. Structural for this block; at axial
distance `d` the analogue is `[d−1][d+1]/[d]²`.

## Transverse mode
`tr(σ₁ − σ₂) = 0` (`transverse_traceless`), and on every one-dimensional representation of `H₃`
(`σ₁, σ₂ ↦` units `x, y` with `xyx = yxy`) `x = y` (`one_dim_braid_eq`), so `σ₁ − σ₂` acts by 0 on
`V_[3]` and `V_[1,1,1]`: it lives on the `(2,1)` block only.

No `sorry`, no axiom; certificates for `hu`, `hb` generated exactly and checked by `ring`.
-/

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace QOU.MassTheory.PhotonCartanSplit

open Finset

variable {R : Type*} [CommRing R] (q u b : R)

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

set_option linter.unusedSectionVars false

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

/-- The trace of an operator on `R²`. -/
noncomputable def trace (X : Module.End R (Fin 2 → R)) : R := LinearMap.trace R (Fin 2 → R) X

/-- The determinant of an operator on `R²`. -/
noncomputable def det (X : Module.End R (Fin 2 → R)) : R := LinearMap.det X

theorem trace_fin_two (X : Module.End R (Fin 2 → R)) : trace X = ent X 0 0 + ent X 1 1 := by
  rw [trace, trace_eq_sum, Fin.sum_univ_two]

theorem det_fin_two (X : Module.End R (Fin 2 → R)) :
    det X = ent X 0 0 * ent X 1 1 - ent X 0 1 * ent X 1 0 := by
  rw [det, ← LinearMap.det_toMatrix', (LinearMap.toMatrix' X).det_fin_two]
  simp only [LinearMap.toMatrix'_apply, ent]
  have hs : ∀ k : Fin 2, (fun j => if j = k then (1 : R) else 0) = Pi.single k 1 := fun k => by
    funext j; simp [Pi.single_apply]
  rw [hs, hs]

theorem trace_sub (X Y : Module.End R (Fin 2 → R)) : trace (X - Y) = trace X - trace Y :=
  map_sub _ X Y


/-- `σ₁` on `V_[2,1]` in the GT basis. -/
def s1 : Module.End R (Fin 2 → R) := kop ![![q, 0], ![0, -u]]
/-- `σ₂` on `V_[2,1]` in the GT basis, `b = [2]⁻¹`. -/
def s2 : Module.End R (Fin 2 → R) := kop ![![-u ^ 2 * b, (q ^ 2 + 1 + u ^ 2) * b], ![b, q ^ 2 * b]]
/-- `σ₂⁻¹ = σ₂ − h`. -/
def s2inv : Module.End R (Fin 2 → R) := kop ![![-u ^ 2 * b - (q - u), (q ^ 2 + 1 + u ^ 2) * b], ![b, q ^ 2 * b - (q - u)]]
/-- `V = σ₁σ₂⁻¹` in closed form. -/
def V : Module.End R (Fin 2 → R) := kop ![![-q ^ 3 * b, q * (q ^ 2 + 1 + u ^ 2) * b], ![-u * b, -u ^ 3 * b]]

variable {q u b}

theorem s1_quad (hu : q * u = 1) : s1 q u * s1 q u = (q - u) • s1 q u + 1 := by
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    linear_combination hu
  · simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
  · simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
  · simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    linear_combination hu

theorem s2_quad (hu : q * u = 1) (hb : (q + u) * b = 1) :
    s2 q u b * s2 q u b = (q - u) • s2 q u b + 1 := by
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (b^2*q*u - b^2) * hu + (-b*q*u^2 + b*q + b*u^3 + b*u + 1) * hb
      | linear_combination (-(b^2*q*u - b^2)) * hu + (-(-b*q*u^2 + b*q + b*u^3 + b*u + 1)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q^3 - b*q^2*u + b*q*u^2 + b*q - b*u^3 - b*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q^3 - b*q^2*u + b*q*u^2 + b*q - b*u^3 - b*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q - b*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q - b*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (b^2*q*u - b^2) * hu + (b*q^3 - b*q^2*u + b*q + b*u + 1) * hb
      | linear_combination (-(b^2*q*u - b^2)) * hu + (-(b*q^3 - b*q^2*u + b*q + b*u + 1)) * hb

theorem s2_mul_inv (hu : q * u = 1) (hb : (q + u) * b = 1) : s2 q u b * s2inv q u b = 1 := by
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (b^2*q*u - b^2) * hu + (-b*q*u^2 + b*q + b*u^3 + b*u + 1) * hb
      | linear_combination (-(b^2*q*u - b^2)) * hu + (-(-b*q*u^2 + b*q + b*u^3 + b*u + 1)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q^3 - b*q^2*u + b*q*u^2 + b*q - b*u^3 - b*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q^3 - b*q^2*u + b*q*u^2 + b*q - b*u^3 - b*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q - b*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q - b*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (b^2*q*u - b^2) * hu + (b*q^3 - b*q^2*u + b*q + b*u + 1) * hb
      | linear_combination (-(b^2*q*u - b^2)) * hu + (-(b*q^3 - b*q^2*u + b*q + b*u + 1)) * hb

/-- The braid relation on `V_[2,1]`. -/
theorem braid (hu : q * u = 1) (hb : (q + u) * b = 1) :
    s1 q u * s2 q u b * s1 q u = s2 q u b * s1 q u * s2 q u b := by
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (-b^2*q^2*u - b^2*q*u^2 - b^2*u^3 - b^2*u) * hu + (b*q^2*u^2) * hb
      | linear_combination (-(-b^2*q^2*u - b^2*q*u^2 - b^2*u^3 - b^2*u)) * hu + (-(b*q^2*u^2)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q^3*u + b*q*u^3 + b*q*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q^3*u + b*q*u^3 + b*q*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (b*q*u) * hb
      | linear_combination (-(0)) * hu + (-(b*q*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (b^2*q^3 + b^2*q^2*u + b^2*q*u^2 + b^2*q) * hu + (-b*q^2*u^2) * hb
      | linear_combination (-(b^2*q^3 + b^2*q^2*u + b^2*q*u^2 + b^2*q)) * hu + (-(-b*q^2*u^2)) * hb

/-- `V = σ₁σ₂⁻¹ = b·[[−q³, q[3]], [−u, −u³]]`. -/
theorem V_eq (hu : q * u = 1) (hb : (q + u) * b = 1) : s1 q u * s2inv q u b = V q u b := by
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (q^2 - q*u) * hb
      | linear_combination (-(0)) * hu + (-(q^2 - q*u)) * hb
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    try ring
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    try ring
  · simp [s1, s2, s2inv, V, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
    first
      | linear_combination (0) * hu + (-q*u + u^2) * hb
      | linear_combination (-(0)) * hu + (-(-q*u + u^2)) * hb

theorem s2_trace (hu : q * u = 1) (hb : (q + u) * b = 1) : trace (s2 q u b) = q - u := by
  rw [trace_fin_two]; simp [s2, ent_kop]
  first
    | linear_combination (0) * hu + (q - u) * hb
    | linear_combination (-(0)) * hu + (-(q - u)) * hb

theorem s2_det (hu : q * u = 1) (hb : (q + u) * b = 1) : det (s2 q u b) = -1 := by
  rw [det_fin_two]; simp [s2, ent_kop]
  first
    | linear_combination (-b^2*q*u + b^2) * hu + (-b*q - b*u - 1) * hb
    | linear_combination (-(-b^2*q*u + b^2)) * hu + (-(-b*q - b*u - 1)) * hb

theorem V_trace (hu : q * u = 1) (hb : (q + u) * b = 1) : trace (V q u b) = -(1 + (q - u) ^ 2) := by
  rw [trace_fin_two]; simp [V, ent_kop]
  first
    | linear_combination (-b*q - b*u) * hu + (-q^2 + 2*q*u - u^2 - 1) * hb
    | linear_combination (-(-b*q - b*u)) * hu + (-(-q^2 + 2*q*u - u^2 - 1)) * hb

theorem V_det (hu : q * u = 1) (hb : (q + u) * b = 1) : det (V q u b) = 1 := by
  rw [det_fin_two]; simp [V, ent_kop]
  first
    | linear_combination (b^2*q^2*u^2 + b^2*q^2 + b^2*q*u + b^2*u^2) * hu + (b*q + b*u + 1) * hb
    | linear_combination (-(b^2*q^2*u^2 + b^2*q^2 + b^2*q*u + b^2*u^2)) * hu + (-(b*q + b*u + 1)) * hb

/-- `c₊(V)·c₋(V) = −[3]/[2]² = −(1 − 1/[2]²)`. -/
theorem V_offdiag (hu : q * u = 1) (hb : (q + u) * b = 1) :
    ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(1 - b ^ 2) := by
  simp [V, ent_kop]
  first
    | linear_combination (-b^2*q^2 - b^2*u^2 + b^2) * hu + (-b*q - b*u - 1) * hb
    | linear_combination (-(-b^2*q^2 - b^2*u^2 + b^2)) * hu + (-(-b*q - b*u - 1)) * hb

/-- `τ_D(P₊) = (z_D + q⁻¹)/[2] = 1 − 1/[2]²`, with `z_D = q − 1/[2]` and `P₊ = (σ + q⁻¹)/[2]`. -/
theorem tauP (hu : q * u = 1) (hb : (q + u) * b = 1) : b * ((q - b) + u) = 1 - b ^ 2 := by
  first
    | linear_combination (0) * hu + (1) * hb
    | linear_combination (-(0)) * hu + (-(1)) * hb

/-- The corpus `κ₄ = (z − q)(qz + 1)/q` at `z = z_D` equals `−(1 − 1/[2]²)`. -/
theorem kappa4 (hu : q * u = 1) (hb : (q + u) * b = 1) :
    ((q - b) - q) * (q * (q - b) + 1) * u = -(1 - b ^ 2) := by
  first
    | linear_combination (-b^2*q^2 - b^2*q*u + b^2) * hu + (b*q^2*u - b*q - 1) * hb
    | linear_combination (-(-b^2*q^2 - b^2*q*u + b^2)) * hu + (-(b*q^2*u - b*q - 1)) * hb

/-- **`c₊c₋(V) = −τ_D(P₊) = κ₄`.** -/
theorem offdiag_eq_neg_tauP_eq_kappa4 (hu : q * u = 1) (hb : (q + u) * b = 1) :
    ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(b * ((q - b) + u)) ∧
      ent (V q u b) 0 1 * ent (V q u b) 1 0 = ((q - b) - q) * (q * (q - b) + 1) * u := by
  rw [V_offdiag hu hb, tauP hu hb, kappa4 hu hb]
  exact ⟨by ring, rfl⟩

/-! ## Structural reason: the Chebyshev–Cassini identity -/

/-- Chebyshev q-integers for `s = q + q⁻¹`: `[0] = 0`, `[1] = 1`, `[n+2] = s[n+1] − [n]`. -/
def qint (s : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => s * qint s (n + 1) - qint s n

/-- **Cassini:** `[n+1]² − 1 = [n]·[n+2]` for every `s`. At `n = 1`: `[2]² − 1 = [3]`. -/
theorem qint_cassini (s : R) (n : ℕ) :
    qint s (n + 1) ^ 2 - 1 = qint s n * qint s (n + 2) := by
  induction n with
  | zero => simp [qint]
  | succ n ih =>
    have e2 : qint s (n + 2) = s * qint s (n + 1) - qint s n := rfl
    have e : qint s (n + 1 + 2) = s * qint s (n + 2) - qint s (n + 1) := rfl
    rw [show n + 1 + 1 = n + 2 from rfl, e]
    linear_combination ih + qint s (n + 2) * e2

/-! ## Flag dependence -/

/-- For any `M`, `(q+u)²·M₀₁M₁₀` is a function of `tr M`, `tr(s1·M)`, `det M`: an invariant of the
pair `(σ₁, M)` under simultaneous conjugation. -/
theorem offdiag_product_traces (M : Module.End R (Fin 2 → R)) :
    (q + u) ^ 2 * (ent M 0 1 * ent M 1 0) =
      (trace (s1 q u * M) + u * trace M) * (q * trace M - trace (s1 q u * M)) -
        (q + u) ^ 2 * det M := by
  rw [trace_fin_two, trace_fin_two, det_fin_two]
  simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]
  ring

/-- Diagonal rescaling `D = diag(1, t)` (`t·w = 1`) fixes `s1` and multiplies the off-diagonal
entries by `w` and `t`, so the off-diagonal product is unchanged. A general change of basis does
not preserve it (it does not fix the GT flag). -/
theorem offdiag_product_diag_conj (t w : R) (htw : t * w = 1) (M : Module.End R (Fin 2 → R)) :
    ent (kop ![![1, 0], ![0, t]] * M * kop ![![1, 0], ![0, w]]) 0 1 *
        ent (kop ![![1, 0], ![0, t]] * M * kop ![![1, 0], ![0, w]]) 1 0 =
      ent M 0 1 * ent M 1 0 ∧
    kop ![![1, 0], ![0, t]] * s1 q u * kop ![![1, 0], ![0, w]] = s1 q u := by
  constructor
  · simp [ent_mul, ent_kop, Fin.sum_univ_two]
    first
      | linear_combination (ent M 0 1 * ent M 1 0) * htw
      | linear_combination (-(ent M 0 1 * ent M 1 0)) * htw
  · refine ext_ent fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [s1, ent_mul, ent_kop, Fin.sum_univ_two] <;>
    first
      | linear_combination (-u) * htw
      | linear_combination u * htw

/-! ## The 𝔨 / 𝔭 split (`Ad(diag(1,−1))`, i.e. the GT flag) -/

/-- `𝔨`: diagonal. -/
def IsK (M : Module.End R (Fin 2 → R)) : Prop := ent M 0 1 = 0 ∧ ent M 1 0 = 0
/-- `𝔭`: off-diagonal. -/
def IsP (M : Module.End R (Fin 2 → R)) : Prop := ent M 0 0 = 0 ∧ ent M 1 1 = 0

theorem comm_off_off {X Y : Module.End R (Fin 2 → R)} (hX : IsP X) (hY : IsP Y) :
    IsK (X * Y - Y * X) := by
  obtain ⟨a, d⟩ := hX; obtain ⟨e, f⟩ := hY
  constructor <;> simp [ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two, a, d, e, f]

theorem comm_diag_off {D X : Module.End R (Fin 2 → R)} (hD : IsK D) (hX : IsP X) :
    IsP (D * X - X * D) := by
  obtain ⟨a, d⟩ := hD; obtain ⟨e, f⟩ := hX
  constructor <;> simp [ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two, a, d, e, f]

/-- **Lie triple system:** `[[𝔭, 𝔭], 𝔭] ⊆ 𝔭`. -/
theorem triple_off {X Y Z : Module.End R (Fin 2 → R)} (hX : IsP X) (hY : IsP Y) (hZ : IsP Z) :
    IsP ((X * Y - Y * X) * Z - Z * (X * Y - Y * X)) :=
  comm_diag_off (comm_off_off hX hY) hZ

theorem s1_mem_k : IsK (s1 q u) := by constructor <;> simp [s1, ent_kop]

/-- The `𝔭` parts of `σ₂` and `V` have entries `b` and `−u·b` below the diagonal (units). -/
theorem p_parts : ent (s2 q u b) 1 0 = b ∧ ent (V q u b) 1 0 = -u * b := by
  constructor <;> simp [s2, V, ent_kop]

/-- The photon `γ = 1 + φ₀σ₁ + φ₁σ₂ + φ₀₁V` on `V_[2,1]`: its `𝔭` part. -/
def photon (φ0 φ1 φ01 : R) : Module.End R (Fin 2 → R) :=
  1 + φ0 • s1 q u + φ1 • s2 q u b + φ01 • V q u b

theorem photon_p_part (φ0 φ1 φ01 : R) :
    ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 0 1 =
        (φ1 + φ01 * q) * ((q ^ 2 + 1 + u ^ 2) * b) ∧
      ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 1 0 = (φ1 - φ01 * u) * b := by
  constructor <;> (simp [photon, s1, s2, V, ent_add, ent_smul, ent_one, ent_kop]; try ring)

/-! ## The transverse mode `σ₁ − σ₂` -/

theorem transverse_traceless (hu : q * u = 1) (hb : (q + u) * b = 1) :
    trace (s1 q u - s2 q u b) = 0 := by
  rw [trace_sub, s2_trace hu hb, trace_fin_two]; simp [s1, ent_kop]

/-- On a one-dimensional representation the braid relation forces `σ₁ = σ₂`, so `σ₁ − σ₂` acts by
`0` on `V_[3]` and `V_[1,1,1]`. -/
theorem one_dim_braid_eq {x y : R} (hx : IsUnit x) (hy : IsUnit y) (h : x * y * x = y * x * y) :
    x = y := by
  have h1 : x * y * (x - y) = 0 := by linear_combination h
  have hxy : IsUnit (x * y) := hx.mul hy
  have := (hxy.mul_right_eq_zero).mp h1
  linear_combination this

/-! ## `prop:photon-cartan-split`, bundled -/

/-- **`prop:photon-cartan-split`.** Items 1–5 of the statement in one theorem:
(1) quadratic and braid relations, `tr σ₂ = h`, `det σ₂ = −1`;
(2) `V = σ₁σ₂⁻¹` has the stated matrix, `tr V = −(1 + h²)`, `det V = 1`;
(3) the 𝔨/𝔭 brackets (Lie triple system), `σ₁ ∈ 𝔨`, the 𝔭 entries of `σ₂`, `V` and the photon;
(4) `V₀₁V₁₀ = −(1 − [2]⁻²) = −τ_D(P₊) = κ₄`;
(5) `σ₁ − σ₂` is traceless, and equal units satisfying the braid relation coincide. -/
theorem photon_cartan_split (hu : q * u = 1) (hb : (q + u) * b = 1) :
    (s1 q u * s1 q u = (q - u) • s1 q u + 1 ∧
      s2 q u b * s2 q u b = (q - u) • s2 q u b + 1 ∧
      s1 q u * s2 q u b * s1 q u = s2 q u b * s1 q u * s2 q u b ∧
      trace (s2 q u b) = q - u ∧ det (s2 q u b) = -1) ∧
    (s2 q u b * s2inv q u b = 1 ∧ s1 q u * s2inv q u b = V q u b ∧
      trace (V q u b) = -(1 + (q - u) ^ 2) ∧ det (V q u b) = 1) ∧
    ((∀ X Y : Module.End R (Fin 2 → R), IsP X → IsP Y → IsK (X * Y - Y * X)) ∧
      (∀ D X : Module.End R (Fin 2 → R), IsK D → IsP X → IsP (D * X - X * D)) ∧
      (∀ X Y Z : Module.End R (Fin 2 → R), IsP X → IsP Y → IsP Z →
        IsP ((X * Y - Y * X) * Z - Z * (X * Y - Y * X))) ∧
      IsK (s1 q u) ∧ ent (s2 q u b) 1 0 = b ∧ ent (V q u b) 1 0 = -u * b ∧
      (∀ φ0 φ1 φ01 : R,
        ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 0 1 =
            (φ1 + φ01 * q) * ((q ^ 2 + 1 + u ^ 2) * b) ∧
          ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 1 0 = (φ1 - φ01 * u) * b)) ∧
    (ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(1 - b ^ 2) ∧
      ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(b * ((q - b) + u)) ∧
      ent (V q u b) 0 1 * ent (V q u b) 1 0 = ((q - b) - q) * (q * (q - b) + 1) * u) ∧
    (trace (s1 q u - s2 q u b) = 0 ∧
      ∀ x y : R, IsUnit x → IsUnit y → x * y * x = y * x * y → x = y) :=
  ⟨⟨s1_quad hu, s2_quad hu hb, braid hu hb, s2_trace hu hb, s2_det hu hb⟩,
    ⟨s2_mul_inv hu hb, V_eq hu hb, V_trace hu hb, V_det hu hb⟩,
    ⟨fun _ _ hX hY => comm_off_off hX hY, fun _ _ hD hX => comm_diag_off hD hX,
      fun _ _ _ hX hY hZ => triple_off hX hY hZ, s1_mem_k, p_parts.1, p_parts.2,
      fun φ0 φ1 φ01 => photon_p_part φ0 φ1 φ01⟩,
    ⟨V_offdiag hu hb, (offdiag_eq_neg_tauP_eq_kappa4 hu hb).1,
      (offdiag_eq_neg_tauP_eq_kappa4 hu hb).2⟩,
    ⟨transverse_traceless hu hb, fun _ _ hx hy h => one_dim_braid_eq hx hy h⟩⟩

section Block

open QOU.MassTheory.PhotonCartanSplitPeirce

variable {A : Type*} [Ring A] [Algebra R A]

/-- `σ₀ = diag(q, −q⁻¹)` on `V_[2,1]` satisfies the hypotheses. -/
theorem hyp_s1 (hu : q * u = 1) (hb : (q + u) * b = 1) : Hyp q u b (s1 q u) :=
  ⟨hu, hb, s1_quad hu⟩

/-- `J = [2]⁻¹(2σ₀ − h)` on the block. -/
def Jblk (q u b : R) : Module.End R (Fin 2 → R) := b • ((2 : R) • s1 q u - (q - u) • 1)

/-- On the block, `J = [2]⁻¹(2σ₀ − h)` is `diag(1, −1)`. -/
theorem J_s1 (hb : (q + u) * b = 1) :
    IsK (Jblk q u b) ∧ ent (Jblk q u b) 0 0 = 1 ∧ ent (Jblk q u b) 1 1 = -1 := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> simp [Jblk, s1, ent_smul, ent_sub, ent_one, ent_kop] <;> first | linear_combination hb | linear_combination -hb

/-- On the block, `𝔨` (centraliser of `σ₀`) is the diagonal matrices. -/
theorem inK_s1_iff (hb : (q + u) * b = 1) (X : Module.End R (Fin 2 → R)) :
    InK (s1 q u) X ↔ IsK X := by
  constructor
  · intro hX
    have h01 := congrArg (fun T => ent T 0 1) hX
    have h10 := congrArg (fun T => ent T 1 0) hX
    simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] at h01 h10
    refine ⟨?_, ?_⟩
    · linear_combination (-ent X 0 1) * hb + b * h01
    · linear_combination (-ent X 1 0) * hb - b * h10
  · rintro ⟨h01, h10⟩
    refine ext_ent fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two, h01, h10] <;> ring

/-- On the block, `𝔭` (the `h`-anticommutant of `σ₀`) is the off-diagonal matrices. -/
theorem inP_s1_iff (hb : (q + u) * b = 1) (X : Module.End R (Fin 2 → R)) :
    InP (q - u) (s1 q u) X ↔ IsP X := by
  constructor
  · intro hX
    have h00 := congrArg (fun T => ent T 0 0) hX
    have h11 := congrArg (fun T => ent T 1 1) hX
    simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] at h00 h11
    refine ⟨?_, ?_⟩
    · linear_combination (-ent X 0 0) * hb + b * h00
    · linear_combination (-ent X 1 1) * hb - b * h11
  · rintro ⟨h00, h11⟩
    refine ext_ent fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [s1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two, h00, h11] <;> ring

/-- **The photon Cartan split, without a basis** (`prop:photon-cartan-split`). Its first conjunct is
`PhotonCartanSplit.photon_cartan_split` (the matrices; items 1, 2, 4, 5 and the block part of item 3). The flag-free part of item 3: in any
`R`-algebra, for `s` with `s² = hs + 1`, `𝔨 = {X | sX = Xs}` and `𝔭 = {X | sX + Xs = hX}` satisfy
`[𝔨, 𝔭] ⊆ 𝔭` and `[𝔭, 𝔭] ⊆ 𝔨`; every `X` is its Peirce parts for `e = [2]⁻¹(s + q⁻¹)`, and `𝔨 ∩ 𝔭 = 0`.
On the block, `J = [2]⁻¹(2σ₀ − h)` is `diag(1, −1)` and `𝔨`, `𝔭` are the diagonal and
off-diagonal matrices. -/
theorem photon_cartan_split_flag_free {q u b : R} (hu : q * u = 1) (hb : (q + u) * b = 1)
    (s : A) (hs : s * s = (q - u) • s + 1) :
    ((s1 q u * s1 q u = (q - u) • s1 q u + 1 ∧
      s2 q u b * s2 q u b = (q - u) • s2 q u b + 1 ∧
      s1 q u * s2 q u b * s1 q u = s2 q u b * s1 q u * s2 q u b ∧
      trace (s2 q u b) = q - u ∧ det (s2 q u b) = -1) ∧
    (s2 q u b * s2inv q u b = 1 ∧ s1 q u * s2inv q u b = V q u b ∧
      trace (V q u b) = -(1 + (q - u) ^ 2) ∧ det (V q u b) = 1) ∧
    ((∀ X Y : Module.End R (Fin 2 → R), IsP X → IsP Y → IsK (X * Y - Y * X)) ∧
      (∀ D X : Module.End R (Fin 2 → R), IsK D → IsP X → IsP (D * X - X * D)) ∧
      (∀ X Y Z : Module.End R (Fin 2 → R), IsP X → IsP Y → IsP Z →
        IsP ((X * Y - Y * X) * Z - Z * (X * Y - Y * X))) ∧
      IsK (s1 q u) ∧ ent (s2 q u b) 1 0 = b ∧ ent (V q u b) 1 0 = -u * b ∧
      (∀ φ0 φ1 φ01 : R,
        ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 0 1 =
            (φ1 + φ01 * q) * ((q ^ 2 + 1 + u ^ 2) * b) ∧
          ent (photon (q := q) (u := u) (b := b) φ0 φ1 φ01) 1 0 = (φ1 - φ01 * u) * b)) ∧
    (ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(1 - b ^ 2) ∧
      ent (V q u b) 0 1 * ent (V q u b) 1 0 = -(b * ((q - b) + u)) ∧
      ent (V q u b) 0 1 * ent (V q u b) 1 0 = ((q - b) - q) * (q * (q - b) + 1) * u) ∧
    (trace (s1 q u - s2 q u b) = 0 ∧
      ∀ x y : R, IsUnit x → IsUnit y → x * y * x = y * x * y → x = y)) ∧
    ((∀ X Y : A, InK s X → InP (q - u) s Y → InP (q - u) s (X * Y - Y * X)) ∧
      (∀ X Y : A, InP (q - u) s X → InP (q - u) s Y → InK s (X * Y - Y * X)) ∧
      (∀ X : A, X = kpart u b s X + ppart u b s X ∧ InK s (kpart u b s X) ∧
        InP (q - u) s (ppart u b s X)) ∧
      (∀ X : A, InK s X → InP (q - u) s X → X = 0)) ∧
    ((IsK (Jblk q u b) ∧ ent (Jblk q u b) 0 0 = 1 ∧ ent (Jblk q u b) 1 1 = -1) ∧
      (∀ X, InK (s1 q u) X ↔
        IsK X) ∧
      (∀ X, InP (q - u) (s1 q u) X ↔
        IsP X)) := by
  have H : Hyp q u b s := ⟨hu, hb, hs⟩
  exact ⟨photon_cartan_split hu hb, ⟨fun X Y hX hY => comm_k_p _ s X Y hX hY, fun X Y hX hY => comm_p_p _ s X Y hX hY,
    fun X => ⟨decomp u b s X, kpart_mem H X, ppart_mem H X⟩, fun X hk hp => k_inf_p H X hk hp⟩,
    ⟨J_s1 hb, inK_s1_iff hb, inP_s1_iff hb⟩⟩

end Block

end QOU.MassTheory.PhotonCartanSplit
