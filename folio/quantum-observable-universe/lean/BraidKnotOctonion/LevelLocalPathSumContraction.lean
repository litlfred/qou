/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Level-Local Path-Sum Contraction & Permutahedron Hecke Edge Steps over `[CommRing R]` (`qou-s7ld`, `qou-86d0`)

Proves strictly over an **arbitrary commutative ring `[CommRing R]`** (`0` `sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ` or analytic imports, `outside boundary: 0`) the exact algebraic theorems
backing the two Wave-3 Rust kernels in `crates/hecke-engine`:

1. **Level-Local Standard-Tableau Path-Sum Trace Factorization (`§1`, `qou-s7ld`):**
   - Models standard-tableau Gelfand–Tsetlin paths `t : P` via an injective level-coordinate readout
     `coord : P → (∀ i : I, L i)`.
   - Defines `OffLevelVanishing coord S A`: an endomorphism `A : Matrix P P R` built from Hecke
     generators in level set `S : Finset I` vanishes on `(t, u)` whenever `coord t i ≠ coord u i`
     at some untouched level `i ∉ S`.
   - Proves closure of `OffLevelVanishing` under identity (`offLevelVanishing_one`), matrix
     multiplication (`offLevelVanishing_mul`), addition (`offLevelVanishing_add`), and affine
     scalar shifts `A - d • 1` (`offLevelVanishing_sub_diagonal`, covering `σ_g`, `σ_g⁻¹ = σ_g - h`,
     and averaged / colour-weighted crossings `σ_g - d`).
   - Proves `disjoint_levels_mul_diag`, `pairwise_disjoint_list_prod_diag`, and
     `trace_list_prod_eq_path_sum`: for any list of level-local segment operators with
     pairwise-disjoint level sets `S_j`, every intermediate off-diagonal tableau in the matrix
     product vanishes, collapsing the character trace to the diagonal path sum
     $$\operatorname{Tr}(F_1 \cdots F_m) = \sum_{t \in P} \prod_{j = 1}^m (F_j)_{t, t}.$$

2. **Dimension-Free Transfer-Matrix Contraction & Untouched-Level Box Collapse (`§2`, `qou-s7ld`):**
   - `two_stage_transfer_contraction`: re-associates the global path sum over `S₀ × S₁ × S₂`
     into sequential dynamic-programming contractions along intermediate shapes without
     materializing `V^λ` (`crates/hecke-engine/src/seminormal_path_sum_mpfr.rs`).
   - `free_step_box_collapse`: proves that when an untouched-level placement step is independent of
     the previous entry's box coordinate `b : Bx`, summing out `b` into `NO_BOX` preserves the exact
     `[CommRing R]` transfer state.

3. **Permutahedron Edge-Matching Hecke Right-Multiplication Identities (`§3`, `qou-86d0`):**
   - Formalizes the in-place 2-vertex permutahedron edge updates `edgeStepPos`, `edgeStepInv`, and
     `edgeStepShift` of `crates/hecke-engine/src/gb_nf_reducer.rs::DensePermutahedron` over `[CommRing R]`.
   - Proves exact division-free mutual inversion (`edgeStepPos_inv_left`, `edgeStepPos_inv_right`),
     the Hecke quadratic law `(T_i - q)(T_i + q⁻¹) = 0` (`edgeStepPos_quadratic`), equivalence of
     single-pass `edgeStepInv` with `x · T_i - h · x` (`edgeStepInv_eq_pos_sub_h`), and
     `2 • σ_avg = T_i + T_i⁻¹` (`two_mul_edgeStepAvg_eq_pos_add_inv`).

4. **Non-Vacuous Inhabited Witness (`§4`):**
   - Instantiates `trace_list_prod_eq_path_sum` on a concrete 2-path standard-tableau space over `ℤ`.

-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke Algebras of Finite Groups with BN-Pairs (1974)
-- Ref: [geckpfeiffer2000] Geck & Pfeiffer, Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras (2000)
-- Ref: [wenzl1988] Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92 (1988), 349–383
-- Ref: [ram1991] Ram, A Frobenius formula for the characters of the Hecke algebras, Invent. Math. 106 (1991)
-/

set_option autoImplicit false

namespace BraidKnotOctonion.LevelLocalPathSumContraction

open Finset

/-! ## §1. Level-Local Matrix-Product Diagonal Factorization over `[CommRing R]` -/

section LevelLocalDiagonalFactorization

