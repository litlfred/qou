/-
# The charged W exchange inside a crossing, and the n → p e⁻ ν̄ amplitude `M(q)`

Bean `qou-99qc` (N1), also `qou-g0jn`, `qou-0whz`. Owner (Carl), 2026-11-20: the bar image of a photon is
NOT taken to be a photon (so `φ₀, φ₁` stay underived); derive the W as a charged element and the β-decay
amplitude; *"the β-decay rate should depend on q"*. Pre-registered in
`computations/probes/qbeta_n1_charged_w/PREREGISTRATION.md`.

## Setting

`V = K²`, basis `u` (`K u = q u`, `T³ = +½`) and `d`. On `V ⊗ V` (basis `uu, ud, du, dd`) the Jimbo
crossing `Rc` (`uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + h du`, `dd ↦ q dd`, `h = q − q⁻¹`), the same matrix as
`IsospinRaisingRoundTrip.Rc` (#8632, re-stated here so this file depends on Mathlib only).

## Part A — the strand-tracked crossing has a charged part, and it is chiral

`Rc` labels its output by POSITION. Re-labelled by STRAND (compose with the swap `P`):

* `Rc_strand`    : `P·Rc = R₀ + h·(E⊗F)` (positive crossing),
* `Rcinv_strand` : `P·Rc⁻¹ = R₀' − h·(F⊗E)` (negative crossing), with `Rc⁻¹ = Rc − h` (`Rc_mul_inv`).

`R₀, R₀'` are diagonal (charge-neutral on each strand, `R0_neutral`). `E⊗F` raises the charge of the strand
entering on the left by one and lowers the other (`EF_raises`, `EF_total`); `F⊗E` does the opposite
(`FE_lowers`). So a positive crossing carries **only** a `W⁺`-type exchange, with coupling `+h`, and a negative
crossing **only** the opposite exchange, with coupling `−h`. Charge conjugation `u ↔ d` swaps the two
(`chargeConj_EF`). The W exchange is therefore not bar-closed: `σ ↦ σ⁻¹` sends `+h·E⊗F` to `−h·F⊗E`.
`beta_vertex_pos`, `beta_vertex_neg`: with a `d` quark on the left strand and a `ν = u` lepton on the right,
the amplitude `d ν → u e⁻` is `h` for `σ` and `0` for `σ⁻¹`.

(The off-diagonal `ud ↔ du` of `Rc` itself is a transposition: no strand changes flavour. That is the term
`qou-g0jn` RESULT 1 measured. The flavour-changing term is the `h` term, visible only after strand tracking.)

## Part B — the lepton strand passing a three-strand nucleon gives `h·q·T⁺`

On `V^{⊗4}`, sector with two `u` (6 states `uudd, udud, uddu, duud, dudu, dduu`), `S1, S2, S3` are `σ₁, σ₂, σ₃`.
Nucleon on positions 1–3, lepton strand on position 4.

* `passage_left_pos` / `beta_amp_left_pos` : for the leftward positive passage `σ₁σ₂σ₃`, the block
  `n ⊗ ν → e⁻ ⊗ p` is **`(h·q)·T⁺`** with `T⁺ = Δ²(E)` (`Eu`, the Jimbo coproduct of #8632). So the
  isospin raising operator that #8632 posited as `n → p` is DERIVED here from a lepton crossing the nucleon,
  with coupling `h·q`.
* `noflip_left_pos` : the charge-neutral block is `q·1`.
* `reverse_left_pos` : the same braid gives `0` for `p ⊗ e⁻ → ν ⊗ n` (chirality).
* `beta_amp_left_neg` : the leftward negative passage gives `0` for `n ν → p e⁻`.
* `beta_amp_right_neg` : the rightward negative passage gives **`−(h/q)·T⁺`**, and `−h/q` is the bar image
  `q ↦ q⁻¹` of `h·q` (`bar_coupling`).

## Part C — `|M|²`

* `Eu_transpose` : `T⁺ᵀ = T⁻`, so in the tensor basis `AᵀA = (hq)²·T⁻T⁺`.
* `normSq_isospinHalf` : for every neutron state in the isospin-½ eigenspace (`span{(−q,1,0), (−q²,0,1)}`,
  where `T⁻T⁺ = 1`), `‖A v‖² = (hq)²·‖v‖² = (q² − 1)²·‖v‖²`.
* `normSq_isospinThreeHalf` : on isospin 3/2, `(hq)²·[2]²`.
* `amp_at_one`, `normSq_strictMono` : the amplitude vanishes at `q = 1`; for `1 < q < q'` the rate factor
  `(q² − 1)²` is strictly increasing.

## What is NOT proved

That the lepton is a second copy of `V` with `ν = u, e⁻ = d` (an assumption, as in `qou-g0jn` PRE-REG 3);
which passage (leftward positive, coupling `hq`, or rightward negative, `h/q`) is the physical one; any MeV
scale (`G_F` does not emerge); the Gamow–Teller (spin) part. The electron here is the `d` of the lepton strand,
NOT the `e⁻ = σ₀σ₁σ₀` coordinate of the γγ normal form, and the photon weights do not enter.

Base ring (§7c): generic `[CommRing K]` with `IsUnit q`; an ordered ring only for `normSq_strictMono`. No `ℝ`, no `sorry`.

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [kassel1995] Quantum Groups, Springer GTM 155, §VIII (universal R-matrix of U_q(sl₂))
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.QStep

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false

namespace QOU.QuarkState.ChargedCurrentW

open Finset

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back. `ktr X` is the transpose operator and `ksub X r c` the block of
`X` with rows `r` and columns `c`. -/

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

/-- The block of `X` with rows `r` and columns `c`: `ent (ksub X r c) i j = ent X (r i) (c j)`. -/
def ksub {k l : Type*} [Fintype l] [DecidableEq l] (X : Module.End R (n → R)) (r : k → n)
    (c : l → n) : (l → R) →ₗ[R] (k → R) :=
  kop fun i j => ent X (r i) (c j)

theorem ent_ksub {k l : Type*} [Fintype l] [DecidableEq l] (X : Module.End R (n → R))
    (r : k → n) (c : l → n) (i : k) (j : l) : ent (ksub X r c) i j = ent X (r i) (c j) := by
  rw [ksub, ent_kop]

end Kernel


variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

private theorem inv_of_mul_eq_one' {a b : K} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (ri q)
/-! ## Part A: `V ⊗ V`, basis `uu, ud, du, dd` (columns are images) -/

/-- Jimbo `Ř`. -/
noncomputable def Rc (q : K) : Module.End K (Fin 4 → K) :=
  kop ![![q, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, q - ri q, 0], ![0, 0, 0, q]]

/-- The swap `P`. -/
def swap : Module.End K (Fin 4 → K) := kop ![![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, 0, 0], ![0, 0, 0, 1]]

/-- `E ⊗ F` : `du ↦ ud` (left strand `d → u`, right strand `u → d`). -/
def EF : Module.End K (Fin 4 → K) := kop ![![0, 0, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]]

/-- `F ⊗ E` : `ud ↦ du`. -/
def FE : Module.End K (Fin 4 → K) := kop ![![0, 0, 0, 0], ![0, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 0, 0]]

/-- Neutral part of the positive crossing. -/
noncomputable def R0 (q : K) : Module.End K (Fin 4 → K) := kop ![![q, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, q]]

/-- Neutral part of the negative crossing. -/
noncomputable def R0' (q : K) : Module.End K (Fin 4 → K) := kop ![![ri q, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, ri q]]

/-- `K ⊗ 1` (charge of the left strand). -/
noncomputable def K1 (q : K) : Module.End K (Fin 4 → K) := kop ![![q, 0, 0, 0], ![0, q, 0, 0], ![0, 0, ri q, 0], ![0, 0, 0, ri q]]

/-- `1 ⊗ K` (charge of the right strand). -/
noncomputable def K2 (q : K) : Module.End K (Fin 4 → K) := kop ![![q, 0, 0, 0], ![0, ri q, 0, 0], ![0, 0, q, 0], ![0, 0, 0, ri q]]

/-- Charge conjugation `u ↔ d` on both strands. -/
def Cc : Module.End K (Fin 4 → K) := kop ![![0, 0, 0, 1], ![0, 0, 1, 0], ![0, 1, 0, 0], ![1, 0, 0, 0]]

/-- Entrywise check of a `4 × 4` identity. -/
local macro "mat4" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_one, ent_zero, Fin.sum_univ_four] <;> (try ring)))

