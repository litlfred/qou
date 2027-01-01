import QOU.MassTheory.NeutronFourStrand

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The nucleon split from the four-strand lepton reading

Beans `qou-myts` (nucleon split), related `qou-99qc`. Pre-registered in
`computations/probes/nucleon_split_four_strand/PREREGISTRATION.md`; audit
`docs/audits/2026-11-27-nucleon-split-four-strand.md`.

## Setting

`QOU.MassTheory.NeutronFourStrand` (choice C-lep): the `T³ = 0` block of `V^{⊗4}` is
`N ⊕ P`, `N = n⊗ν`, `P = p⊗e`, with `σ₁, σ₂` block-diagonal and `σ₃` (third quark × lepton)
mapping `N ↔ P`. The sector traces `trN`, `trP` are the traces with the lepton strand coloured
`ν`, resp. `e`. With `K^{⊗4} = 1` on both sectors and the same `[2]_q⁴` on both, the Gibbs map of
`NucleonSplitGibbsCoulomb` reads `m_n − m_p = E₀ · log(trP(β)/trN(β))`. The spectator word
`V³ ⊗ 1` gives ratio `1` (`NeutronFourStrand.trN_V3_eq_trP_V3`), so the split comes only from
the lepton's crossings.

## What is proved (generic `[CommRing R]`, no number enters)

Operators live on `Module.End R (Ix → R)`, `Ix = Fin 3 ⊕ Fin 3`: the generators of
`NeutronFourStrand` enter as `kop (s1 q)` and so on, entries are read with `ent`, `trNE`, `trPE`
are the sector traces (traces of the compressions `blkN`, `blkP`) and `blk g g'` is the
block-diagonal operator `g ⊕ g'`.

1. **Words.** Explicit block operators of `L = σ₃σ₂σ₁²σ₂σ₃` (the lepton loops once around the
   whole nucleon), `L⁻¹`, and the pure-braid generators `A_{k4}^{±1}` (the lepton loops around
   quark strand `k`), each proved equal to its braid word step by step (`Lp_eq`, …).
2. **`L` sees the nucleon, not a quark** (`Lp_comm_s1`, `Lp_comm_s2`): `L` commutes with `σ₁, σ₂`
   on the block. Hence (`trN_conj_mul`, `trP_conj_mul`) the sector traces of `M·L` are
   invariant under conjugating `M` by any block-diagonal invertible `G` commuting with `L`, in
   particular by every word in `σ₁^{±1}, σ₂^{±1}`: the headline does not depend on the
   representative of the nucleon word in its `B₃` conjugacy class.
3. **`L` on the proton sector** (`Lp_blockP`): the `P`-block of `L` is `q² · 1`, so
   `trP(V³L) = q² · trP(V³)` (`trP_V3_Lp_eq`).
4. **Closed forms** (`trN_V3_Lp`, `trP_V3_Lp`, …, `trN_V3_A14m`, `trP_V3_A14m`, and the
   single-crossing references `trN_V3_s3`, …): exact Laurent polynomials in `q`.
5. **Headline ratio and chirality** (`ratio_Lp`, `ratio_Lm_eq_inv`): with
   `S(q) = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1` (the spectator polynomial,
   `tr V³ = −S/q⁶`) and `Λ(q) = q¹⁶ − 4q¹⁴ + 6q¹² − 10q¹⁰ + 11q⁸ − 10q⁶ + 6q⁴ − 4q² + 1`,
   `trP(V³L)/trN(V³L) = q²S/Λ`, and the mirror word `L⁻¹` gives exactly the reciprocal. The
   magnitude of the split is chirality-free; only its sign depends on `L` vs `L⁻¹`.

## Scope

Sector traces are lepton-coloured traces: invariant under `B₃` conjugation of the nucleon word
(point 2) but not under `B₄` conjugation that moves the lepton strand. No numerical value enters.
The identity `L = Δ₄²Δ₃⁻²` is checked in the probe on the block, not proved here.
-/

noncomputable section

namespace QOU.Nuclear.NucleonSplitFourStrand

open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.MassTheory.NeutronFourStrand

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M` on `n → R`; `ent X i j` reads
an entry back. The braid generators of `NeutronFourStrand` are kernels on the block `Ix = Fin 3 ⊕ Fin 3`, so
their operators are `kop (s1 q)` and so on. -/
section Kernel
variable {R : Type*} [CommRing R] {m n p : Type*} [Fintype n]

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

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


variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse


/-! ## Sectors and block-diagonal operators

`e : (Ix → R) ≃ (Fin 3 → R) × (Fin 3 → R)` splits a vector on the block into its `N` and `P`
parts. `blkN X`, `blkP X` are the compressions of `X` to the two sectors, `trNE`, `trPE` their
traces (the sector traces), and `blk g g'` the block-diagonal operator `g ⊕ g'`. -/

/-- The sector splitting. -/
abbrev e : (Ix → R) ≃ₗ[R] (Fin 3 → R) × (Fin 3 → R) :=
  LinearEquiv.sumArrowLequivProdArrow (Fin 3) (Fin 3) R R

/-- Compression to the neutron sector. -/
def blkN (X : Module.End R (Ix → R)) : Module.End R (Fin 3 → R) :=
  LinearMap.fst R _ _ ∘ₗ e.toLinearMap ∘ₗ X ∘ₗ e.symm.toLinearMap ∘ₗ LinearMap.inl R _ _

/-- Compression to the proton sector. -/
def blkP (X : Module.End R (Ix → R)) : Module.End R (Fin 3 → R) :=
  LinearMap.snd R _ _ ∘ₗ e.toLinearMap ∘ₗ X ∘ₗ e.symm.toLinearMap ∘ₗ LinearMap.inr R _ _

/-- The block-diagonal operator `g ⊕ g'`. -/
def blk (g g' : Module.End R (Fin 3 → R)) : Module.End R (Ix → R) :=
  e.symm.toLinearMap ∘ₗ g.prodMap g' ∘ₗ e.toLinearMap

/-- Sector traces on operators. -/
def trNE (X : Module.End R (Ix → R)) : R := LinearMap.trace R _ (blkN X)
def trPE (X : Module.End R (Ix → R)) : R := LinearMap.trace R _ (blkP X)

theorem e_symm_single_inl (i : Fin 3) :
    e.symm (Pi.single i (1 : R), 0) = Pi.single (Sum.inl i) 1 := by
  funext x; rcases x with x | x <;> simp [Pi.single_apply]

theorem e_symm_single_inr (i : Fin 3) :
    e.symm (0, Pi.single i (1 : R)) = Pi.single (Sum.inr i) 1 := by
  funext x; rcases x with x | x <;> simp [Pi.single_apply]

theorem ent_blkN (X : Module.End R (Ix → R)) (i j : Fin 3) :
    ent (blkN X) i j = ent X (Sum.inl i) (Sum.inl j) := by
  simp only [ent, blkN, LinearMap.comp_apply, LinearMap.inl_apply, LinearEquiv.coe_coe,
    e_symm_single_inl, LinearMap.fst_apply]
  rfl

theorem ent_blkP (X : Module.End R (Ix → R)) (i j : Fin 3) :
    ent (blkP X) i j = ent X (Sum.inr i) (Sum.inr j) := by
  simp only [ent, blkP, LinearMap.comp_apply, LinearMap.inr_apply, LinearEquiv.coe_coe,
    e_symm_single_inr, LinearMap.snd_apply]
  rfl

theorem trNE_eq_sum (X : Module.End R (Ix → R)) :
    trNE X = ∑ i : Fin 3, ent X (Sum.inl i) (Sum.inl i) := by
  rw [trNE, trace_eq_sum]; simp only [ent_blkN]

theorem trPE_eq_sum (X : Module.End R (Ix → R)) :
    trPE X = ∑ i : Fin 3, ent X (Sum.inr i) (Sum.inr i) := by
  rw [trPE, trace_eq_sum]; simp only [ent_blkP]

theorem blkN_blk_mul (g g' : Module.End R (Fin 3 → R)) (X : Module.End R (Ix → R)) :
    blkN (blk g g' * X) = g * blkN X := by
  apply LinearMap.ext; intro v; simp [blkN, blk]

theorem blkN_mul_blk (g g' : Module.End R (Fin 3 → R)) (X : Module.End R (Ix → R)) :
    blkN (X * blk g g') = blkN X * g := by
  apply LinearMap.ext; intro v; simp [blkN, blk]

theorem blkP_blk_mul (g g' : Module.End R (Fin 3 → R)) (X : Module.End R (Ix → R)) :
    blkP (blk g g' * X) = g' * blkP X := by
  apply LinearMap.ext; intro v; simp [blkP, blk]

theorem blkP_mul_blk (g g' : Module.End R (Fin 3 → R)) (X : Module.End R (Ix → R)) :
    blkP (X * blk g g') = blkP X * g' := by
  apply LinearMap.ext; intro v; simp [blkP, blk]

theorem blk_mul_blk (g g' h h' : Module.End R (Fin 3 → R)) :
    blk g g' * blk h h' = blk (g * h) (g' * h') := by
  apply LinearMap.ext; intro v; simp [blk]

theorem blkP_one : blkP (1 : Module.End R (Ix → R)) = 1 := by
  apply LinearMap.ext; intro v; simp [blkP]

theorem blk_one : blk (1 : Module.End R (Fin 3 → R)) 1 = 1 := by
  apply LinearMap.ext; intro v; simp [blk]

/-- The kernel on the block with sector blocks `A` (`N → N`), `B` (`P → N`), `C` (`N → P`),
`D` (`P → P`). -/
def blk4 (A B C D : Fin 3 → Fin 3 → R) : Ix → Ix → R := fun i j =>
  Sum.elim (fun a => Sum.elim (A a) (B a) j) (fun c => Sum.elim (C c) (D c) j) i

/-- `σ₁⁻¹` on the block (a kernel, like the generators of `NeutronFourStrand`). -/
def s1Inv (q : R) : Ix → Ix → R := blk4 (B₁Inv q) 0 0 (A₁Inv q)

/-- Entrywise check of a product identity of operators on the `6`-dimensional block. -/
syntax "blk6" "[" Lean.Parser.Tactic.simpLemma,* "]" : tactic
macro_rules
  | `(tactic| blk6 [$ids,*]) => `(tactic| (
      have _e := Ring.mul_inverse_cancel _ ‹IsUnit _›
      refine ext_ent fun i j => ?_
      rcases i with i | i <;> rcases j with j | j <;> fin_cases i <;> fin_cases j <;>
        simp [$ids,*, ent_mul, ent_kop, s1, s2, s2Inv, s3, s3Inv, s1Inv, E, Et, B₁, B₂, A₁, A₂,
          B₁Inv, B₂Inv, A₁Inv, A₂Inv, Fintype.sum_sum_type, Fin.sum_univ_three, blk4] <;>
        first | done | ring1 | grind))

/-! ## 1. Words on the block -/

/-- `V³` on `W_n`, explicit. -/
def V3BX (q : R) : Fin 3 → Fin 3 → R := ![![q ^ 2 - 2 + 3 * ri q ^ 2 - ri q ^ 4, -q ^ 5 + 3 * q ^ 3 - 5 * q + 6 * ri q - 4 * ri q ^ 3 + ri q ^ 5, q ^ 4 - 3 * q ^ 2 + 4 - 3 * ri q ^ 2 + ri q ^ 4], ![q ^ 3 - 3 * q + 4 * ri q - 3 * ri q ^ 3 + ri q ^ 5, -q ^ 6 + 4 * q ^ 4 - 7 * q ^ 2 + 9 - 7 * ri q ^ 2 + 4 * ri q ^ 4 - ri q ^ 6, q ^ 5 - 4 * q ^ 3 + 6 * q - 5 * ri q + 3 * ri q ^ 3 - ri q ^ 5], ![-q ^ 2 + 2 - ri q ^ 2, q ^ 5 - 3 * q ^ 3 + 4 * q - 3 * ri q + ri q ^ 3, -q ^ 4 + 3 * q ^ 2 - 2 + ri q ^ 2]]

/-- `V³` on `W_p`, explicit. -/
def V3AX (q : R) : Fin 3 → Fin 3 → R := ![![-q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 2, q ^ 5 - 2 * q ^ 3 + q, -q ^ 2 + 2 - ri q ^ 2], ![-q + 2 * ri q - ri q ^ 3, 1, ri q - 2 * ri q ^ 3 + ri q ^ 5], ![q ^ 4 - 3 * q ^ 2 + 4 - 3 * ri q ^ 2 + ri q ^ 4, -q ^ 3 + 2 * q - ri q, 2 - 3 * ri q ^ 2 + 3 * ri q ^ 4 - ri q ^ 6]]

/-- `L = σ₃σ₂σ₁²σ₂σ₃`: the lepton strand loops once around the whole nucleon. -/
def Lp (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s2 q) * kop (s1 q) * kop (s1 q) * kop (s2 q) * kop (s3 q)

/-- Explicit form of `Lp`. -/
def LpX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 4 - 1 + ri q ^ 2, q ^ 3 - 2 * q + ri q, q ^ 4 - 2 * q ^ 2 + 1], ![q ^ 3 - 2 * q + ri q, 2 * q ^ 4 - 3 * q ^ 2 + 2, q ^ 5 - 2 * q ^ 3 + q], ![q ^ 4 - 2 * q ^ 2 + 1, q ^ 5 - 2 * q ^ 3 + q, q ^ 6 - q ^ 4 + 1]]
    ![![q ^ 2 - 1, q ^ 3 - q, 0], ![q ^ 3 - q, 0, q ^ 3 - q], ![0, q ^ 3 - q, q ^ 4 - q ^ 2]]
    ![![q ^ 2 - 1, q ^ 3 - q, 0], ![q ^ 3 - q, 0, q ^ 3 - q], ![0, q ^ 3 - q, q ^ 4 - q ^ 2]]
    ![![q ^ 2, 0, 0], ![0, q ^ 2, 0], ![0, 0, q ^ 2]])

def Lp_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, 0, 0], ![0, 0, q - ri q], ![0, q, q ^ 2 - 1]]
    ![![1, q - ri q, 0], ![0, 0, q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, 0, 0], ![0, 0, 1]]
    ![![0, q, 0], ![0, 0, 0], ![0, 0, 0]])

def Lp_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, q ^ 2 - 1, 0], ![0, 0, q ^ 2 - 1], ![q, q ^ 2 - 1, q ^ 3 - q]]
    ![![q, 0, q - ri q], ![0, q, q ^ 2 - 1], ![0, 0, 0]]
    ![![0, 0, 0], ![0, q, 0], ![0, 0, q]]
    ![![0, 0, q], ![0, 0, 0], ![0, 0, 0]])