/-- A matrix `A : Matrix P P R` indexed by standard-tableau paths `P` is **level-local on `S`**
with respect to level readout `coord : P → (∀ i, L i)` if `A t u = 0` whenever `t` and `u`
disagree at any level `i ∉ S`. -/
def OffLevelVanishing {R I P : Type*} [Zero R] {L : I → Type*}
    (coord : P → ∀ i : I, L i) (S : Finset I) (A : Matrix P P R) : Prop :=
  ∀ t u : P, (∃ i : I, i ∉ S ∧ coord t i ≠ coord u i) → A t u = 0

/-- The identity matrix `1` is level-local on the empty level set `∅`. -/
theorem offLevelVanishing_one {R I P : Type*} [CommRing R] [DecidableEq P] {L : I → Type*}
    (coord : P → ∀ i : I, L i) :
    OffLevelVanishing coord (∅ : Finset I) (1 : Matrix P P R) := by
  intro t u ⟨_, _, hne⟩
  have htu : t ≠ u := fun h => hne (by rw [h])
  simp [htu]

/-- Level-locality is monotone in the active level set `S ⊆ S'`. -/
theorem offLevelVanishing_mono {R I P : Type*} [Zero R] {L : I → Type*}
    {coord : P → ∀ i : I, L i} {S S' : Finset I}
    (hsub : S ⊆ S') {A : Matrix P P R} (hA : OffLevelVanishing coord S A) :
    OffLevelVanishing coord S' A := by
  intro t u ⟨i, hiS', hne⟩
  exact hA t u ⟨i, fun hiS => hiS' (hsub hiS), hne⟩

/-- Sum closure of level-locality on a common level set `S`. -/
theorem offLevelVanishing_add {R I P : Type*} [AddZeroClass R] {L : I → Type*}
    {coord : P → ∀ i : I, L i} {S : Finset I}
    {A B : Matrix P P R}
    (hA : OffLevelVanishing coord S A) (hB : OffLevelVanishing coord S B) :
    OffLevelVanishing coord S (A + B) := by
  intro t u hdiff
  simp [Matrix.add_apply, hA t u hdiff, hB t u hdiff]

/-- Affine scalar-shift closure `A - diag(d)`: subtracting `d • 1` preserves `OffLevelVanishing`
on every level set `S`, covering `σ_g⁻¹ = σ_g - h • 1` and `σ_avg = σ_g - d • 1`. -/
theorem offLevelVanishing_sub_diagonal {R I P : Type*} [CommRing R] [DecidableEq P]
    {L : I → Type*} {coord : P → ∀ i : I, L i} {S : Finset I}
    {A : Matrix P P R} (d : R) (hA : OffLevelVanishing coord S A) :
    OffLevelVanishing coord S (A - Matrix.diagonal (fun _ : P => d)) := by
  intro t u ⟨i, hiS, hne⟩
  have htu : t ≠ u := fun h => hne (by rw [h])
  simp [Matrix.sub_apply, htu, hA t u ⟨i, hiS, hne⟩]

/-- Product closure: multiplying `A` (level-local on `S₁`) by `B` (level-local on `S₂`) yields a
matrix level-local on `S₁ ∪ S₂`. -/
theorem offLevelVanishing_mul {R I P : Type*} [CommRing R] [DecidableEq I] [Fintype P]
    {L : I → Type*} {coord : P → ∀ i : I, L i} {S₁ S₂ : Finset I}
    {A B : Matrix P P R}
    (hA : OffLevelVanishing coord S₁ A) (hB : OffLevelVanishing coord S₂ B) :
    OffLevelVanishing coord (S₁ ∪ S₂) (A * B) := by
  intro t u ⟨i, hiU, hne⟩
  have hi1 : i ∉ S₁ := fun h => hiU (mem_union_left S₂ h)
  have hi2 : i ∉ S₂ := fun h => hiU (mem_union_right S₁ h)
  rw [Matrix.mul_apply]
  apply sum_eq_zero
  intro v _
  by_cases htv : coord t i = coord v i
  · have hvu : coord v i ≠ coord u i := fun hvu_eq => hne (htv.trans hvu_eq)
    rw [hB v u ⟨i, hi2, hvu⟩, mul_zero]
  · rw [hA t v ⟨i, hi1, htv⟩, zero_mul]

/-- **Two-Segment Disjoint Level Diagonal Factorization** over `[CommRing R]`:
when `coord` separates paths and `Disjoint S₁ S₂`, every off-diagonal intermediate path `u ≠ t`
differs from `t` at some level `i` outside `S₁` or outside `S₂`, forcing `(A * B) t t = A t t * B t t`. -/
theorem disjoint_levels_mul_diag {R I P : Type*} [CommRing R] [DecidableEq I] [Fintype P]
    {L : I → Type*} {coord : P → ∀ i : I, L i}
    (hinj : Function.Injective coord) {S₁ S₂ : Finset I} (hdisj : Disjoint S₁ S₂)
    {A B : Matrix P P R}
    (hA : OffLevelVanishing coord S₁ A) (hB : OffLevelVanishing coord S₂ B) (t : P) :
    (A * B) t t = A t t * B t t := by
  rw [Matrix.mul_apply]
  refine sum_eq_single t (fun u _ hut => ?_) (fun ht => (ht (mem_univ t)).elim)
  have hcoord_ne : coord t ≠ coord u := fun h => hut (hinj h.symm)
  have hex : ∃ i : I, coord t i ≠ coord u i := by
    by_contra hall
    push_neg at hall
    exact hcoord_ne (funext hall)
  rcases hex with ⟨i, hne⟩
  by_cases hi1 : i ∈ S₁
  · have hi2 : i ∉ S₂ := Finset.disjoint_left.mp hdisj hi1
    rw [hB u t ⟨i, hi2, hne.symm⟩, mul_zero]
  · rw [hA t u ⟨i, hi1, hne⟩, zero_mul]

/-- Union of all level sets across a list of `(Finset I × M)` segments. -/
def segmentLevelUnion {I M : Type*} [DecidableEq I] (segs : List (Finset I × M)) : Finset I :=
  segs.foldr (fun x acc => x.1 ∪ acc) ∅

/-- Multi-segment `OffLevelVanishing` on `segmentLevelUnion segs`. -/
theorem offLevelVanishing_list_prod {R I P : Type*} [CommRing R] [DecidableEq I]
    [Fintype P] [DecidableEq P] {L : I → Type*} {coord : P → ∀ i : I, L i}
    (segs : List (Finset I × Matrix P P R))
    (hloc : ∀ x ∈ segs, OffLevelVanishing coord x.1 x.2) :
    OffLevelVanishing coord (segmentLevelUnion segs) (segs.map Prod.snd).prod := by
  induction segs with
  | nil =>
    simpa [segmentLevelUnion] using offLevelVanishing_one (R := R) coord
  | cons hd tl ih =>
    simp only [segmentLevelUnion, List.foldr_cons, List.map_cons, List.prod_cons]
    exact offLevelVanishing_mul
      (hloc hd List.mem_cons_self)
      (ih (fun x hx => hloc x (List.mem_cons_of_mem hd hx)))

/-- Helper: disjointness of `S` from every element of `tl` implies `Disjoint S (segmentLevelUnion tl)`. -/
theorem disjoint_segmentLevelUnion_of_forall {I M : Type*} [DecidableEq I] {S : Finset I}
    {tl : List (Finset I × M)}
    (hdj : ∀ y ∈ tl, Disjoint S y.1) :
    Disjoint S (segmentLevelUnion tl) := by
  induction tl with
  | nil => simp [segmentLevelUnion]
  | cons y ys ih =>
    simp only [segmentLevelUnion, List.foldr_cons, Finset.disjoint_union_right]
    exact ⟨hdj y List.mem_cons_self, ih (fun z hz => hdj z (List.mem_cons_of_mem y hz))⟩

/-- **$m$-Segment Diagonal Factorization** over `[CommRing R]`:
for any list `segs` of level-local matrices on pairwise-disjoint level sets, the diagonal entry
of their product at any standard path `t : P` equals the product of the segment diagonal entries. -/
theorem pairwise_disjoint_list_prod_diag {R I P : Type*} [CommRing R] [DecidableEq I]
    [Fintype P] [DecidableEq P] {L : I → Type*} {coord : P → ∀ i : I, L i}
    (hinj : Function.Injective coord)
    (segs : List (Finset I × Matrix P P R))
    (hpair : segs.Pairwise (fun x y => Disjoint x.1 y.1))
    (hloc : ∀ x ∈ segs, OffLevelVanishing coord x.1 x.2) (t : P) :
    ((segs.map Prod.snd).prod) t t = (segs.map (fun x => x.2 t t)).prod := by
  induction segs with
  | nil =>
    simp
  | cons hd tl ih =>
    rw [List.pairwise_cons] at hpair
    rcases hpair with ⟨hd_tl, htl_pair⟩
    have htl_loc : ∀ x ∈ tl, OffLevelVanishing coord x.1 x.2 :=
      fun x hx => hloc x (List.mem_cons_of_mem hd hx)
    have hdisj_union : Disjoint hd.1 (segmentLevelUnion tl) :=
      disjoint_segmentLevelUnion_of_forall hd_tl
    simp only [List.map_cons, List.prod_cons]
    rw [disjoint_levels_mul_diag hinj hdisj_union
      (hloc hd List.mem_cons_self) (offLevelVanishing_list_prod tl htl_loc) t,
      ih htl_pair htl_loc]

/-- **Main Level-Local Path-Sum Character Theorem** (`qou-s7ld`, `[CommRing R]`):
the trace of a product of level-local endomorphisms supported on pairwise-disjoint level sets
equals the sum over standard paths `t : P` of the product of segment diagonal weights `⟨t | F_j | t⟩`. -/
theorem trace_list_prod_eq_path_sum {R I P : Type*} [CommRing R] [DecidableEq I]
    [Fintype P] [DecidableEq P] {L : I → Type*} {coord : P → ∀ i : I, L i}
    (hinj : Function.Injective coord)
    (segs : List (Finset I × Matrix P P R))
    (hpair : segs.Pairwise (fun x y => Disjoint x.1 y.1))
    (hloc : ∀ x ∈ segs, OffLevelVanishing coord x.1 x.2) :
    Matrix.trace (segs.map Prod.snd).prod =
      ∑ t : P, (segs.map (fun x => x.2 t t)).prod := by
  simp only [Matrix.trace, Matrix.diag]
  apply sum_congr rfl
  intro t _
  exact pairwise_disjoint_list_prod_diag hinj segs hpair hloc t

end LevelLocalDiagonalFactorization

/-! ## §2. Dimension-Free Transfer Contraction & Untouched-Level Box Collapse -/

section TransferContraction

/-- **Two-Stage Transfer-Matrix Contraction** over `[CommRing R]`:
re-associates a path sum over `S₀ × S₁ × S₂` into sequential boundary-state accumulations
without enumerating the global Cartesian / standard-tableau product space. -/
theorem two_stage_transfer_contraction {R : Type*} [CommRing R]
    {S₀ S₁ S₂ : Type*} [Fintype S₀] [Fintype S₁] [Fintype S₂]
    (w₀ : S₀ → R) (T₀₁ : S₀ → S₁ → R) (T₁₂ : S₁ → S₂ → R) :
    (∑ x₀ : S₀, ∑ x₁ : S₁, ∑ x₂ : S₂, w₀ x₀ * T₀₁ x₀ x₁ * T₁₂ x₁ x₂) =
      ∑ x₂ : S₂, ∑ x₁ : S₁, (∑ x₀ : S₀, w₀ x₀ * T₀₁ x₀ x₁) * T₁₂ x₁ x₂ := by
  calc
    (∑ x₀ : S₀, ∑ x₁ : S₁, ∑ x₂ : S₂, w₀ x₀ * T₀₁ x₀ x₁ * T₁₂ x₁ x₂)
      = ∑ x₁ : S₁, ∑ x₀ : S₀, ∑ x₂ : S₂, w₀ x₀ * T₀₁ x₀ x₁ * T₁₂ x₁ x₂ := sum_comm
    _ = ∑ x₁ : S₁, ∑ x₂ : S₂, ∑ x₀ : S₀, w₀ x₀ * T₀₁ x₀ x₁ * T₁₂ x₁ x₂ := by
      refine sum_congr rfl (fun x₁ _ => sum_comm)
    _ = ∑ x₂ : S₂, ∑ x₁ : S₁, ∑ x₀ : S₀, w₀ x₀ * T₀₁ x₀ x₁ * T₁₂ x₁ x₂ := sum_comm
    _ = ∑ x₂ : S₂, ∑ x₁ : S₁, (∑ x₀ : S₀, w₀ x₀ * T₀₁ x₀ x₁) * T₁₂ x₁ x₂ := by
      refine sum_congr rfl (fun x₂ _ => sum_congr rfl (fun x₁ _ => ?_))
      rw [sum_mul]

/-- **Untouched-Level `NO_BOX` State Collapse** over `[CommRing R]`:
when an untouched-level shape step `adm : Sh → Sh' → R` does not read the previous box `b : Bx`,
summing out `b` before advancing `s → s'` yields the identical `[CommRing R]` boundary state. -/
theorem free_step_box_collapse {R : Type*} [CommRing R]
    {Sh Bx Sh' : Type*} [Fintype Sh] [Fintype Bx] [Fintype Sh']
    (state : Sh → Bx → R) (adm : Sh → Sh' → R) :
    (∑ s : Sh, ∑ b : Bx, ∑ s' : Sh', state s b * adm s s') =
      ∑ s' : Sh', ∑ s : Sh, (∑ b : Bx, state s b) * adm s s' := by
  calc
    (∑ s : Sh, ∑ b : Bx, ∑ s' : Sh', state s b * adm s s')
      = ∑ s : Sh, ∑ s' : Sh', ∑ b : Bx, state s b * adm s s' := by
      refine sum_congr rfl (fun s _ => sum_comm)
    _ = ∑ s' : Sh', ∑ s : Sh, ∑ b : Bx, state s b * adm s s' := sum_comm
    _ = ∑ s' : Sh', ∑ s : Sh, (∑ b : Bx, state s b) * adm s s' := by
      refine sum_congr rfl (fun s' _ => sum_congr rfl (fun s _ => ?_))
      rw [sum_mul]

end TransferContraction

/-! ## §3. Permutahedron Edge-Matching Hecke Right-Multiplication Identities (`qou-86d0`) -/

section PermutahedronEdgeStep

/-- Positive crossing `T_i` right-multiplication on a permutahedron edge `(x_a, x_b) ∈ R × R`
with `ℓ(p) < ℓ(p s_i)` under `(T_i - q)(T_i + q⁻¹) = 0` (`T_i² = h T_i + 1`):
`(x_a T_p + x_b T_{p s_i}) T_i = x_b T_p + (x_a + h x_b) T_{p s_i}`. -/
def edgeStepPos {R : Type*} [CommRing R] (h : R) (x : R × R) : R × R :=
  (x.2, x.1 + h * x.2)

/-- Single-pass inverse crossing `T_i⁻¹ = T_i - h` right-multiplication on `(x_a, x_b) ∈ R × R`:
`(x_a T_p + x_b T_{p s_i}) T_i⁻¹ = (x_b - h x_a) T_p + x_a T_{p s_i}`. -/
def edgeStepInv {R : Type*} [CommRing R] (h : R) (x : R × R) : R × R :=
  (x.2 - h * x.1, x.1)

/-- General shifted crossing `T_i - d` right-multiplication on `(x_a, x_b) ∈ R × R`. -/
def edgeStepShift {R : Type*} [CommRing R] (h d : R) (x : R × R) : R × R :=
  (x.2 - d * x.1, x.1 + (h - d) * x.2)

/-- Exact left inverse `edgeStepInv h (edgeStepPos h x) = x` over every `[CommRing R]` (`0` division). -/
@[simp]
theorem edgeStepPos_inv_left {R : Type*} [CommRing R] (h : R) (x : R × R) :
    edgeStepInv h (edgeStepPos h x) = x := by
  ext <;> simp [edgeStepPos, edgeStepInv]

/-- Exact right inverse `edgeStepPos h (edgeStepInv h x) = x` over every `[CommRing R]` (`0` division). -/
@[simp]
theorem edgeStepPos_inv_right {R : Type*} [CommRing R] (h : R) (x : R × R) :
    edgeStepPos h (edgeStepInv h x) = x := by
  ext <;> simp [edgeStepPos, edgeStepInv]

/-- Hecke quadratic relation `T_i² = h T_i + 1` on every permutahedron edge over `[CommRing R]`. -/
theorem edgeStepPos_quadratic {R : Type*} [CommRing R] (h : R) (x : R × R) :
    edgeStepPos h (edgeStepPos h x) =
      (h * (edgeStepPos h x).1 + x.1, h * (edgeStepPos h x).2 + x.2) := by
  refine Prod.ext (by simp [edgeStepPos]; ring) (by simp [edgeStepPos]; ring)

/-- Single-pass `edgeStepInv` equals the two-pass formula `x · T_i - h · x` of legacy `gb_nf_reducer`. -/
theorem edgeStepInv_eq_pos_sub_h {R : Type*} [CommRing R] (h : R) (x : R × R) :
    edgeStepInv h x = ((edgeStepPos h x).1 - h * x.1, (edgeStepPos h x).2 - h * x.2) := by
  ext <;> simp [edgeStepPos, edgeStepInv]

/-- Denominator-free averaged crossing identity: when `2 * d = h`, `2 • edgeStepShift h d x`
equals `edgeStepPos h x + edgeStepInv h x` over every `[CommRing R]`. -/
theorem two_mul_edgeStepAvg_eq_pos_add_inv {R : Type*} [CommRing R]
    (h d : R) (hd : 2 * d = h) (x : R × R) :
    (2 * (edgeStepShift h d x).1, 2 * (edgeStepShift h d x).2) =
      ((edgeStepPos h x).1 + (edgeStepInv h x).1,
        (edgeStepPos h x).2 + (edgeStepInv h x).2) := by
  refine Prod.ext ?_ ?_
  · simp only [edgeStepShift, edgeStepPos, edgeStepInv]
    linear_combination -hd * x.1
  · simp only [edgeStepShift, edgeStepPos, edgeStepInv]
    linear_combination -hd * x.2

end PermutahedronEdgeStep

/-! ## §4. Explicit Non-Vacuous Inhabited Witness on a Two-Tableau Path Space over `ℤ` -/

section InhabitedWitness

/-- Concrete two-tableau coordinate readout on two levels `Fin 2 → ℤ` (`t = 0 ↦ (0, 0)`,
`t = 1 ↦ (1, 1)`), modelling the two standard Young tableaux of shape `(2, 1)` separated across
disjoint level slots `{0}` and `{1}`. -/
def twoTableauCoord : Fin 2 → Fin 2 → ℤ
  | 0, _ => 0
  | 1, _ => 1

/-- Injectivity of `twoTableauCoord`. -/
theorem twoTableauCoord_injective : Function.Injective twoTableauCoord := by
  intro t u h
  fin_cases t <;> fin_cases u
  · rfl
  · exfalso
    have h0 := congr_fun h 0
    simp [twoTableauCoord] at h0
  · exfalso
    have h0 := congr_fun h 0
    simp [twoTableauCoord] at h0
  · rfl

/-- First concrete level-local operator on `{0}` (`diag(3, -5)`). -/
def witnessSeg0 : Matrix (Fin 2) (Fin 2) ℤ :=
  Matrix.diagonal ![3, -5]

/-- Second concrete level-local operator on `{1}` (`diag(7, 11)`). -/
def witnessSeg1 : Matrix (Fin 2) (Fin 2) ℤ :=
  Matrix.diagonal ![7, 11]

/-- Concrete segment pair list on `{0}` and `{1}`. -/
def witnessSegments : List (Finset (Fin 2) × Matrix (Fin 2) (Fin 2) ℤ) :=
  [(({0} : Finset (Fin 2)), witnessSeg0), (({1} : Finset (Fin 2)), witnessSeg1)]

/-- Both `witnessSeg0` and `witnessSeg1` satisfy `OffLevelVanishing` on `{0}` and `{1}`, which are
disjoint, and `trace_list_prod_eq_path_sum` evaluates concretely to `3 * 7 + (-5) * 11 = -34`. -/
theorem twoTableau_witness_trace_eq_neg_34 :
    Disjoint ({0} : Finset (Fin 2)) ({1} : Finset (Fin 2)) ∧
      OffLevelVanishing twoTableauCoord ({0} : Finset (Fin 2)) witnessSeg0 ∧
      OffLevelVanishing twoTableauCoord ({1} : Finset (Fin 2)) witnessSeg1 ∧
      Matrix.trace (witnessSegments.map Prod.snd).prod = -34 := by
  have hloc0 : OffLevelVanishing twoTableauCoord ({0} : Finset (Fin 2)) witnessSeg0 := by
    intro t u ⟨_, _, hne⟩
    have htu : t ≠ u := fun h => hne (by rw [h])
    simp [witnessSeg0, htu]
  have hloc1 : OffLevelVanishing twoTableauCoord ({1} : Finset (Fin 2)) witnessSeg1 := by
    intro t u ⟨_, _, hne⟩
    have htu : t ≠ u := fun h => hne (by rw [h])
    simp [witnessSeg1, htu]
  have hdisj : Disjoint ({0} : Finset (Fin 2)) ({1} : Finset (Fin 2)) := by decide
  refine ⟨hdisj, hloc0, hloc1, ?_⟩
  rw [trace_list_prod_eq_path_sum twoTableauCoord_injective witnessSegments
    (by decide)
    (by
      intro x hx
      simp only [witnessSegments, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl
      · exact hloc0
      · exact hloc1)]
  decide

end InhabitedWitness

end BraidKnotOctonion.LevelLocalPathSumContraction