theorem swap_sq : (swap : Module.End K (Fin 4 → K)) * swap = 1 := by
  simp only [swap]; mat4

/-- **Strand-tracked positive crossing:** `P·Ř = R₀ + h·(E⊗F)`. -/
theorem Rc_strand (q : K) : swap * Rc q = R0 q + hh q • EF := by
  simp only [swap, Rc, R0, EF, hh]; mat4

/-- **Strand-tracked negative crossing:** `P·Ř⁻¹ = R₀' − h·(F⊗E)`, with `Ř⁻¹ = Ř − h`. -/
theorem Rcinv_strand (q : K) : swap * (Rc q - hh q • 1) = R0' q - hh q • FE := by
  simp only [swap, Rc, R0', FE, hh]; mat4

/-- `Ř − h` is the inverse of `Ř`. -/
theorem Rc_mul_inv (q : K) (hq : IsUnit q) : Rc q * (Rc q - hh q • 1) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [Rc, hh, QStep.stepTwo]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_one, ent_zero, Fin.sum_univ_four] <;> (try ring_nf)
  · linear_combination (1) * e
  · linear_combination (1) * e

theorem R0_neutral (q : K) : K1 q * R0 q = R0 q * K1 q ∧ K2 q * R0 q = R0 q * K2 q := by
  constructor <;> (simp only [K1, K2, R0]; mat4)