def Lp_4 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, q ^ 3 - 2 * q + ri q, 0], ![0, 0, q ^ 3 - q], ![q ^ 2 - 1, q ^ 3 - q + ri q, q ^ 4 - q ^ 2]]
    ![![q ^ 2, q - ri q, q ^ 2 - 2 + ri q ^ 2], ![0, q ^ 2 - 1, q ^ 3 - q + ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, q ^ 2 - 1, 0], ![0, 0, q ^ 2]]
    ![![0, q, q ^ 2 - 1], ![0, 0, 0], ![0, 0, 0]])

def Lp_5 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 3 - q, 0, q ^ 3 - 2 * q + ri q], ![0, q ^ 3 - q, q ^ 4 - 2 * q ^ 2 + 1], ![q ^ 3 - q, q ^ 4 - q ^ 2, q ^ 5 - q ^ 3 + ri q]]
    ![![q - ri q, 2 * q ^ 2 - 2 + ri q ^ 2, q ^ 3 - 2 * q + ri q], ![q ^ 2 - 1, q ^ 3 - 2 * q + ri q, q ^ 4 - q ^ 2 + 1], ![0, 0, 0]]
    ![![0, 0, 0], ![q ^ 2, 0, q ^ 2 - 1], ![0, q ^ 2, q ^ 3 - q]]
    ![![q, q ^ 2 - 1, q ^ 3 - q], ![0, 0, 0], ![0, 0, 0]])

theorem Lp_2_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s2 q) = Lp_2 q := by
  blk6 [s3, s2, Lp_2]

theorem Lp_3_step (q : R) (hq : IsUnit q) : Lp_2 q * kop (s1 q) = Lp_3 q := by
  blk6 [Lp_2, s1, Lp_3]

theorem Lp_4_step (q : R) (hq : IsUnit q) : Lp_3 q * kop (s1 q) = Lp_4 q := by
  blk6 [Lp_3, s1, Lp_4]

theorem Lp_5_step (q : R) (hq : IsUnit q) : Lp_4 q * kop (s2 q) = Lp_5 q := by
  blk6 [Lp_4, s2, Lp_5]

theorem LpX_step (q : R) (hq : IsUnit q) : Lp_5 q * kop (s3 q) = LpX q := by
  blk6 [Lp_5, s3, LpX]

theorem Lp_eq (q : R) (hq : IsUnit q) : Lp q = LpX q := by
  rw [Lp, Lp_2_step q hq, Lp_3_step q hq, Lp_4_step q hq, Lp_5_step q hq, LpX_step q hq]

/-- `L⁻¹ = σ₃⁻¹σ₂⁻¹σ₁⁻²σ₂⁻¹σ₃⁻¹`. -/
def Lm (q : R) : Module.End R (Ix → R) := kop (s3Inv q) * kop (s2Inv q) * kop (s1Inv q) * kop (s1Inv q) * kop (s2Inv q) * kop (s3Inv q)

/-- Explicit form of `Lm`. -/
def LmX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![ri q ^ 2, 0, 0], ![0, ri q ^ 2, 0], ![0, 0, ri q ^ 2]]
    ![![-ri q ^ 2 + ri q ^ 4, -ri q + ri q ^ 3, 0], ![-ri q + ri q ^ 3, 0, -ri q + ri q ^ 3], ![0, -ri q + ri q ^ 3, -1 + ri q ^ 2]]
    ![![-ri q ^ 2 + ri q ^ 4, -ri q + ri q ^ 3, 0], ![-ri q + ri q ^ 3, 0, -ri q + ri q ^ 3], ![0, -ri q + ri q ^ 3, -1 + ri q ^ 2]]
    ![![1 - ri q ^ 4 + ri q ^ 6, ri q - 2 * ri q ^ 3 + ri q ^ 5, 1 - 2 * ri q ^ 2 + ri q ^ 4], ![ri q - 2 * ri q ^ 3 + ri q ^ 5, 2 - 3 * ri q ^ 2 + 2 * ri q ^ 4, q - 2 * ri q + ri q ^ 3], ![1 - 2 * ri q ^ 2 + ri q ^ 4, q - 2 * ri q + ri q ^ 3, q ^ 2 - 1 + ri q ^ 4]])

def Lm_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, 0, 0], ![0, 0, 0], ![0, ri q, 0]]
    ![![1, 0, 0], ![0, 0, ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![ri q, 0, 0], ![0, -q + ri q, 1]]
    ![![-1 + ri q ^ 2, ri q, 0], ![-q + ri q, 0, 0], ![0, 0, -1 + ri q ^ 2]])