theorem R0'_neutral (q : K) : K1 q * R0' q = R0' q * K1 q ∧ K2 q * R0' q = R0' q * K2 q := by
  constructor <;> (simp only [K1, K2, R0']; mat4)

/-- `E⊗F` raises the left strand's charge: `(K⊗1)(E⊗F) = q²·(E⊗F)(K⊗1)`, and lowers the right one. -/
theorem EF_raises (q : K) (hq : IsUnit q) :
    K1 q * EF = q ^ 2 • (EF * K1 q) ∧ K2 q * EF = (ri q) ^ 2 • (EF * K2 q) := by
  have e := Ring.mul_inverse_cancel q hq
  constructor <;> (simp only [K1, K2, EF]) <;>
    refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_one, ent_zero, Fin.sum_univ_four] <;> (try ring_nf)
  · linear_combination (-q) * e
  · linear_combination (-(ri q)) * e

/-- `F⊗E` lowers the left strand's charge. -/
theorem FE_lowers (q : K) (hq : IsUnit q) :
    K1 q * FE = (ri q) ^ 2 • (FE * K1 q) ∧ K2 q * FE = q ^ 2 • (FE * K2 q) := by
  have e := Ring.mul_inverse_cancel q hq
  constructor <;> (simp only [K1, K2, FE]) <;>
    refine ext_ent fun i j => ?_ <;> fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_one, ent_zero, Fin.sum_univ_four] <;> (try ring_nf)
  · linear_combination (-(ri q)) * e
  · linear_combination (-q) * e

/-- Total charge is conserved by the exchange. -/
theorem EF_total (q : K) : (K1 q * K2 q) * EF = EF * (K1 q * K2 q) := by
  simp only [K1, K2, EF]; mat4

/-- Charge conjugation exchanges the two currents. -/
theorem chargeConj_EF : (Cc : Module.End K (Fin 4 → K)) * EF * Cc = FE := by
  simp only [Cc, EF, FE]; mat4

/-- **The β vertex of one positive crossing:** strand-tracked, `d ν ↦ u e⁻` with amplitude `h`
(input `du` = index 2, output `ud` = index 1). -/
theorem beta_vertex_pos (q : K) : ent ((swap : Module.End K (Fin 4 → K)) * Rc q) 1 2 = hh q := by
  rw [Rc_strand]; simp [R0, EF, ent_add, ent_smul, ent_kop]