def Lm_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, 0, 0], ![0, 0, 0], ![ri q, 0, 0]]
    ![![ri q, 0, 0], ![0, ri q, 0], ![0, 0, 0]]
    ![![0, 0, 0], ![-1 + ri q ^ 2, ri q, 0], ![-q + ri q, 0, ri q]]
    ![![-ri q + ri q ^ 3, -1 + ri q ^ 2, ri q], ![-1 + ri q ^ 2, 0, 0], ![0, -1 + ri q ^ 2, 0]])

def Lm_4 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, 0, 0], ![0, 0, 0], ![-1 + ri q ^ 2, ri q, 0]]
    ![![ri q ^ 2, 0, 0], ![0, -1 + ri q ^ 2, ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![q - ri q + ri q ^ 3, -1 + ri q ^ 2, 0], ![q ^ 2 - 2 + ri q ^ 2, -q + ri q, ri q ^ 2]]
    ![![-ri q ^ 2 + ri q ^ 4, q - ri q + ri q ^ 3, -1 + ri q ^ 2], ![-ri q + ri q ^ 3, 0, 0], ![0, q - 2 * ri q + ri q ^ 3, -1 + ri q ^ 2]])

def Lm_5 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, 0, 0], ![0, 0, 0], ![-ri q + ri q ^ 3, -1 + ri q ^ 2, ri q]]
    ![![-ri q + ri q ^ 3, ri q ^ 2, 0], ![-1 + ri q ^ 2, 0, ri q ^ 2], ![0, 0, 0]]
    ![![0, 0, 0], ![1 - ri q ^ 2 + ri q ^ 4, q - 2 * ri q + ri q ^ 3, -1 + ri q ^ 2], ![q - 2 * ri q + ri q ^ 3, q ^ 2 - 2 + 2 * ri q ^ 2, -q + ri q]]
    ![![q - ri q ^ 3 + ri q ^ 5, -ri q ^ 2 + ri q ^ 4, -ri q + ri q ^ 3], ![1 - 2 * ri q ^ 2 + ri q ^ 4, -ri q + ri q ^ 3, 0], ![q - 2 * ri q + ri q ^ 3, 0, -ri q + ri q ^ 3]])

theorem Lm_2_step (q : R) (hq : IsUnit q) : kop (s3Inv q) * kop (s2Inv q) = Lm_2 q := by
  blk6 [s3Inv, s2Inv, Lm_2]

theorem Lm_3_step (q : R) (hq : IsUnit q) : Lm_2 q * kop (s1Inv q) = Lm_3 q := by
  blk6 [Lm_2, s1Inv, Lm_3]

theorem Lm_4_step (q : R) (hq : IsUnit q) : Lm_3 q * kop (s1Inv q) = Lm_4 q := by
  blk6 [Lm_3, s1Inv, Lm_4]

theorem Lm_5_step (q : R) (hq : IsUnit q) : Lm_4 q * kop (s2Inv q) = Lm_5 q := by
  blk6 [Lm_4, s2Inv, Lm_5]

theorem LmX_step (q : R) (hq : IsUnit q) : Lm_5 q * kop (s3Inv q) = LmX q := by
  blk6 [Lm_5, s3Inv, LmX]

theorem Lm_eq (q : R) (hq : IsUnit q) : Lm q = LmX q := by
  rw [Lm, Lm_2_step q hq, Lm_3_step q hq, Lm_4_step q hq, Lm_5_step q hq, LmX_step q hq]

/-- `A₃₄ = σ₃²`: the lepton loops around quark strand 3. -/
def A34p (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s3 q)

/-- Explicit form of `A34p`. -/
def A34pX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1 + ri q ^ 2, 0, 0], ![0, q ^ 2 - 1 + ri q ^ 2, 0], ![0, 0, q ^ 2]]
    ![![0, q - ri q, 0], ![0, 0, q - ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![q - ri q, 0, 0], ![0, q - ri q, 0]]
    ![![q ^ 2, 0, 0], ![0, 1, 0], ![0, 0, 1]])

theorem A34pX_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s3 q) = A34pX q := by
  blk6 [s3, s3, A34pX]

theorem A34p_eq (q : R) (hq : IsUnit q) : A34p q = A34pX q := by
  rw [A34p, A34pX_step q hq]

/-- `A₃₄⁻¹`. -/
def A34m (q : R) : Module.End R (Ix → R) := kop (s3Inv q) * kop (s3Inv q)

/-- Explicit form of `A34m`. -/
def A34mX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![1, 0, 0], ![0, 1, 0], ![0, 0, ri q ^ 2]]
    ![![0, -q + ri q, 0], ![0, 0, -q + ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![-q + ri q, 0, 0], ![0, -q + ri q, 0]]
    ![![ri q ^ 2, 0, 0], ![0, q ^ 2 - 1 + ri q ^ 2, 0], ![0, 0, q ^ 2 - 1 + ri q ^ 2]])

theorem A34mX_step (q : R) (hq : IsUnit q) : kop (s3Inv q) * kop (s3Inv q) = A34mX q := by
  blk6 [s3Inv, s3Inv, A34mX]

theorem A34m_eq (q : R) (hq : IsUnit q) : A34m q = A34mX q := by
  rw [A34m, A34mX_step q hq]

/-- `A₂₄ = σ₃σ₂²σ₃⁻¹`: the lepton loops around quark strand 2. -/
def A24p (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s2 q) * kop (s2 q) * kop (s3Inv q)

/-- Explicit form of `A24p`. -/
def A24pX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1 + ri q ^ 2, 0, 0], ![0, q ^ 2, q - 2 * ri q + ri q ^ 3], ![0, 0, q ^ 2 - 1 + ri q ^ 2]]
    ![![1 - ri q ^ 2, q - 2 * ri q + ri q ^ 3, 0], ![0, 0, -q ^ 3 + 2 * q - ri q], ![0, 0, q ^ 2 - 1]]
    ![![q ^ 2 - 1, 0, 0], ![0, 0, 0], ![0, 0, 1 - ri q ^ 2]]
    ![![1, -q ^ 3 + 2 * q - ri q, 0], ![0, q ^ 2, 0], ![0, 0, 1]])

def A24p_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, 0, 0], ![0, 0, q - ri q], ![0, q, q ^ 2 - 1]]
    ![![1, q - ri q, 0], ![0, 0, q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, 0, 0], ![0, 0, 1]]
    ![![0, q, 0], ![0, 0, 0], ![0, 0, 0]])

def A24p_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 3 - q, 0, 0], ![0, q - ri q, q ^ 2 - 2 + ri q ^ 2], ![0, q ^ 2 - 1, q ^ 3 - q + ri q]]
    ![![q - ri q, q ^ 2 - 1 + ri q ^ 2, 0], ![0, 0, q ^ 2], ![0, 0, 0]]
    ![![0, 0, 0], ![q ^ 2, 0, 0], ![0, 1, q - ri q]]
    ![![q, q ^ 2 - 1, 0], ![0, 0, 0], ![0, 0, 0]])

theorem A24p_2_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s2 q) = A24p_2 q := by
  blk6 [s3, s2, A24p_2]

theorem A24p_3_step (q : R) (hq : IsUnit q) : A24p_2 q * kop (s2 q) = A24p_3 q := by
  blk6 [A24p_2, s2, A24p_3]

theorem A24pX_step (q : R) (hq : IsUnit q) : A24p_3 q * kop (s3Inv q) = A24pX q := by
  blk6 [A24p_3, s3Inv, A24pX]

theorem A24p_eq (q : R) (hq : IsUnit q) : A24p q = A24pX q := by
  rw [A24p, A24p_2_step q hq, A24p_3_step q hq, A24pX_step q hq]

/-- `A₂₄⁻¹`. -/
def A24m (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s2Inv q) * kop (s2Inv q) * kop (s3Inv q)

/-- Explicit form of `A24m`. -/
def A24mX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![1, 0, 0], ![0, ri q ^ 2, -q + 2 * ri q - ri q ^ 3], ![0, 0, 1]]
    ![![-1 + ri q ^ 2, -q + 2 * ri q - ri q ^ 3, 0], ![0, 0, q ^ 3 - 2 * q + ri q], ![0, 0, -q ^ 2 + 1]]
    ![![-q ^ 2 + 1, 0, 0], ![0, 0, 0], ![0, 0, -1 + ri q ^ 2]]
    ![![q ^ 2 - 1 + ri q ^ 2, q ^ 3 - 2 * q + ri q, 0], ![0, ri q ^ 2, 0], ![0, 0, q ^ 2 - 1 + ri q ^ 2]])

def A24m_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![1 - ri q ^ 2, 0, 0], ![0, -q ^ 2 + 2 - ri q ^ 2, q - ri q], ![0, q, 0]]
    ![![1, 0, 0], ![0, 0, ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![ri q, 0, 0], ![0, -q + ri q, 1]]
    ![![-q ^ 2 + 1, q, 0], ![0, 0, 0], ![0, 0, 0]])

def A24m_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![ri q - ri q ^ 3, 0, 0], ![0, q ^ 3 - 2 * q + 2 * ri q - ri q ^ 3, -q ^ 2 + 2 - ri q ^ 2], ![0, -q ^ 2 + 1, q]]
    ![![-q + ri q, 1, 0], ![0, 0, ri q ^ 2], ![0, 0, 0]]
    ![![0, 0, 0], ![ri q ^ 2, 0, 0], ![0, q ^ 2 - 1 + ri q ^ 2, -q + ri q]]
    ![![q ^ 3 - q + ri q, -q ^ 2 + 1, 0], ![0, 0, 0], ![0, 0, 0]])

theorem A24m_2_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s2Inv q) = A24m_2 q := by
  blk6 [s3, s2Inv, A24m_2]

theorem A24m_3_step (q : R) (hq : IsUnit q) : A24m_2 q * kop (s2Inv q) = A24m_3 q := by
  blk6 [A24m_2, s2Inv, A24m_3]