/-- **Chirality:** the negative crossing has no `d ν ↦ u e⁻` term. -/
theorem beta_vertex_neg (q : K) (hq : IsUnit q) : ent ((swap : Module.End K (Fin 4 → K)) * (Rc q - hh q • 1)) 1 2 = 0 := by
  rw [Rcinv_strand q]; simp [R0', FE, ent_sub, ent_smul, ent_kop]

/-! ## Part B: the lepton strand passing a three-strand nucleon

Sector of `V^{⊗4}` with two `u`; basis `uudd, udud, uddu, duud, dudu, dduu` (indices `0 … 5`). -/

/-- `σ₁` on the sector. -/
noncomputable def S1 (q : K) : Module.End K (Fin 6 → K) :=
  kop ![![q, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 1, 0, q - ri q, 0, 0], ![0, 0, 1, 0, q - ri q, 0], ![0, 0, 0, 0, 0, q]]

/-- `σ₂` on the sector. -/
noncomputable def S2 (q : K) : Module.End K (Fin 6 → K) :=
  kop ![![0, 1, 0, 0, 0, 0], ![1, q - ri q, 0, 0, 0, 0], ![0, 0, q, 0, 0, 0], ![0, 0, 0, q, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, q - ri q]]

/-- `σ₃` on the sector. -/
noncomputable def S3 (q : K) : Module.End K (Fin 6 → K) :=
  kop ![![q, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 1, q - ri q, 0, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 1, q - ri q, 0], ![0, 0, 0, 0, 0, q]]

/-- Entrywise check of a `6 × 6` identity. -/
local macro "mat6" : tactic =>
  `(tactic| (refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_zero, ent_ksub, Fin.sum_univ_succ] <;> (try ring)))

theorem S13_comm (q : K) : S1 q * S3 q = S3 q * S1 q := by simp only [S1, S3]; mat6

/-- `σ₂σ₃` on the sector. -/
noncomputable def S23 (q : K) : Module.End K (Fin 6 → K) :=
  kop ![![0, 0, 1, 0, 0, 0], ![q, 0, q - ri q, 0, 0, 0], ![0, q, q * (q - ri q), 0, 0, 0], ![0, 0, 0, 0, q, 0], ![0, 0, 0, 0, 0, q], ![0, 0, 0, 1, q - ri q, q * (q - ri q)]]

theorem S23_eq (q : K) : S2 q * S3 q = S23 q := by simp only [S2, S3, S23]; mat6

/-- The leftward positive passage `σ₁σ₂σ₃` (lepton from position 4 to 1). -/
noncomputable def Lpass (q : K) : Module.End K (Fin 6 → K) :=
  kop ![![0, 0, q, 0, 0, 0], ![0, 0, 0, 0, q, 0], ![0, 0, 0, 0, 0, q], ![q, 0, q - ri q, 0, q * (q - ri q), 0], ![0, q, q * (q - ri q), 0, 0, q * (q - ri q)], ![0, 0, 0, q, q * (q - ri q), q ^ 2 * (q - ri q)]]

theorem passage_left_pos (q : K) (hq : IsUnit q) : S1 q * S2 q * S3 q = Lpass q := by
  rw [mul_assoc, S23_eq]; simp only [S1, S23, Lpass]; mat6

/-- `T⁺ = Δ²(E) : W₋ → W₊` (Jimbo; bases `udd, dud, ddu` → `duu, udu, uud`), as in #8632. -/
noncomputable def Eu (q : K) : Module.End K (Fin 3 → K) := kop ![![0, 1, q], ![1, 0, 1], ![ri q, 1, 0]]

/-- `T⁻ = Δ²(F) : W₊ → W₋`. -/
noncomputable def Fd (q : K) : Module.End K (Fin 3 → K) := kop ![![0, 1, ri q], ![1, 0, 1], ![q, 1, 0]]

/-- `n ⊗ ν` : `udd·u, dud·u, ddu·u`. -/
def inNnu : Fin 3 → Fin 6 := ![2, 4, 5]
/-- `e⁻ ⊗ p` : `d·duu, d·udu, d·uud`. -/
def outEp : Fin 3 → Fin 6 := ![5, 4, 3]
/-- `ν ⊗ n` : `u·udd, u·dud, u·ddu`. -/
def outNuN : Fin 3 → Fin 6 := ![0, 1, 2]
/-- `p ⊗ e⁻` : `duu·d, udu·d, uud·d`. -/
def inPe : Fin 3 → Fin 6 := ![3, 1, 0]

/-- **The β amplitude of the leftward positive passage is `(h·q)·T⁺`.** -/
theorem beta_amp_left_pos (q : K) (hq : IsUnit q) :
    ksub (S1 q * S2 q * S3 q) outEp inNnu = (hh q * q) • Eu q := by
  have e := Ring.mul_inverse_cancel q hq
  rw [passage_left_pos q hq]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [Lpass, Eu, outEp, inNnu, hh, QStep.stepTwo, ent_ksub, ent_smul, ent_kop] <;> (try ring_nf)
  · linear_combination ((ri q) - q) * e

/-- The charge-neutral part of the same passage is `q·1`. -/
theorem noflip_left_pos (q : K) (hq : IsUnit q) :
    ksub (S1 q * S2 q * S3 q) outNuN inNnu = q • (1 : Module.End K (Fin 3 → K)) := by
  rw [passage_left_pos q hq]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [Lpass, outNuN, inNnu, ent_ksub, ent_smul, ent_kop, ent_one]

/-- **Chirality:** the same braid never takes `p ⊗ e⁻` to `ν ⊗ n`. -/
theorem reverse_left_pos (q : K) (hq : IsUnit q) :
    ksub (S1 q * S2 q * S3 q) outNuN inPe = 0 := by
  rw [passage_left_pos q hq]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [Lpass, outNuN, inPe, ent_ksub, ent_kop, ent_zero]

/-- The leftward negative passage `σ₁⁻¹σ₂⁻¹σ₃⁻¹` (each `σᵢ⁻¹ = σᵢ − h`). -/
noncomputable def Lneg (q : K) : Module.End K (Fin 6 → K) :=
  (S1 q - hh q • 1) * (S2 q - hh q • 1) * (S3 q - hh q • 1)

/-- **Chirality:** the leftward negative passage has no `n ν → p e⁻` block. -/
theorem beta_amp_left_neg (q : K) (hq : IsUnit q) : ksub (Lneg q) outEp inNnu = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [Lneg, S1, S2, S3, hh, QStep.stepTwo]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_zero, ent_ksub, Fin.sum_univ_succ, outEp, inNnu]

/-- The rightward negative passage `σ₃⁻¹σ₂⁻¹σ₁⁻¹` (lepton from position 1 to 4). -/
noncomputable def Rneg (q : K) : Module.End K (Fin 6 → K) :=
  (S3 q - hh q • 1) * (S2 q - hh q • 1) * (S1 q - hh q • 1)

/-- `ν ⊗ n` as input : `u·udd, u·dud, u·ddu`. -/
def inNuN : Fin 3 → Fin 6 := ![0, 1, 2]

/-- **The rightward negative passage gives `−(h/q)·T⁺`.** -/
theorem beta_amp_right_neg (q : K) (hq : IsUnit q) :
    ksub (Rneg q) inPe inNuN = (-(hh q * ri q)) • Eu q := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [Rneg, S1, S2, S3, Eu, hh, QStep.stepTwo]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_zero, ent_ksub, Fin.sum_univ_succ, inPe, inNuN, Eu] <;> (try ring_nf)
  · linear_combination (-(ri q) + q) * e

/-- **The two couplings are bar images:** `(h·q)|_{q ↦ q⁻¹} = −h/q`. -/
theorem bar_coupling (q : K) (hq : IsUnit q) : hh (ri q) * ri q = -(hh q * ri q) := by
  have e := Ring.mul_inverse_cancel q hq
  have hii : ri (ri q) = q := inv_of_mul_eq_one' (by rw [mul_comm]; exact e)
  simp only [hh, QStep.stepTwo, hii]; ring

/-! ## Part C: `|M|²` -/

theorem Eu_transpose (q : K) : ktr (Eu q) = Fd q := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [Eu, Fd, ent_ktr, ent_kop]

/-- `T⁻T⁺` is `1` on the isospin-½ vectors `(−q, 1, 0)`, `(−q², 0, 1)`. -/
theorem FE_isospinHalf (q : K) (hq : IsUnit q) (a b : K) :
    (Fd q * Eu q) ![-(a * q) - b * q ^ 2, a, b] = ![-(a * q) - b * q ^ 2, a, b] := by
  have e := Ring.mul_inverse_cancel q hq
  ext i; fin_cases i <;> simp [Fd, Eu, Module.End.mul_apply, kop_apply, Fin.sum_univ_three]
    <;> (try ring_nf)
  · linear_combination (-(ri q)*q*b - (ri q)*a - b) * e
  · linear_combination (-q*b - a) * e

/-- `T⁻T⁺` is `[2]²` on the isospin-3/2 vector `(q⁻², q⁻¹, 1)`. -/
theorem FE_isospinThreeHalf (q : K) (hq : IsUnit q) (c : K) :
    (Fd q * Eu q) ![c * ri q ^ 2, c * ri q, c] = (q + ri q) ^ 2 • ![c * ri q ^ 2, c * ri q, c] := by
  have e := Ring.mul_inverse_cancel q hq
  ext i; fin_cases i <;> simp [Fd, Eu, Module.End.mul_apply, kop_apply, Fin.sum_univ_three]
    <;> (try ring_nf)
  · linear_combination (-c*(2*(ri q)^2 + (ri q)*q + 1)) * e
  · linear_combination (-c*(2*(ri q) + q)) * e
  · linear_combination (-c) * e

/-- **`|M|²` on the isospin-½ neutron:** `‖A v‖² = (hq)²·‖v‖² = (q² − 1)²·‖v‖²`. -/
theorem normSq_isospinHalf (q : K) (hq : IsUnit q) (a b : K) :
    let v : Fin 3 → K := ![-(a * q) - b * q ^ 2, a, b]
    let A := (hh q * q) • Eu q
    (A v) ⬝ᵥ (A v) = (q ^ 2 - 1) ^ 2 * (v ⬝ᵥ v) := by
  simp only [hh, QStep.stepTwo, Eu, LinearMap.smul_apply, kop_apply, dotProduct, Fin.sum_univ_three]
  have e := Ring.mul_inverse_cancel q hq
  simp [kop_apply, Fin.sum_univ_three]
  · linear_combination ((ri q)^3*q^5*b^2 + 2*(ri q)^3*q^4*a*b
      + (ri q)^3*q^3*a^2 - 2*(ri q)^2*q^6*b^2 - 4*(ri q)^2*q^5*a*b - 2*(ri q)^2*q^4*a^2
      + (ri q)^2*q^4*b^2 - (ri q)^2*q^2*a^2 + (ri q)*q^7*b^2 + 2*(ri q)*q^6*a*b
      + (ri q)*q^5*a^2 - (ri q)*q^5*b^2 + 2*(ri q)*q^4*a*b + 3*(ri q)*q^3*a^2 + (ri q)*q*a^2
      + (ri q)*q*b^2 - q^6*b^2 - 4*q^5*a*b - 3*q^4*a^2 + q^4*b^2
      + 2*q^3*a*b - q^2*a^2 - 2*q^2*b^2 + a^2 + b^2) * e

/-- **`|M|²` on the isospin-3/2 state:** `(hq)²·[2]²·‖v‖²`. -/
theorem normSq_isospinThreeHalf (q : K) (hq : IsUnit q) (c : K) :
    let v : Fin 3 → K := ![c * ri q ^ 2, c * ri q, c]
    let A := (hh q * q) • Eu q
    (A v) ⬝ᵥ (A v) = (q ^ 2 - 1) ^ 2 * (q + ri q) ^ 2 * (v ⬝ᵥ v) := by
  simp only [hh, QStep.stepTwo, Eu, LinearMap.smul_apply, kop_apply, dotProduct, Fin.sum_univ_three]
  have e := Ring.mul_inverse_cancel q hq
  simp [kop_apply, Fin.sum_univ_three]
  · linear_combination (c^2*((ri q)^7*q - 2*(ri q)^6*q^2 + (ri q)^6
      + 3*(ri q)^5*q - 2*(ri q)^4*q^4 - 2*(ri q)^4*q^2 + (ri q)^4 - (ri q)^3*q^5 + 2*(ri q)^3*q^3
      + 3*(ri q)^3*q - 3*(ri q)^2*q^4 + (ri q)^2 - (ri q)*q^5 - (ri q)*q^3 + 2*(ri q)*q - 3*q^4
      + q^2)) * e

/-- The coupling vanishes at `q = 1`. -/
theorem amp_at_one : hh (1 : K) * 1 = 0 := by simp [hh, QStep.stepTwo, Ring.inverse_one]

/-- `h·q = q² − 1`. -/
theorem coupling_eq (q : K) (hq : IsUnit q) : hh q * q = q ^ 2 - 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [hh, QStep.stepTwo]; linear_combination (-1 : K) * e

section Ordered

variable {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]

/-- **The rate factor increases with `q` above `1`.** -/
theorem normSq_strictMono {q q' : L} (h1 : 1 < q) (h2 : q < q') :
    (q ^ 2 - 1) ^ 2 < (q' ^ 2 - 1) ^ 2 := by
  have a : 0 < q ^ 2 - 1 := by nlinarith
  have b : q ^ 2 - 1 < q' ^ 2 - 1 := by nlinarith
  nlinarith

end Ordered

end QOU.QuarkState.ChargedCurrentW