theorem A24mX_step (q : R) (hq : IsUnit q) : A24m_3 q * kop (s3Inv q) = A24mX q := by
  blk6 [A24m_3, s3Inv, A24mX]

theorem A24m_eq (q : R) (hq : IsUnit q) : A24m q = A24mX q := by
  rw [A24m, A24m_2_step q hq, A24m_3_step q hq, A24mX_step q hq]

/-- `A₁₄ = σ₃σ₂σ₁²σ₂⁻¹σ₃⁻¹`: the lepton loops around quark strand 1. -/
def A14p (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s2 q) * kop (s1 q) * kop (s1 q) * kop (s2Inv q) * kop (s3Inv q)

/-- Explicit form of `A14p`. -/
def A14pX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2, q - 2 * ri q + ri q ^ 3, q ^ 2 - 2 + ri q ^ 2], ![0, q ^ 2 - 1 + ri q ^ 2, 0], ![0, 0, q ^ 2 - 1 + ri q ^ 2]]
    ![![-q ^ 2 + 2 - ri q ^ 2, -q ^ 3 + 2 * q - ri q, -q ^ 4 + 2 * q ^ 2 - 2 * ri q ^ 2 + ri q ^ 4], ![q - ri q, 0, q - 2 * ri q + ri q ^ 3], ![0, q - ri q, q ^ 2 - 2 + ri q ^ 2]]
    ![![0, q - ri q, 0], ![0, 0, q - ri q], ![0, 0, 0]]
    ![![1, 0, -q ^ 2 + 2 - ri q ^ 2], ![0, 1, -q ^ 3 + 2 * q - ri q], ![0, 0, q ^ 2]])

def A14p_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, 0, 0], ![0, 0, q - ri q], ![0, q, q ^ 2 - 1]]
    ![![1, q - ri q, 0], ![0, 0, q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, 0, 0], ![0, 0, 1]]
    ![![0, q, 0], ![0, 0, 0], ![0, 0, 0]])

def A14p_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![0, q ^ 2 - 1, 0], ![0, 0, q ^ 2 - 1], ![q, q ^ 2 - 1, q ^ 3 - q]]
    ![![q, 0, q - ri q], ![0, q, q ^ 2 - 1], ![0, 0, 0]]
    ![![0, 0, 0], ![0, q, 0], ![0, 0, q]]
    ![![0, 0, q], ![0, 0, 0], ![0, 0, 0]])

def A14p_4 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, q ^ 3 - 2 * q + ri q, 0], ![0, 0, q ^ 3 - q], ![q ^ 2 - 1, q ^ 3 - q + ri q, q ^ 4 - q ^ 2]]
    ![![q ^ 2, q - ri q, q ^ 2 - 2 + ri q ^ 2], ![0, q ^ 2 - 1, q ^ 3 - q + ri q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, q ^ 2 - 1, 0], ![0, 0, q ^ 2]]
    ![![0, q, q ^ 2 - 1], ![0, 0, 0], ![0, 0, 0]])

def A14p_5 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q - ri q, -q ^ 4 + 3 * q ^ 2 - 3 + ri q ^ 2, q ^ 3 - 2 * q + ri q], ![0, q ^ 3 - q, 0], ![q - ri q, q ^ 2 - 2 + ri q ^ 2, q ^ 3 - q + ri q]]
    ![![-q ^ 3 + 2 * q - ri q, q ^ 2, q - 2 * ri q + ri q ^ 3], ![q ^ 2 - 1, 0, q ^ 2 - 1 + ri q ^ 2], ![0, 0, 0]]
    ![![0, 0, 0], ![1, -q ^ 3 + 2 * q - ri q, q ^ 2 - 1], ![0, q ^ 2, 0]]
    ![![q, 0, q - ri q], ![0, 0, 0], ![0, 0, 0]])

theorem A14p_2_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s2 q) = A14p_2 q := by
  blk6 [s3, s2, A14p_2]

theorem A14p_3_step (q : R) (hq : IsUnit q) : A14p_2 q * kop (s1 q) = A14p_3 q := by
  blk6 [A14p_2, s1, A14p_3]

theorem A14p_4_step (q : R) (hq : IsUnit q) : A14p_3 q * kop (s1 q) = A14p_4 q := by
  blk6 [A14p_3, s1, A14p_4]

theorem A14p_5_step (q : R) (hq : IsUnit q) : A14p_4 q * kop (s2Inv q) = A14p_5 q := by
  blk6 [A14p_4, s2Inv, A14p_5]

theorem A14pX_step (q : R) (hq : IsUnit q) : A14p_5 q * kop (s3Inv q) = A14pX q := by
  blk6 [A14p_5, s3Inv, A14pX]

theorem A14p_eq (q : R) (hq : IsUnit q) : A14p q = A14pX q := by
  rw [A14p, A14p_2_step q hq, A14p_3_step q hq, A14p_4_step q hq, A14p_5_step q hq, A14pX_step q hq]

/-- `A₁₄⁻¹`. -/
def A14m (q : R) : Module.End R (Ix → R) := kop (s3 q) * kop (s2 q) * kop (s1Inv q) * kop (s1Inv q) * kop (s2Inv q) * kop (s3Inv q)

/-- Explicit form of `A14m`. -/
def A14mX (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![ri q ^ 2, -q + 2 * ri q - ri q ^ 3, -q ^ 2 + 2 - ri q ^ 2], ![0, 1, 0], ![0, 0, 1]]
    ![![q ^ 2 - 2 + ri q ^ 2, q ^ 3 - 2 * q + ri q, q ^ 4 - 2 * q ^ 2 + 2 * ri q ^ 2 - ri q ^ 4], ![-q + ri q, 0, -q + 2 * ri q - ri q ^ 3], ![0, -q + ri q, -q ^ 2 + 2 - ri q ^ 2]]
    ![![0, -q + ri q, 0], ![0, 0, -q + ri q], ![0, 0, 0]]
    ![![q ^ 2 - 1 + ri q ^ 2, 0, q ^ 2 - 2 + ri q ^ 2], ![0, q ^ 2 - 1 + ri q ^ 2, q ^ 3 - 2 * q + ri q], ![0, 0, ri q ^ 2]])

def A14m_2 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 2 - 1, 0, 0], ![0, 0, q - ri q], ![0, q, q ^ 2 - 1]]
    ![![1, q - ri q, 0], ![0, 0, q], ![0, 0, 0]]
    ![![0, 0, 0], ![q, 0, 0], ![0, 0, 1]]
    ![![0, q, 0], ![0, 0, 0], ![0, 0, 0]])

def A14m_3 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![-q ^ 3 + 2 * q - ri q, q ^ 2 - 1, 0], ![0, 0, 1 - ri q ^ 2], ![q, 0, q - ri q]]
    ![![ri q, -q ^ 2 + 2 - ri q ^ 2, q - ri q], ![0, q, 0], ![0, 0, 0]]
    ![![0, 0, 0], ![-q ^ 2 + 1, q, 0], ![0, 0, ri q]]
    ![![0, -q ^ 2 + 1, q], ![0, 0, 0], ![0, 0, 0]])

def A14m_4 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 4 - 2 * q ^ 2 + 2 - ri q ^ 2, -q ^ 3 + 2 * q - ri q, 0], ![0, 0, ri q - ri q ^ 3], ![-q ^ 2 + 1, q, 1 - ri q ^ 2]]
    ![![ri q ^ 2, q ^ 3 - 2 * q + 2 * ri q - ri q ^ 3, -q ^ 2 + 2 - ri q ^ 2], ![0, -q ^ 2 + 1, q], ![0, 0, 0]]
    ![![0, 0, 0], ![q ^ 3 - q + ri q, -q ^ 2 + 1, 0], ![0, 0, ri q ^ 2]]
    ![![0, q ^ 3 - q + ri q, -q ^ 2 + 1], ![0, 0, 0], ![0, 0, 0]])

def A14m_5 (q : R) : Module.End R (Ix → R) :=
  kop (blk4
    ![![q ^ 3 - 2 * q + 2 * ri q - ri q ^ 3, q ^ 4 - 3 * q ^ 2 + 3 - ri q ^ 2, -q ^ 3 + 2 * q - ri q], ![0, ri q - ri q ^ 3, 0], ![-q + ri q, -q ^ 2 + 2 - ri q ^ 2, q]]
    ![![q ^ 3 - 2 * q + ri q, ri q ^ 2, -q + 2 * ri q - ri q ^ 3], ![-q ^ 2 + 1, 0, 1], ![0, 0, 0]]
    ![![0, 0, 0], ![q ^ 2 - 1 + ri q ^ 2, q ^ 3 - 2 * q + ri q, -q ^ 2 + 1], ![0, ri q ^ 2, 0]]
    ![![q ^ 3 - q + ri q, 0, -q + ri q], ![0, 0, 0], ![0, 0, 0]])

theorem A14m_2_step (q : R) (hq : IsUnit q) : kop (s3 q) * kop (s2 q) = A14m_2 q := by
  blk6 [s3, s2, A14m_2]

theorem A14m_3_step (q : R) (hq : IsUnit q) : A14m_2 q * kop (s1Inv q) = A14m_3 q := by
  blk6 [A14m_2, s1Inv, A14m_3]

theorem A14m_4_step (q : R) (hq : IsUnit q) : A14m_3 q * kop (s1Inv q) = A14m_4 q := by
  blk6 [A14m_3, s1Inv, A14m_4]

theorem A14m_5_step (q : R) (hq : IsUnit q) : A14m_4 q * kop (s2Inv q) = A14m_5 q := by
  blk6 [A14m_4, s2Inv, A14m_5]

theorem A14mX_step (q : R) (hq : IsUnit q) : A14m_5 q * kop (s3Inv q) = A14mX q := by
  blk6 [A14m_5, s3Inv, A14mX]

theorem A14m_eq (q : R) (hq : IsUnit q) : A14m q = A14mX q := by
  rw [A14m, A14m_2_step q hq, A14m_3_step q hq, A14m_4_step q hq, A14m_5_step q hq, A14mX_step q hq]
/-- `V³` on the `N` sector as a product of operators. -/
theorem kop_V3B (q : R) : kop (borromeanV3B q) =
    kop (B₁ q) * kop (B₂Inv q) * kop (B₁ q) * kop (B₂Inv q) * kop (B₁ q) * kop (B₂Inv q) := by
  simp only [kop_eq_symm, borromeanV3B, borromeanVB, _root_.map_mul, mul_assoc]

set_option maxHeartbeats 4000000 in
theorem V3B_ent (q : R) (hq : IsUnit q) (i j : Fin 3) : borromeanV3B q i j = V3BX q i j := by
  have h := ent_kop (borromeanV3B q) i j
  rw [kop_V3B] at h
  rw [← h]
  fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, B₁, B₂Inv, V3BX, Fin.sum_univ_three] <;>
    (try simp only [← inv_pow]) <;>
    first
      | done
      | ring1
      | linear_combination (3*ri q^2 - 3*ri q*q + q^2 - 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (-5*ri q^3 + 10*ri q^2*q - 10*ri q*q^2 + 6*ri q + 5*q^3 - 5*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (-2*(2*ri q^2 - 3*ri q*q + 2*q^2 - 2)) * Ring.mul_inverse_cancel q hq
      | linear_combination (-4*ri q^3 + 6*ri q^2*q - 4*ri q*q^2 + 4*ri q + q^3 - 3*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (6*ri q^4 - 15*ri q^3*q + 20*ri q^2*q^2 - 7*ri q^2 - 15*ri q*q^3 + 8*ri q*q + 6*q^4 - 7*q^2 + 9) * Ring.mul_inverse_cancel q hq
      | linear_combination (5*ri q^3 - 10*ri q^2*q + 10*ri q*q^2 - 5*ri q - 5*q^3 + 6*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (-ri q^2 + 2*ri q*q - q^2 + 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^3 - 4*ri q^2*q + 6*ri q*q^2 - 3*ri q - 4*q^3 + 4*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^2 - 3*ri q*q + 3*q^2 - 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^2*q^2 - 3*ri q*q^3 + ri q*q + 3*q^4 - 3*q^2 + 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (-q*(-ri q*q + 2*q^2 - 1)) * Ring.mul_inverse_cancel q hq
      | linear_combination (2*ri q - q) * Ring.mul_inverse_cancel q hq
      | linear_combination (1) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q*(-2*ri q^2 + ri q*q + 1)) * Ring.mul_inverse_cancel q hq
      | linear_combination (-3*ri q^2 + 4*ri q*q - 3*q^2 + 4) * Ring.mul_inverse_cancel q hq
      | linear_combination (-ri q + 2*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (3*ri q^4 - 3*ri q^3*q + ri q^2*q^2 - 3*ri q^2 + ri q*q + 2) * Ring.mul_inverse_cancel q hq

/-- `V³` on the `P` sector as a product of operators. -/
theorem kop_V3A (q : R) : kop (borromeanV3A q) =
    kop (A₁ q) * kop (A₂Inv q) * kop (A₁ q) * kop (A₂Inv q) * kop (A₁ q) * kop (A₂Inv q) := by
  simp only [kop_eq_symm, borromeanV3A, borromeanVA, _root_.map_mul, mul_assoc]

set_option maxHeartbeats 4000000 in
theorem V3A_ent (q : R) (hq : IsUnit q) (i j : Fin 3) : borromeanV3A q i j = V3AX q i j := by
  have h := ent_kop (borromeanV3A q) i j
  rw [kop_V3A] at h
  rw [← h]
  fin_cases i <;> fin_cases j <;>
    simp [ent_mul, ent_kop, A₁, A₂Inv, V3AX, Fin.sum_univ_three] <;>
    (try simp only [← inv_pow]) <;>
    first
      | done
      | ring1
      | linear_combination (3*ri q^2 - 3*ri q*q + q^2 - 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (-5*ri q^3 + 10*ri q^2*q - 10*ri q*q^2 + 6*ri q + 5*q^3 - 5*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (-2*(2*ri q^2 - 3*ri q*q + 2*q^2 - 2)) * Ring.mul_inverse_cancel q hq
      | linear_combination (-4*ri q^3 + 6*ri q^2*q - 4*ri q*q^2 + 4*ri q + q^3 - 3*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (6*ri q^4 - 15*ri q^3*q + 20*ri q^2*q^2 - 7*ri q^2 - 15*ri q*q^3 + 8*ri q*q + 6*q^4 - 7*q^2 + 9) * Ring.mul_inverse_cancel q hq
      | linear_combination (5*ri q^3 - 10*ri q^2*q + 10*ri q*q^2 - 5*ri q - 5*q^3 + 6*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (-ri q^2 + 2*ri q*q - q^2 + 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^3 - 4*ri q^2*q + 6*ri q*q^2 - 3*ri q - 4*q^3 + 4*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^2 - 3*ri q*q + 3*q^2 - 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q^2*q^2 - 3*ri q*q^3 + ri q*q + 3*q^4 - 3*q^2 + 2) * Ring.mul_inverse_cancel q hq
      | linear_combination (-q*(-ri q*q + 2*q^2 - 1)) * Ring.mul_inverse_cancel q hq
      | linear_combination (2*ri q - q) * Ring.mul_inverse_cancel q hq
      | linear_combination (1) * Ring.mul_inverse_cancel q hq
      | linear_combination (ri q*(-2*ri q^2 + ri q*q + 1)) * Ring.mul_inverse_cancel q hq
      | linear_combination (-3*ri q^2 + 4*ri q*q - 3*q^2 + 4) * Ring.mul_inverse_cancel q hq
      | linear_combination (-ri q + 2*q) * Ring.mul_inverse_cancel q hq
      | linear_combination (3*ri q^4 - 3*ri q^3*q + ri q^2*q^2 - 3*ri q^2 + ri q*q + 2) * Ring.mul_inverse_cancel q hq

/-- `V³` on the two sectors, as operators. -/
theorem V3B_eq (q : R) (hq : IsUnit q) : kop (borromeanV3B q) = kop (V3BX q) :=
  ext_ent fun i j => by rw [ent_kop, ent_kop]; exact V3B_ent q hq i j

theorem V3A_eq (q : R) (hq : IsUnit q) : kop (borromeanV3A q) = kop (V3AX q) :=
  ext_ent fun i j => by rw [ent_kop, ent_kop]; exact V3A_ent q hq i j

/-! ## 2. `L` commutes with the nucleon braid group -/

theorem Lp_comm_s1 (q : R) (hq : IsUnit q) : kop (s1 q) * Lp q = Lp q * kop (s1 q) := by
  rw [Lp_eq q hq]; blk6 [LpX]

theorem Lp_comm_s2 (q : R) (hq : IsUnit q) : kop (s2 q) * Lp q = Lp q * kop (s2 q) := by
  rw [Lp_eq q hq]; blk6 [LpX]

/-- Sector traces are invariant under block-diagonal conjugation. -/
theorem trN_conj (g g' gi gi' : Module.End R (Fin 3 → R)) (hg : gi * g = 1)
    (M : Module.End R (Ix → R)) :
    trNE (blk g g' * M * blk gi gi') = trNE M := by
  rw [trNE, blkN_mul_blk, blkN_blk_mul, LinearMap.trace_mul_cycle, hg, one_mul, trNE]

theorem trP_conj (g g' gi gi' : Module.End R (Fin 3 → R)) (hg : gi' * g' = 1)
    (M : Module.End R (Ix → R)) :
    trPE (blk g g' * M * blk gi gi') = trPE M := by
  rw [trPE, blkP_mul_blk, blkP_blk_mul, LinearMap.trace_mul_cycle, hg, one_mul, trPE]

/-- If `G` commutes with `X`, so does a two-sided inverse of `G`. -/
theorem inv_comm {G Gi X : Module.End R (Ix → R)} (h1 : G * Gi = 1) (h2 : Gi * G = 1)
    (hc : G * X = X * G) : Gi * X = X * Gi := by
  calc Gi * X = Gi * X * (G * Gi) := by rw [h1, mul_one]
    _ = Gi * (G * X) * Gi := by simp only [mul_assoc, hc]
    _ = X * Gi := by rw [← mul_assoc, h2, one_mul]

/-- **Conjugation invariance of the headline, `N` sector.** For block-diagonal `G` with
inverse `Gi` and `G·X = X·G` (e.g. `X = L` and `G` any word in `σ₁^{±1}, σ₂^{±1}`),
`trN(G M Gi · X) = trN(M · X)`. -/
theorem trN_conj_mul (g g' gi gi' : Module.End R (Fin 3 → R)) (h1 : g * gi = 1)
    (h1' : g' * gi' = 1) (h2 : gi * g = 1) (h2' : gi' * g' = 1) (M X : Module.End R (Ix → R))
    (hc : blk g g' * X = X * blk g g') :
    trNE (blk g g' * M * blk gi gi' * X) = trNE (M * X) := by
  have hGi : blk g g' * blk gi gi' = 1 := by rw [blk_mul_blk, h1, h1', blk_one]
  have hiG : blk gi gi' * blk g g' = 1 := by rw [blk_mul_blk, h2, h2', blk_one]
  have hc' := inv_comm hGi hiG hc
  rw [mul_assoc _ (blk gi gi') X, hc', ← mul_assoc, mul_assoc _ M X, trN_conj g g' gi gi' h2]

theorem trP_conj_mul (g g' gi gi' : Module.End R (Fin 3 → R)) (h1 : g * gi = 1)
    (h1' : g' * gi' = 1) (h2 : gi * g = 1) (h2' : gi' * g' = 1) (M X : Module.End R (Ix → R))
    (hc : blk g g' * X = X * blk g g') :
    trPE (blk g g' * M * blk gi gi' * X) = trPE (M * X) := by
  have hGi : blk g g' * blk gi gi' = 1 := by rw [blk_mul_blk, h1, h1', blk_one]
  have hiG : blk gi gi' * blk g g' = 1 := by rw [blk_mul_blk, h2, h2', blk_one]
  have hc' := inv_comm hGi hiG hc
  rw [mul_assoc _ (blk gi gi') X, hc', ← mul_assoc, mul_assoc _ M X, trP_conj g g' gi gi' h2']

/-! ## 3. `L` on the proton sector -/

theorem Lp_blockP (q : R) (hq : IsUnit q) : blkP (Lp q) = q ^ 2 • (1 : Module.End R (Fin 3 → R)) := by
  rw [Lp_eq q hq]
  refine ext_ent fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [ent_blkP, ent_smul, ent_one, ent_kop, LpX, blk4]

/-- `V³ ⊗ 1` is block-diagonal. -/
theorem kop_V3_4 (q : R) : kop (V3_4 q) = blk (kop (borromeanV3B q)) (kop (borromeanV3A q)) := by
  rw [V3_4_eq]
  refine ext_ent fun i j => ?_
  rcases i with i | i <;> rcases j with j | j <;>
    simp [ent, blk, kop_apply, Pi.single_apply]

theorem trP_V3_Lp_eq (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * Lp q) = q ^ 2 * trPE (kop (V3_4 q)) := by
  rw [trPE, trPE, kop_V3_4, blkP_blk_mul, Lp_blockP q hq, mul_smul_comm, mul_one,
    LinearMap.map_smul, smul_eq_mul, ← mul_one (blk _ _), blkP_blk_mul, blkP_one, mul_one]

/-! ## 4. Closed forms -/

theorem trN_V3_Lp (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * Lp q) = -((q ^ 16 - 4 * q ^ 14 + 6 * q ^ 12 - 10 * q ^ 10 + 11 * q ^ 8 - 10 * q ^ 6 + 6 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 6) := by
  rw [Lp_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, LpX, V3BX]
  linear_combination (q^15*ri q^5 + q^14*ri q^4 - 4*q^13*ri q^5 + q^13*ri q^3 - 4*q^12*ri q^4
      + q^12*ri q^2 + 6*q^11*ri q^5 - 4*q^11*ri q^3 + q^11*ri q + 6*q^10*ri q^4 - 4*q^10*ri q^2
      + q^10 - 10*q^9*ri q^5 + 6*q^9*ri q^3 - 4*q^9*ri q - 10*q^8*ri q^4 + 6*q^8*ri q^2 - 4*q^8
      + 11*q^7*ri q^5 - 10*q^7*ri q^3 + 6*q^7*ri q + 11*q^6*ri q^4 - 10*q^6*ri q^2
      + 6*q^6 - 10*q^5*ri q^5 + 11*q^5*ri q^3 - 9*q^5*ri q - 11*q^4*ri q^4 + 15*q^4*ri q^2 - 18*q^4
      + 4*q^3*ri q^5 - 3*q^3*ri q^3 - q^3*ri q + 8*q^2*ri q^4 - 18*q^2*ri q^2
      + 29*q^2 - q*ri q^5 - 6*q*ri q^3 + 12*q*ri q - 6*ri q^4 + 12*ri q^2 - 24) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_Lp (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * Lp q) = -((q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 4) := by
  rw [Lp_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, LpX, V3AX]
  linear_combination ((q*ri q + 1)*(q^10*ri q^2 - 3*q^8*ri q^2 + q^8
      + 3*q^6*ri q^2 - 3*q^6 - 5*q^4*ri q^2 + 3*q^4
      + 3*q^2*ri q^2 - 5*q^2 - ri q^4)) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_Lm (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * Lm q) = -((q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [Lm_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, LmX, V3BX]
  linear_combination (ri q^2*(q*ri q + 1)*(q^10*ri q^4 - 3*q^8*ri q^4 + q^8*ri q^2
      + 3*q^6*ri q^4 - 3*q^6*ri q^2 + q^6 - 5*q^4*ri q^4 + 3*q^4*ri q^2 - 3*q^4
      + 3*q^2*ri q^4 - 5*q^2*ri q^2 + 3*q^2 - 3*ri q^4 + 3*ri q^2 - 5)) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_Lm (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * Lm q) = -((q ^ 16 - 4 * q ^ 14 + 6 * q ^ 12 - 10 * q ^ 10 + 11 * q ^ 8 - 10 * q ^ 6 + 6 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 10) := by
  rw [Lm_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, LmX, V3AX]
  linear_combination (q^15*ri q^9 + q^14*ri q^8 - 4*q^13*ri q^9 + q^13*ri q^7 - 4*q^12*ri q^8
      + q^12*ri q^6 + 6*q^11*ri q^9 - 4*q^11*ri q^7 + q^11*ri q^5 + 6*q^10*ri q^8 - 4*q^10*ri q^6
      + q^10*ri q^4 - 10*q^9*ri q^9 + 6*q^9*ri q^7 - 4*q^9*ri q^5 + q^9*ri q^3 - 10*q^8*ri q^8
      + 6*q^8*ri q^6 - 4*q^8*ri q^4 + q^8*ri q^2 + 11*q^7*ri q^9 - 10*q^7*ri q^7
      + 6*q^7*ri q^5 - 4*q^7*ri q^3 + q^7*ri q + 11*q^6*ri q^8 - 10*q^6*ri q^6
      + 6*q^6*ri q^4 - 4*q^6*ri q^2 + q^6 - 10*q^5*ri q^9 + 11*q^5*ri q^7 - 11*q^5*ri q^5
      + 7*q^5*ri q^3 - 4*q^5*ri q - 10*q^4*ri q^8 + 11*q^4*ri q^6 - 10*q^4*ri q^4
      + 5*q^4*ri q^2 - 3*q^4 + 6*q^3*ri q^9 - 10*q^3*ri q^7 + 14*q^3*ri q^5 - 12*q^3*ri q^3
      + 3*q^3*ri q + 6*q^2*ri q^8 - 10*q^2*ri q^6 + 12*q^2*ri q^4 - 9*q^2*ri q^2 + 3*q^2 - 4*q*ri q^9
      + 6*q*ri q^7 - 14*q*ri q^5 + 14*q*ri q^3 - 4*q*ri q - 4*ri q^8 + 6*ri q^6 - 13*ri q^4
      + 14*ri q^2 - 8) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A34p (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A34p q) = -((q ^ 16 - 4 * q ^ 14 + 8 * q ^ 12 - 15 * q ^ 10 + 16 * q ^ 8 - 14 * q ^ 6 + 8 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A34p_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A34pX, V3BX]
  linear_combination ((q*ri q + 1)*(q^14*ri q^6 - 4*q^12*ri q^6 + q^12*ri q^4
      + 8*q^10*ri q^6 - 4*q^10*ri q^4 + q^10*ri q^2 - 15*q^8*ri q^6 + 8*q^8*ri q^4 - 4*q^8*ri q^2 + q^8
      + 16*q^6*ri q^6 - 15*q^6*ri q^4 + 8*q^6*ri q^2 - 4*q^6 - 14*q^4*ri q^6
      + 16*q^4*ri q^4 - 15*q^4*ri q^2 + 7*q^4 + 8*q^2*ri q^6 - 14*q^2*ri q^4
      + 16*q^2*ri q^2 - 11*q^2 - 4*ri q^6 + 7*ri q^4 - 11*ri q^2 + 7)) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A34p (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A34p q) = -((q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - 2 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 6) := by
  rw [A34p_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A34pX, V3AX]
  linear_combination ((q*ri q + 1)*(q^12*ri q^4 - 3*q^10*ri q^4 + q^10*ri q^2
      + 3*q^8*ri q^4 - 3*q^8*ri q^2 + q^8 - 2*q^6*ri q^4
      + 3*q^6*ri q^2 - 3*q^6 - 3*q^4*ri q^4 - 2*q^4*ri q^2 + 3*q^4
      + 3*q^2*ri q^4 - 3*q^2*ri q^2 - 2*q^2 - 3*ri q^4 + 3*ri q^2 - 3)) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A34m (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A34m q) = -((q ^ 12 - 4 * q ^ 10 + 7 * q ^ 8 - 10 * q ^ 6 + 6 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 6) := by
  rw [A34m_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A34mX, V3BX]
  linear_combination ((q*ri q + 1)*(q^10*ri q^4 - 4*q^8*ri q^4 + q^8*ri q^2
      + 7*q^6*ri q^4 - 4*q^6*ri q^2 + q^6 - 10*q^4*ri q^4 + 7*q^4*ri q^2 - 4*q^4
      + 6*q^2*ri q^4 - 10*q^2*ri q^2 + 6*q^2 - 4*ri q^4 + 6*ri q^2 - 7)) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A34m (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A34m q) = -((q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A34m_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A34mX, V3AX]
  linear_combination ((q*ri q + 1)*(q^10*ri q^6 - 6*q^8*ri q^6 + q^8*ri q^4
      + 9*q^6*ri q^6 - 6*q^6*ri q^4 + q^6*ri q^2 - 11*q^4*ri q^6 + 9*q^4*ri q^4 - 6*q^4*ri q^2
      + 7*q^2*ri q^6 - 11*q^2*ri q^4 + 9*q^2*ri q^2 - 3*q^2 - 4*ri q^6 + 6*ri q^4 - 8*ri q^2
      + 3)) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A24p (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A24p q) = -((q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 5 * q ^ 2 + 1) * ri q ^ 4) := by
  rw [A24p_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A24pX, V3BX]
  linear_combination (q^11*ri q^3 + q^10*ri q^2 - 4*q^9*ri q^3 + q^9*ri q - 4*q^8*ri q^2 + q^8
      + 7*q^7*ri q^3 - 4*q^7*ri q + 7*q^6*ri q^2 - 4*q^6 - 11*q^5*ri q^3 + 7*q^5*ri q - 10*q^4*ri q^2
      + 5*q^4 + 9*q^3*ri q^3 - 11*q^3*ri q + 6*q^2*ri q^2 - 5*q^2 - q*ri q^5 - 3*q*ri q^3
      + 7*q*ri q - ri q^4 + 2*ri q^2 - 4) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A24p (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A24p q) = -((q ^ 12 - 4 * q ^ 10 + 6 * q ^ 8 - 10 * q ^ 6 + 7 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 6) := by
  rw [A24p_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A24pX, V3AX]
  linear_combination (q^11*ri q^5 + q^10*ri q^4 - 4*q^9*ri q^5 + q^9*ri q^3 - 4*q^8*ri q^4
      + q^8*ri q^2 + 6*q^7*ri q^5 - 4*q^7*ri q^3 + q^7*ri q + 6*q^6*ri q^4 - 4*q^6*ri q^2
      + q^6 - 10*q^5*ri q^5 + 6*q^5*ri q^3 - 4*q^5*ri q - 10*q^4*ri q^4 + 6*q^4*ri q^2 - 4*q^4
      + 7*q^3*ri q^5 - 10*q^3*ri q^3 + 6*q^3*ri q + 7*q^2*ri q^4 - 9*q^2*ri q^2 + 4*q^2 - 4*q*ri q^5
      + 7*q*ri q^3 - 9*q*ri q - 4*ri q^4 + 5*ri q^2 - 4) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A24m (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A24m q) = -((q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 - 2 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A24m_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A24mX, V3BX]
  linear_combination (q^13*ri q^7 + q^12*ri q^6 - 3*q^11*ri q^7 + q^11*ri q^5 - 3*q^10*ri q^6
      + q^10*ri q^4 + 3*q^9*ri q^7 - 3*q^9*ri q^5 + q^9*ri q^3 + 3*q^8*ri q^6 - 3*q^8*ri q^4
      + q^8*ri q^2 - 3*q^7*ri q^7 + 3*q^7*ri q^5 - 3*q^7*ri q^3 + q^7*ri q - 3*q^6*ri q^6
      + 3*q^6*ri q^4 - 3*q^6*ri q^2 + q^6 - 2*q^5*ri q^7 - 3*q^5*ri q^5
      + 3*q^5*ri q^3 - 4*q^5*ri q - 2*q^4*ri q^6 - 3*q^4*ri q^4 + 2*q^4*ri q^2 - 2*q^4
      + 3*q^3*ri q^7 - 2*q^3*ri q^5 - 3*q^3*ri q^3 + 6*q^3*ri q
      + 3*q^2*ri q^6 - 2*q^2*ri q^4 - 3*q*ri q^7 + 3*q*ri q^5 - 2*q*ri q^3 - 7*q*ri q - 3*ri q^6
      + 3*ri q^4 - 7*ri q^2 + 4) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A24m (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A24m q) = -((q ^ 16 - 4 * q ^ 14 + 8 * q ^ 12 - 14 * q ^ 10 + 16 * q ^ 8 - 15 * q ^ 6 + 8 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A24m_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A24mX, V3AX]
  linear_combination (q^15*ri q^7 + q^14*ri q^6 - 4*q^13*ri q^7 + q^13*ri q^5 - 4*q^12*ri q^6
      + q^12*ri q^4 + 8*q^11*ri q^7 - 4*q^11*ri q^5 + q^11*ri q^3 + 8*q^10*ri q^6 - 4*q^10*ri q^4
      + q^10*ri q^2 - 14*q^9*ri q^7 + 8*q^9*ri q^5 - 4*q^9*ri q^3 + q^9*ri q - 14*q^8*ri q^6
      + 8*q^8*ri q^4 - 4*q^8*ri q^2 + q^8 + 16*q^7*ri q^7 - 14*q^7*ri q^5 + 8*q^7*ri q^3 - 4*q^7*ri q
      + 16*q^6*ri q^6 - 14*q^6*ri q^4 + 8*q^6*ri q^2 - 4*q^6 - 15*q^5*ri q^7
      + 16*q^5*ri q^5 - 14*q^5*ri q^3 + 7*q^5*ri q - 15*q^4*ri q^6 + 16*q^4*ri q^4 - 14*q^4*ri q^2
      + 7*q^4 + 8*q^3*ri q^7 - 15*q^3*ri q^5 + 16*q^3*ri q^3 - 11*q^3*ri q
      + 8*q^2*ri q^6 - 15*q^2*ri q^4 + 15*q^2*ri q^2 - 9*q^2 - 4*q*ri q^7 + 7*q*ri q^5 - 12*q*ri q^3
      + 9*q*ri q - 4*ri q^6 + 7*ri q^4 - 10*ri q^2 + 4) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A14p (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A14p q) = -((q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 5 * q ^ 2 + 1) * ri q ^ 4) := by
  rw [A14p_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A14pX, V3BX]
  linear_combination (q^11*ri q^3 + q^10*ri q^2 - 4*q^9*ri q^3 + q^9*ri q - 4*q^8*ri q^2 + q^8
      + 7*q^7*ri q^3 - 4*q^7*ri q + 7*q^6*ri q^2 - 4*q^6 - 11*q^5*ri q^3 + 6*q^5*ri q - 11*q^4*ri q^2
      + 6*q^4 + 9*q^3*ri q^3 - 8*q^3*ri q + 10*q^2*ri q^2 - 10*q^2 - q*ri q^5 - 3*q*ri q^3
      + q*ri q - 9*ri q^2 + 11) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A14p (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A14p q) = -((q ^ 12 - 4 * q ^ 10 + 6 * q ^ 8 - 10 * q ^ 6 + 7 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 6) := by
  rw [A14p_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A14pX, V3AX]
  linear_combination (q^11*ri q^5 + q^10*ri q^4 - 4*q^9*ri q^5 + q^9*ri q^3 - 4*q^8*ri q^4
      + q^8*ri q^2 + 6*q^7*ri q^5 - 4*q^7*ri q^3 + q^7*ri q + 6*q^6*ri q^4 - 4*q^6*ri q^2
      + q^6 - 10*q^5*ri q^5 + 6*q^5*ri q^3 - 4*q^5*ri q - 10*q^4*ri q^4 + 6*q^4*ri q^2 - 4*q^4
      + 7*q^3*ri q^5 - 10*q^3*ri q^3 + 5*q^3*ri q + 7*q^2*ri q^4 - 10*q^2*ri q^2 + 7*q^2 - 5*q*ri q^5
      + 9*q*ri q^3 - 7*q*ri q - 5*ri q^4 + 9*ri q^2 - 11) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_A14m (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * A14m q) = -((q ^ 14 - 3 * q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 - 2 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A14m_eq q hq, trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, A14mX, V3BX]
  linear_combination (q^13*ri q^7 + q^12*ri q^6 - 3*q^11*ri q^7 + q^11*ri q^5 - 3*q^10*ri q^6
      + q^10*ri q^4 + 3*q^9*ri q^7 - 3*q^9*ri q^5 + q^9*ri q^3 + 3*q^8*ri q^6 - 3*q^8*ri q^4
      + q^8*ri q^2 - 3*q^7*ri q^7 + 3*q^7*ri q^5 - 3*q^7*ri q^3 + q^7*ri q - 3*q^6*ri q^6
      + 3*q^6*ri q^4 - 3*q^6*ri q^2 + q^6 - 2*q^5*ri q^7 - 3*q^5*ri q^5
      + 3*q^5*ri q^3 - 3*q^5*ri q - 2*q^4*ri q^6 - 3*q^4*ri q^4 + 3*q^4*ri q^2 - 3*q^4
      + 3*q^3*ri q^7 - 2*q^3*ri q^5 - 3*q^3*ri q^3 + 3*q^3*ri q
      + 3*q^2*ri q^6 - 2*q^2*ri q^4 - 4*q^2*ri q^2 + 5*q^2 - 3*q*ri q^7
      + 3*q*ri q^5 - 2*q*ri q^3 - q*ri q - 3*ri q^6 + 2*ri q^4 + 4*ri q^2 - 11) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_A14m (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * A14m q) = -((q ^ 16 - 4 * q ^ 14 + 8 * q ^ 12 - 14 * q ^ 10 + 16 * q ^ 8 - 15 * q ^ 6 + 8 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 8) := by
  rw [A14m_eq q hq, trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, A14mX, V3AX]
  linear_combination (q^15*ri q^7 + q^14*ri q^6 - 4*q^13*ri q^7 + q^13*ri q^5 - 4*q^12*ri q^6
      + q^12*ri q^4 + 8*q^11*ri q^7 - 4*q^11*ri q^5 + q^11*ri q^3 + 8*q^10*ri q^6 - 4*q^10*ri q^4
      + q^10*ri q^2 - 14*q^9*ri q^7 + 8*q^9*ri q^5 - 4*q^9*ri q^3 + q^9*ri q - 14*q^8*ri q^6
      + 8*q^8*ri q^4 - 4*q^8*ri q^2 + q^8 + 16*q^7*ri q^7 - 14*q^7*ri q^5 + 8*q^7*ri q^3 - 4*q^7*ri q
      + 16*q^6*ri q^6 - 14*q^6*ri q^4 + 8*q^6*ri q^2 - 4*q^6 - 15*q^5*ri q^7
      + 16*q^5*ri q^5 - 14*q^5*ri q^3 + 7*q^5*ri q - 15*q^4*ri q^6 + 16*q^4*ri q^4 - 14*q^4*ri q^2
      + 7*q^4 + 8*q^3*ri q^7 - 15*q^3*ri q^5 + 16*q^3*ri q^3 - 10*q^3*ri q
      + 8*q^2*ri q^6 - 15*q^2*ri q^4 + 16*q^2*ri q^2 - 12*q^2 - 4*q*ri q^7 + 8*q*ri q^5 - 14*q*ri q^3
      + 7*q*ri q - 4*ri q^6 + 8*ri q^4 - 14*ri q^2 + 11) * (Ring.mul_inverse_cancel q hq)

theorem trN_V3_s3 (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * kop (s3 q)) = -((q ^ 3 - q ^ 2 + 1) * (q ^ 3 + q ^ 2 - 1) * (q ^ 8 - 3 * q ^ 6 + 2 * q ^ 4 - 2 * q ^ 2 + 1) * ri q ^ 7) := by
  rw [trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, s3, E, Et, V3BX]
  linear_combination (q^13*ri q^6 + q^12*ri q^5 - 4*q^11*ri q^6 + q^11*ri q^4 - 4*q^10*ri q^5
      + q^10*ri q^3 + 7*q^9*ri q^6 - 4*q^9*ri q^4 + q^9*ri q^2 + 7*q^8*ri q^5 - 4*q^8*ri q^3
      + q^8*ri q - 11*q^7*ri q^6 + 7*q^7*ri q^4 - 4*q^7*ri q^2 + q^7 - 11*q^6*ri q^5
      + 7*q^6*ri q^3 - 4*q^6*ri q + 10*q^5*ri q^6 - 11*q^5*ri q^4 + 7*q^5*ri q^2 - 3*q^5
      + 10*q^4*ri q^5 - 11*q^4*ri q^3 + 7*q^4*ri q - 7*q^3*ri q^6 + 10*q^3*ri q^4 - 11*q^3*ri q^2
      + 3*q^3 - 7*q^2*ri q^5 + 10*q^2*ri q^3 - 11*q^2*ri q + 4*q*ri q^6 - 7*q*ri q^4
      + 10*q*ri q^2 - 5*q + 3*ri q^5 - 4*ri q^3 + 7*ri q) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_s3 (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * kop (s3 q)) = -(q * (q ^ 2 - 2) * (q ^ 4 - q ^ 2 + 1)) := by
  rw [trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, s3, E, Et, V3AX]
  · ring

theorem trN_V3_s3Inv (q : R) (hq : IsUnit q) :
    trNE (kop (V3_4 q) * kop (s3Inv q)) = -((q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2 - 1) * ri q ^ 3) := by
  rw [trNE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3B_ent q hq, s3Inv, E, Et, V3BX]
  linear_combination (ri q*(q - 1)*(q + 1)*(q^2 - 2)*(q*ri q + 1)) * (Ring.mul_inverse_cancel q hq)

theorem trP_V3_s3Inv (q : R) (hq : IsUnit q) :
    trPE (kop (V3_4 q) * kop (s3Inv q)) = -((q ^ 12 - 3 * q ^ 10 + 6 * q ^ 8 - 8 * q ^ 6 + 6 * q ^ 4 - 4 * q ^ 2 + 1) * ri q ^ 7) := by
  rw [trPE_eq_sum]
  simp [ent_mul, ent_kop, Fintype.sum_sum_type, Fin.sum_univ_three, V3_4_eq, blk4,
    V3A_ent q hq, s3Inv, E, Et, V3AX]
  linear_combination (q^11*ri q^6 + q^10*ri q^5 - 3*q^9*ri q^6 + q^9*ri q^4 - 3*q^8*ri q^5
      + q^8*ri q^3 + 6*q^7*ri q^6 - 3*q^7*ri q^4 + q^7*ri q^2 + 6*q^6*ri q^5 - 3*q^6*ri q^3
      + q^6*ri q - 8*q^5*ri q^6 + 6*q^5*ri q^4 - 3*q^5*ri q^2 - 8*q^4*ri q^5 + 6*q^4*ri q^3 - 3*q^4*ri q
      + 6*q^3*ri q^6 - 8*q^3*ri q^4 + 6*q^3*ri q^2 + 6*q^2*ri q^5 - 8*q^2*ri q^3
      + 6*q^2*ri q - 4*q*ri q^6 + 6*q*ri q^4 - 8*q*ri q^2 + 3*q - 3*ri q^5
      + 3*ri q^3 - 5*ri q) * (Ring.mul_inverse_cancel q hq)

/-! ## 5. Headline ratio and chirality -/

/-- The spectator polynomial: `tr V³ = −S/q⁶` on either sector. -/
def polyS (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- The lepton-loop polynomial. -/
def polyL (q : R) : R :=
  q ^ 16 - 4 * q ^ 14 + 6 * q ^ 12 - 10 * q ^ 10 + 11 * q ^ 8 - 10 * q ^ 6 + 6 * q ^ 4 -
    4 * q ^ 2 + 1

theorem div_aux₁ (a b q : R) (hq : IsUnit q) (hb : IsUnit b) :
    (-(a * ri q ^ 4)) * ri (-(b * ri q ^ 6)) = q ^ 2 * a * ri b := by
  have eq := Ring.mul_inverse_cancel q hq
  have eb := Ring.mul_inverse_cancel b hb
  have hbu : IsUnit (-(b * ri q ^ 6)) := (hb.mul (hq.ringInverse.pow 6)).neg
  have hcancel := Ring.mul_inverse_cancel _ hbu
  have hprod : (q ^ 2 * a * ri b) * (-(b * ri q ^ 6)) = -(a * ri q ^ 4) := by
    linear_combination (-q ^ 2 * a * ri q ^ 6) * eb
      + (-a * ri q ^ 4 * (q * ri q + 1)) * eq
  linear_combination (-ri (-(b * ri q ^ 6))) * hprod + (q ^ 2 * a * ri b) * hcancel

theorem div_aux₂ (a b q : R) (hq : IsUnit q) (hb : IsUnit b) :
    (-(a * ri q ^ 10)) * ri (-(b * ri q ^ 8)) = a * ri (q ^ 2 * b) := by
  have eq := Ring.mul_inverse_cancel q hq
  have e2b := Ring.mul_inverse_cancel _ ((hq.pow 2).mul hb)
  have hbu : IsUnit (-(b * ri q ^ 8)) := (hb.mul (hq.ringInverse.pow 8)).neg
  have hcancel := Ring.mul_inverse_cancel _ hbu
  have hprod : (a * ri (q ^ 2 * b)) * (-(b * ri q ^ 8)) = -(a * ri q ^ 10) := by
    linear_combination (-a * ri q ^ 10) * e2b
      + (a * b * ri (q ^ 2 * b) * ri q ^ 8 * (q * ri q + 1)) * eq
  linear_combination (-ri (-(b * ri q ^ 8))) * hprod + (a * ri (q ^ 2 * b)) * hcancel

/-- **Headline ratio.** `trP(V³L)/trN(V³L) = q²S/Λ`. -/
theorem ratio_Lp (q : R) (hq : IsUnit q) (hL : IsUnit (polyL q)) :
    trPE (kop (V3_4 q) * Lp q) * ri (trNE (kop (V3_4 q) * Lp q)) = q ^ 2 * polyS q * ri (polyL q) := by
  rw [trP_V3_Lp q hq, trN_V3_Lp q hq]
  exact div_aux₁ _ _ q hq hL

/-- The mirror word. -/
theorem ratio_Lm (q : R) (hq : IsUnit q) (hS : IsUnit (polyS q)) :
    trPE (kop (V3_4 q) * Lm q) * ri (trNE (kop (V3_4 q) * Lm q)) = polyL q * ri (q ^ 2 * polyS q) := by
  rw [trP_V3_Lm q hq, trN_V3_Lm q hq]
  exact div_aux₂ _ _ q hq hS

/-- **Chirality.** The mirror word `L⁻¹` gives exactly the reciprocal ratio: the split changes
sign and keeps its magnitude. -/
theorem ratio_Lm_eq_inv (q : R) (hq : IsUnit q) (hS : IsUnit (polyS q)) (hL : IsUnit (polyL q)) :
    trPE (kop (V3_4 q) * Lm q) * ri (trNE (kop (V3_4 q) * Lm q)) =
      ri (trPE (kop (V3_4 q) * Lp q) * ri (trNE (kop (V3_4 q) * Lp q))) := by
  rw [ratio_Lm q hq hS, ratio_Lp q hq hL]
  have hu : IsUnit (q ^ 2 * polyS q * ri (polyL q)) :=
    ((hq.pow 2).mul hS).mul hL.ringInverse
  have hc := Ring.mul_inverse_cancel _ hu
  have hL_c := Ring.mul_inverse_cancel _ hL
  have h2S_c := Ring.mul_inverse_cancel _ ((hq.pow 2).mul hS)
  have hprod : (polyL q * ri (q ^ 2 * polyS q)) * (q ^ 2 * polyS q * ri (polyL q)) = 1 := by
    linear_combination (polyL q * ri (polyL q)) * h2S_c + hL_c
  linear_combination ri (q ^ 2 * polyS q * ri (polyL q)) * hprod
    - (polyL q * ri (q ^ 2 * polyS q)) * hc

end QOU.Nuclear.NucleonSplitFourStrand
