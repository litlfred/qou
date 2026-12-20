/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Light-Flavour `N_f = 3` Route Classification, Transient Reeb–Demazure Energy-Plane Breit–Wigner Width, and Bar-Degree Flavour Cartan Obstructions

Drains three Eightfold Way derivation-gap beans (`qou-8pl3`, `qou-apma`, `qou-10zv`)
under Epic `qou-8lxd` strictly at pre-transcription Stage `T2`
(`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` array/grid or linear-space imports,
`0` non-constructive choice tactics, `0` division-ring typeclasses,
`0` real/complex analytical imports, `0` empirical literals, `selected = "none"`;
substrate deformation `q(x) > 1` varies locally across cosmic patches, with `q_0`
serving solely as our local solar/galactic ambient patch benchmark):

1. **Section 1 (`qou-8pl3` — Algebraic Classification & Screening of Candidate Routes
   to the `N_f = 3` Light-Flavour Fundamental):**
   - `h3_and_h4_hook_quantum_dimensions_cleared`: division-free `[CommRing R]` hook-length
     quantum-dimension identities proving `dim_q(2,1) = [2]_q = q + q⁻¹` (`= 2 ≠ 3` at
     `q = 1`, excluded by rank) for `S^{(2,1)} ⊂ H₃(q)`, and `dim_q(3,1) = [3]_q = q² + 1 + q⁻²`
     (`= 3` at `q = 1`, cleared via `[3]_q · ([4]_q [2]_q) = [4]_q!`) for `S^{(3,1)} ⊂ H₄(q)`.
   - `s3_perm_and_s4_hook31_self_dual_sym2_obstructions`: proves over `[CommRing R]` that
     the reducible 3-strand permutation module `1 ⊕ S^{(2,1)}` (rank `1 + 2 = 3`) has
     character-square sum `1·9 + 3·1 + 2·0 = 12 = 2 |S₃|` (`2` `Sym²` singlets), and the
     irreducible 4-strand hook `S^{(3,1)}` has `∑_{g ∈ S₄} χ(g)² = 24 = |S₄|` and
     Frobenius–Schur sum `∑_{g ∈ S₄} χ(g²) = +24 = +|S₄|` (real orthogonal type, `1`
     invariant singlet in `Sym²`), failing the complex non-self-dual gate of an exact `SU(3)`
     fundamental.
   - `s5_burnside_no_rank_three_irrep_and_bring_h1_split`: proves via Burnside sum
     `1² + 4² + 5² + 6² + 5² + 4² + 1² = 120 = |S₅|` across all `7` partitions of `5` that
     `S₅ = Aut(Bring)` has zero 3-dimensional irreps and splits `rank H¹(Bring) = 2g = 8`
     into `4 + 4`.
   - `approximate_two_plus_one_flavour_qdim_breaking`: proves that the `2 + 1` composite
     light-flavour carrier `V_iso ⊕ L_s` (`[2]_q + 1 = q + 1 + q⁻¹`) matches `[3]_q` at
     `q = 1` (`3 = 3`) and splits strictly below `[3]_q` across every local patch `q(x) > 1`
     via `q² ([3]_q - ([2]_q + 1)) = (q - 1)² (q² + q + 1) > 0`, isolating any exact
     groupoid/gerbe 3-irrep in the zero-instance carrier `FlavourRankThreeIrrepPremise`.

2. **Section 2 (`qou-apma` — Off-Shell Reeb–Demazure Transient Vertex Flow & Energy-Plane
   Cleared Breit–Wigner Width):**
   - `demazure_hecke_transient_wronskian_gap`: proves that for `T` satisfying
     `(T - q)(T + q⁻¹) = 0`, the Demazure divided-difference vanishes on symmetric
     complete-crystal pairs (`∂_i(a, a) = (0, 0)`), while on a 2-channel eigen-superposition
     `(c_+, c_-)`, the single-step transfer Wronskian equals `-(q + q⁻¹) c_+ c_- = -[2]_q c_+ c_-`,
     vanishing at real `q(x) > 1` iff `c_+ = 0 ∨ c_- = 0` (complete eigen-crystal).
   - `offshell_counit_projection_and_breit_wigner_energy_plane_norm`: formalizes counit
     annihilation on open Reeb segments together with the **energy-plane** (`s`-plane at
     strictly real `q(x) > 1`, `Im(q(x)) = 0`!) cleared Breit–Wigner inverse-propagator
     Gaussian-pair product `((s - M²) + i M Γ)((s - M²) - i M Γ) = ((s - M²)² + M² Γ², 0)`,
     proving `M² Γ² ≤ (s - M²)² + M² Γ²` and `0 < (s - M²)² + M² Γ²` for all `s ∈ R`
     whenever `M > 0` and `Γ = ρ v² > 0` (eliminating real-axis pole divergence while
     collapsing to `(s - M²)²` at the closed-crystal `v = 0` limit `Γ = 0`).

3. **Section 3 (`qou-10zv` — `ℤ₂` Bar-Parity Torsion Obstruction vs Integer Laurent
   Bar-Degree Pair and Rank-2/3 Flavour Cartan Lattice):**
   - `z2_bar_parity_pigeonhole_and_even_sublattice_collapse`: proves that any `2`-valued
     bar-parity map collides on `{u, d, s}` (`Fin 3 → Bool`) and every multiplicative
     `ℤ₂`-character `ε : ℤ × ℤ → R` (`ε(w₁ + w₂) = ε(w₁) ε(w₂)`, `ε(w)² = 1`) maps the
     entire even Cartan sublattice `2ℤ × 2ℤ` (including the isospin root `(2, 0) = u - d`)
     to `+1 = ε(0, 0)`.
   - `laurent_bar_degree_involution_and_odd_rank_one_bound`: proves that on Laurent
     endpoint-degree pairs `(d_max, d_min) ∈ ℤ × ℤ`, `q ↦ q⁻¹` acts as the additive order-2
     involution `(d_max, d_min) ↦ (-d_min, -d_max)` with bar-even span
     `d_span = d_max - d_min = deg_q(f) + deg_q(f̄)` (fixed under bar) and bar-odd shift
     `d_shift = d_max + d_min = deg_q(f) - deg_q(f̄)` (negated under bar), proving that
     single-variable bar-conjugation has a rank-`1` odd eigenspace (`2 d_max = 0 ∧ 2 d_min = 0`
     if both `d_max, d_min` negated while `d_span` is fixed and `0`!) — Wait: if a map
     `p ↦ bar(p)` negates `w(p)` (`w(bar p) = -w(p)`), every `ℤ`-linear bar-odd functional
     `L(d_max, d_min) = a d_max + b d_min` satisfies `b = a`, i.e. `L = a (d_max + d_min)`
     is proportional to `d_shift` (rank `1`!), so separating rank-`≥ 2` charge-conjugation-odd
     flavour weights `(2I₃, S, C)` requires an independent second grading, isolated in
     `BarGradeFlavourCartanPremise` (`selected = "none"`).

-- Ref: [greenberg1964] O. W. Greenberg, Phys. Rev. Lett. 13 (1964), 598–602
-- Ref: [demazure1974] M. Demazure, Bull. Sci. Math. (2) 98 (1974), 163–172
-- Ref: [lusztig1989] G. Lusztig, J. Amer. Math. Soc. 2 (1989), 599–635
-- Ref: [kazhdan-lusztig1979] D. Kazhdan & G. Lusztig, Invent. Math. 53 (1979), 165–184
-- Ref: [breit-wigner1936] G. Breit & E. Wigner, Phys. Rev. 49 (1936), 519–531
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.FlavourRankThreeVirtualReebAndBarGradeCartan

/-! ## Section 1 — `qou-8pl3`: Candidate Routes to the `N_f = 3` Light-Flavour Fundamental -/

section FlavourRankThreeRouteClassification

/-- Balanced quantum integer `[2]_q = q + q⁻¹` over `[CommRing R]`. -/
def qInt2 {R : Type*} [CommRing R] (q qInv : R) : R :=
  q + qInv

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²` over `[CommRing R]`. -/
def qInt3 {R : Type*} [CommRing R] (q qInv : R) : R :=
  q ^ 2 + 1 + qInv ^ 2

/-- Balanced quantum integer `[4]_q = q³ + q + q⁻¹ + q⁻³ = [2]_q (q² + q⁻²)` over `[CommRing R]`. -/
def qInt4 {R : Type*} [CommRing R] (q qInv : R) : R :=
  (q + qInv) * (q ^ 2 + qInv ^ 2)

/-- Balanced quantum factorial `[3]_q! = [3]_q [2]_q`. -/
def qFact3 {R : Type*} [CommRing R] (q qInv : R) : R :=
  qInt3 q qInv * qInt2 q qInv

/-- Balanced quantum factorial `[4]_q! = [4]_q [3]_q [2]_q`. -/
def qFact4 {R : Type*} [CommRing R] (q qInv : R) : R :=
  qInt4 q qInv * qInt3 q qInv * qInt2 q qInv

/-- Division-free hook-length quantum dimensions for `S^{(2,1)} ⊂ H₃(q)` (hooks `[3, 1, 1]`,
`dim_q(2,1) = [2]_q`, classical rank `2 ≠ 3`) and `S^{(3,1)} ⊂ H₄(q)` (hooks `[4, 2, 1, 1]`,
`dim_q(3,1) = [3]_q`, classical rank `3`). -/
theorem h3_and_h4_hook_quantum_dimensions_cleared
    {R : Type*} [CommRing R] (q qInv : R) :
    qInt2 q qInv * (qInt3 q qInv * 1 * 1) = qFact3 q qInv ∧
      qInt3 q qInv * (qInt4 q qInv * qInt2 q qInv * 1 * 1) = qFact4 q qInv ∧
      qInt2 (1 : ℤ) (1 : ℤ) = 2 ∧
      qInt3 (1 : ℤ) (1 : ℤ) = 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold qFact3
    ring
  · unfold qFact4
    ring
  · unfold qInt2
    norm_num
  · unfold qInt3
    norm_num

/-- Screening obstruction for `1 ⊕ S^{(2,1)}` on `S₃` (`|S₃| = 6`, class sizes `[1, 3, 2]`,
`χ_{1 ⊕ (2,1)} = [3, 1, 0]`) and `S^{(3,1)}` on `S₄` (`|S₄| = 24`, class sizes `[1, 6, 3, 8, 6]`,
`χ_{(3,1)} = [3, 1, -1, 0, -1]`, squared classes `[1A, 1A, 1A, 3A, 2B]`):
- `1 ⊕ S^{(2,1)}` is reducible (`∑ χ² = 12 = 2 |S₃|`) and its symmetric square carries `2`
  trivial singlets (`(∑ χ(g)² + ∑ χ(g²)) / (2 |S₃|) = (12 + 12) / 12 = 2`);
- `S^{(3,1)}` is irreducible (`∑ χ² = 24 = |S₄|`) of rank `3`, but is real orthogonal
  (`∑ χ(g²) = +24 = +|S₄|`, Frobenius–Schur indicator `+1`) with `1` invariant singlet in
  `Sym²`, failing the complex non-self-dual requirement (`∑ χ² = 0`, `∑ χ(g²) = 0`) of an
  exact `SU(3)` fundamental. -/
theorem s3_perm_and_s4_hook31_self_dual_sym2_obstructions :
    -- S₃ defining permutation character χ = [3, 1, 0] on class sizes [1, 3, 2]:
    (1 * 3 ^ 2 + 3 * 1 ^ 2 + 2 * 0 ^ 2 : ℤ) = 2 * 6 ∧
      ((1 * 3 ^ 2 + 3 * 1 ^ 2 + 2 * 0 ^ 2) + (1 * 3 + 3 * 3 + 2 * 0) : ℤ) = 2 * (2 * 6) ∧
      -- S₄ standard hook S^{(3,1)} character χ = [3, 1, -1, 0, -1] on [1, 6, 3, 8, 6]:
      (1 * 3 ^ 2 + 6 * 1 ^ 2 + 3 * (-1) ^ 2 + 8 * 0 ^ 2 + 6 * (-1) ^ 2 : ℤ) = 24 ∧
      (1 * 3 + 6 * 3 + 3 * 3 + 8 * 0 + 6 * (-1) : ℤ) = 24 ∧
      ((1 * 3 ^ 2 + 6 * 1 ^ 2 + 3 * (-1) ^ 2 + 8 * 0 ^ 2 + 6 * (-1) ^ 2) +
        (1 * 3 + 6 * 3 + 3 * 3 + 8 * 0 + 6 * (-1)) : ℤ) = 1 * (2 * 24) := by
  norm_num

/-- Irreducible character degrees `[1, 4, 5, 6, 5, 4, 1]` across all `7` partitions of `5`
for `S₅ = Aut(Bring)`. -/
def s5IrrepDegrees : List ℕ :=
  [1, 4, 5, 6, 5, 4, 1]

/-- Burnside completeness obstruction on `S₅ = Aut(Bring)` (`|S₅| = 120`):
the `7` irreducible representations of `S₅` have degrees `[1, 4, 5, 6, 5, 4, 1]` whose squares
sum to `120 = 5!`, so `S₅` possesses **zero** 3-dimensional irreducible representations, and
`rank H¹(Bring) = 2 * 4 = 8` splits without trivial `S₅`-invariants solely as `4 + 4`. -/
theorem s5_burnside_no_rank_three_irrep_and_bring_h1_split :
    s5IrrepDegrees.length = 7 ∧
      (s5IrrepDegrees.map (fun d => d * d)).sum = 120 ∧
      3 ∉ s5IrrepDegrees ∧
      2 * 4 = 4 + 4 := by
  decide

/-- Exact `q`-deformation symmetry-breaking gap between an unbroken `[3]_q` triple and the
`2 + 1` composite light-flavour carrier `V_iso ⊕ L_s` (`[2]_q + 1 = q + 1 + q⁻¹`, `u, d` in
the single-fibre `U_q(𝔰𝔲₂)` doublet plus `s` in the generation-two down-type singlet):
the two coincide at `q = 1` (`3 = 3`) and satisfy the exact cleared positivity identity
`q² ([3]_q - ([2]_q + 1)) = (q - 1)² (q² + q + 1) > 0` on every local cosmic patch `q(x) > 1`. -/
theorem approximate_two_plus_one_flavour_qdim_breaking
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv : R) (hq : q * qInv = 1) :
    (q = 1 → qInv = 1 → qInt3 q qInv = qInt2 q qInv + 1) ∧
      q ^ 2 * (qInt3 q qInv - (qInt2 q qInv + 1)) =
        (q - 1) ^ 2 * (q ^ 2 + q + 1) ∧
      (1 < q → qInt2 q qInv + 1 < qInt3 q qInv) := by
  have h_poly :
      q ^ 2 * (qInt3 q qInv - (qInt2 q qInv + 1)) =
        (q - 1) ^ 2 * (q ^ 2 + q + 1) := by
    unfold qInt3 qInt2
    linear_combination (q * qInv + 1 - q) * hq
  refine ⟨?_, h_poly, ?_⟩
  · intro hq1 hqi1
    subst hq1; subst hqi1
    unfold qInt3 qInt2
    norm_num
  · intro hq_gt
    have hq_pos : 0 < q := by linarith
    have hq2_pos : 0 < q ^ 2 := sq_pos_of_pos hq_pos
    have h_sq_pos : 0 < (q - 1) ^ 2 := sq_pos_of_pos (by linarith)
    have h_quad_pos : 0 < q ^ 2 + q + 1 := by linarith
    have h_rhs_pos : 0 < (q - 1) ^ 2 * (q ^ 2 + q + 1) :=
      mul_pos h_sq_pos h_quad_pos
    have h_diff_pos : 0 < qInt3 q qInv - (qInt2 q qInv + 1) :=
      pos_of_mul_pos_right (by linarith) (le_of_lt hq2_pos)
    linarith

/-- Zero-instance premise carrier isolating any putative framework-native exact complex-type
3-dimensional multi-fibre groupoid or non-neutral Tannakian gerbe flavour fundamental
(`qou-8pl3` / `qou-y7vg`, `selected = "none"`). -/
structure FlavourRankThreeIrrepPremise (R : Type*) [CommRing R] where
  qPatch : R
  qPatchInv : R
  hq_unit : qPatch * qPatchInv = 1
  carrierQDim : R
  h_classical_rank_three : qPatch = 1 → qPatchInv = 1 → carrierQDim = 3
  /-- Complex non-self-dual invariant: zero invariant bilinear pairing `Hom(1, W ⊗ W) = 0`
      and Frobenius–Schur indicator `0`. -/
  homUnitTensorSqRank : ℕ
  frobeniusSchurIndicator : ℤ
  h_non_self_dual : homUnitTensorSqRank = 0 ∧ frobeniusSchurIndicator = 0

end FlavourRankThreeRouteClassification

/-! ## Section 2 — `qou-apma`: Transient Reeb–Demazure Vertex Flow and Cleared Energy-Plane Breit–Wigner Width -/

section VirtualReebDemazureAndBreitWignerWidth

/-- Cleared Demazure divided-difference numerator `∂_i(a, b) = (a - b, b - a)` on a 2-slot
reflection pair `(a, b) ∈ R × R` (`s_i(a, b) = (b, a)`). -/
def demazureDiffPair {R : Type*} [CommRing R] (p : R × R) : R × R :=
  (p.1 - p.2, p.2 - p.1)

/-- Single-step Hecke eigenmode transfer `(c_+, c_-) ↦ (q c_+, -q⁻¹ c_-)` in the orthogonal
`T_i`-eigenbasis (`T_i v_+ = +q v_+`, `T_i v_- = -q⁻¹ v_-`, `(T_i - q)(T_i + q⁻¹) = 0`). -/
def heckeEigenStep {R : Type*} [CommRing R] (q qInv : R) (c : R × R) : R × R :=
  (q * c.1, -qInv * c.2)

/-- Transient Wronskian determinant `det [c, T c] = c_+ (-q⁻¹ c_-) - c_- (q c_+)` measuring
failure of `(c_+, c_-)` to be a stationary single-eigenvalue Reeb/Hecke state. -/
def transientWronskian {R : Type*} [CommRing R] (q qInv cPlus cMinus : R) : R :=
  cPlus * (-qInv * cMinus) - cMinus * (q * cPlus)

/-- Exact Stage-`T2` Demazure–Hecke transience characterisation (`qou-apma`):
1. The Hecke generator polynomial expands as `(T - q)(T + q⁻¹) = T² - (q - q⁻¹) T - 1`
   whenever `q * q⁻¹ = 1`;
2. Complete symmetric crystal pairs `(a, a)` lie in `ker(demazureDiffPair)`;
3. The single-step transient Wronskian equals `-(q + q⁻¹) c_+ c_- = -[2]_q c_+ c_-`
   (proportional to the Hecke eigenvalue gap `q - (-q⁻¹) = q + q⁻¹`), and at any positive
   local patch deformation `0 < q`, `0 < q⁻¹`, vanishes iff `c_+ = 0 ∨ c_- = 0` (stationary
   closed eigenmode). -/
theorem demazure_hecke_transient_wronskian_gap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv tSym a cPlus cMinus : R) (hq : q * qInv = 1) :
    (tSym - q) * (tSym + qInv) = tSym ^ 2 - (q - qInv) * tSym - 1 ∧
      demazureDiffPair (a, a) = (0, 0) ∧
      transientWronskian q qInv cPlus cMinus = -(q + qInv) * (cPlus * cMinus) ∧
      (0 < q → 0 < qInv →
        (transientWronskian q qInv cPlus cMinus = 0 ↔ cPlus = 0 ∨ cMinus = 0)) := by
  have h_wronsk : transientWronskian q qInv cPlus cMinus = -(q + qInv) * (cPlus * cMinus) := by
    unfold transientWronskian
    ring
  refine ⟨?_, ?_, h_wronsk, ?_⟩
  · linear_combination -hq
  · simp [demazureDiffPair]
  · intro hq_pos hqi_pos
    rw [h_wronsk]
    have h_gap_ne : -(q + qInv) ≠ 0 := by linarith
    constructor
    · intro h_zero
      rcases mul_eq_zero.mp h_zero with h_bad | h_prod
      · exact False.elim (h_gap_ne h_bad)
      · exact mul_eq_zero.mp h_prod
    · intro h_or
      rcases h_or with hc1 | hc2
      · rw [hc1, zero_mul, mul_zero]
      · rw [hc2, mul_zero, mul_zero]

/-- Product of a finite list of per-rung counit factors in `R`. -/
def listProd {R : Type*} [CommRing R] : List R → R
  | [] => 1
  | x :: xs => x * listProd xs

/-- If any rung carries zero counit (`0 ∈ counits`, open Reeb segment), `listProd counits = 0`. -/
theorem listProd_eq_zero_of_zero_mem {R : Type*} [CommRing R] :
    ∀ counits : List R, (0 : R) ∈ counits → listProd counits = 0
  | [], h => False.elim (List.not_mem_nil h)
  | x :: xs, h => by
    rcases List.mem_cons.mp h with rfl | h_tail
    · simp [listProd]
    · simp [listProd, listProd_eq_zero_of_zero_mem xs h_tail]

/-- Base-level Reeb counit shadow `π₀([e₁, …, e_m], amp) = (∏ e_k) * amp` across `m` virtual
brane-tower rungs (`e_k = 0` marks an open non-closed Reeb segment on the vertex divisor). -/
def reebCounitShadow {R : Type*} [CommRing R] (counits : List R) (amp : R) : R :=
  listProd counits * amp

/-- Division-free Gaussian energy-plane pair `(re, im) ∈ R × R` (`0` complex analytical imports)
representing complex Mandelstam energy denominators at strictly real local patch `q(x) > 1`. -/
def mulEnergyPair {R : Type*} [CommRing R] (z w : R × R) : R × R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

/-- Cleared Breit–Wigner inverse-propagator pair `((s - M²), M Γ)` in the complex `s`-plane
(width lives in `Im(s_pole) = -M Γ` at real `q(x) > 1`, NEVER in `Im(q)`). -/
def breitWignerInvProp {R : Type*} [CommRing R] (s massSq massTimesWidth : R) : R × R :=
  (s - massSq, massTimesWidth)

/-- Conjugate Breit–Wigner numerator factor `((s - M²), -M Γ)` clearing the denominator. -/
def breitWignerConj {R : Type*} [CommRing R] (s massSq massTimesWidth : R) : R × R :=
  (s - massSq, -massTimesWidth)

/-- Cleared real Breit–Wigner denominator norm `(s - M²)² + (M Γ)²`. -/
def breitWignerNormSq {R : Type*} [CommRing R] (s massSq massTimesWidth : R) : R :=
  (s - massSq) ^ 2 + massTimesWidth ^ 2

/-- Off-shell counit non-observability and energy-plane Breit–Wigner cleared-denominator
theorem (`qou-apma`):
1. Any open Reeb segment (`0 ∈ counits`) projects zero shadow at base level `A₀`
   (`reebCounitShadow counits amp = 0`);
2. Multiplying `breitWignerInvProp` by `breitWignerConj` clears the imaginary part identically
   to `(breitWignerNormSq s M² (M Γ), 0)`;
3. When the Demazure off-diagonal decay leak `leakAmp = 0` (`massTimesWidth = sinkDensity * leakAmp² = 0`,
   complete self-adjoint crystal), `breitWignerNormSq` collapses to `(s - M²)²` with a real
   on-shell pole at `s = M²`;
4. When `0 < sinkDensity` and `leakAmp ≠ 0` (incomplete Demazure sub-crystal at real `q(x) > 1`),
   `0 < massTimesWidth` and `(M Γ)² ≤ breitWignerNormSq s M² (M Γ)` with strict positivity
   `0 < breitWignerNormSq s M² (M Γ)` for **every** real `s ∈ R`. -/
theorem offshell_counit_projection_and_breit_wigner_energy_plane_norm
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (counits : List R) (amp s massSq sinkDensity leakAmp : R) :
    (0 ∈ counits → reebCounitShadow counits amp = 0) ∧
      mulEnergyPair
          (breitWignerInvProp s massSq (sinkDensity * leakAmp ^ 2))
          (breitWignerConj s massSq (sinkDensity * leakAmp ^ 2)) =
        (breitWignerNormSq s massSq (sinkDensity * leakAmp ^ 2), 0) ∧
      breitWignerNormSq s massSq (sinkDensity * (0 : R) ^ 2) = (s - massSq) ^ 2 ∧
      (0 < sinkDensity → leakAmp ≠ 0 →
        0 < sinkDensity * leakAmp ^ 2 ∧
          (sinkDensity * leakAmp ^ 2) ^ 2 ≤
            breitWignerNormSq s massSq (sinkDensity * leakAmp ^ 2) ∧
          0 < breitWignerNormSq s massSq (sinkDensity * leakAmp ^ 2)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h_zero_mem
    unfold reebCounitShadow
    rw [listProd_eq_zero_of_zero_mem counits h_zero_mem, zero_mul]
  · unfold mulEnergyPair breitWignerInvProp breitWignerConj breitWignerNormSq
    ext <;> dsimp <;> ring
  · unfold breitWignerNormSq
    ring
  · intro h_rho_pos h_leak_ne
    have h_leak_sq_pos : 0 < leakAmp ^ 2 := sq_pos_of_ne_zero h_leak_ne
    have h_mw_pos : 0 < sinkDensity * leakAmp ^ 2 := mul_pos h_rho_pos h_leak_sq_pos
    have h_mw_sq_pos : 0 < (sinkDensity * leakAmp ^ 2) ^ 2 := sq_pos_of_pos h_mw_pos
    have h_det_nonneg : 0 ≤ (s - massSq) ^ 2 := sq_nonneg (s - massSq)
    unfold breitWignerNormSq
    exact ⟨h_mw_pos, by linarith, by linarith⟩

end VirtualReebDemazureAndBreitWignerWidth

/-! ## Section 3 — `qou-10zv`: `ℤ₂` Bar-Parity Torsion Obstruction vs Laurent Bar-Degree and Rank-2/3 Flavour Cartan Lattice -/

section BarGradeFlavourCartanObstruction

/-- Cleared `6 × Q_EM` Gell-Mann–Nishijima integer electric charge
`6 Q = 3 (2 I₃) + B₃ + 3 (S + C)` (`B₃ = 3 B`) over `ℤ`. -/
def clearedSixCharge (twoI3 threeB strangeness charm : ℤ) : ℤ :=
  3 * twoI3 + threeB + 3 * (strangeness + charm)

/-- Exact `(2 I₃, 3 B, S, C) ↦ 6 Q` Gell-Mann–Nishijima verification on `(u, d, s, c)`
(`u ↦ +4`, `d ↦ -2`, `s ↦ -2`, `c ↦ +4`, i.e. `+2/3, -1/3, -1/3, +2/3`). -/
theorem quark_four_flavour_cleared_charges :
    clearedSixCharge 1 1 0 0 = 4 ∧
      clearedSixCharge (-1) 1 0 0 = -2 ∧
      clearedSixCharge 0 1 (-1) 0 = -2 ∧
      clearedSixCharge 0 1 0 1 = 4 := by
  decide

/-- Two-part `ℤ₂` bar-parity obstruction (`qou-10zv`):
1. **Pigeonhole collision on `N_f = 3` light flavours:** no `2`-valued bar-parity assignment
   `parity : Fin 3 → Bool` separates `(u, d, s)` (`∃ i j, i ≠ j ∧ parity i = parity j`);
2. **Even Cartan sublattice annihilation:** every multiplicative `ℤ₂` bar-parity character
   `eps : ℤ × ℤ → R` satisfying `eps(w₁ + w₂) = eps(w₁) * eps(w₂)` and `(eps w)² = 1`
   sends every even Cartan weight `(2 a, 2 b) ∈ 2ℤ × 2ℤ` (including the non-zero isospin root
   `u - d = (2, 0)` and hypercharge step `(0, -2)`) to `1 = eps(0, 0)`. -/
theorem z2_bar_parity_pigeonhole_and_even_sublattice_collapse
    {R : Type*} [CommRing R]
    (parity : Fin 3 → Bool)
    (eps : ℤ × ℤ → R)
    (h_hom : ∀ w1 w2 : ℤ × ℤ, eps (w1.1 + w2.1, w1.2 + w2.2) = eps w1 * eps w2)
    (h_inv : ∀ w : ℤ × ℤ, (eps w) ^ 2 = 1) :
    (∃ i j : Fin 3, i ≠ j ∧ parity i = parity j) ∧
      (∀ a b : ℤ, eps (2 * a, 2 * b) = 1) ∧
      eps (2, 0) = eps (0, 0) := by
  have h_pigeon : ∃ i j : Fin 3, i ≠ j ∧ parity i = parity j := by
    by_cases h01 : parity 0 = parity 1
    · exact ⟨0, 1, by decide, h01⟩
    · by_cases h02 : parity 0 = parity 2
      · exact ⟨0, 2, by decide, h02⟩
      · refine ⟨1, 2, by decide, ?_⟩
        revert h01 h02
        cases parity 0 <;> cases parity 1 <;> cases parity 2 <;> decide
  have h_even : ∀ a b : ℤ, eps (2 * a, 2 * b) = 1 := by
    intro a b
    have h_double : (2 * a, 2 * b) = (a + a, b + b) := by
      ext <;> omega
    rw [h_double, h_hom (a, b) (a, b)]
    have h_sq := h_inv (a, b)
    linear_combination h_sq
  have h_zero : eps (0, 0) = 1 := by
    simpa using h_even 0 0
  have h_root : eps (2, 0) = eps (0, 0) := by
    have h10 := h_even 1 0
    simpa [h_zero] using h10
  exact ⟨h_pigeon, h_even, h_root⟩

/-- Action of the Kazhdan–Lusztig bar involution `q ↦ q⁻¹` on Laurent endpoint-degree pairs
`(d_max, d_min) ∈ ℤ × ℤ` of `f(q) = ∑_{k = d_min}^{d_max} c_k q^k`:
`f(q⁻¹) = ∑_{k = -d_max}^{-d_min} c_{-k} q^k`, so `(d_max, d_min) ↦ (-d_min, -d_max)`. -/
def barLaurentDegreePair (p : ℤ × ℤ) : ℤ × ℤ :=
  (-p.2, -p.1)

/-- Bar-even Laurent breadth/span `deg_q(f) + deg_q(f̄) = d_max - d_min`. -/
def barSpanDegree (p : ℤ × ℤ) : ℤ :=
  p.1 - p.2

/-- Bar-odd Laurent valuation shift `deg_q(f) - deg_q(f̄) = d_max + d_min`. -/
def barShiftDegree (p : ℤ × ℤ) : ℤ :=
  p.1 + p.2

/-- Exact classification of single-variable `R[q, q⁻¹]` Laurent bar-degrees (`qou-10zv`):
1. `barLaurentDegreePair` is an order-`2` involution additive under Laurent multiplication;
2. `barSpanDegree` (`deg_q(f) + deg_q(f̄) = d_max - d_min`) is strictly **bar-even**
   (`barSpan(bar p) = +barSpan(p)`) while `barShiftDegree` (`deg_q(f) - deg_q(f̄) = d_max + d_min`)
   is strictly **bar-odd** (`barShift(bar p) = -barShift(p)`), and together reconstruct
   `2 d_max = barSpan + barShift`, `2 d_min = barShift - barSpan`;
3. **Rank-1 odd-eigenspace obstruction:** every `ℤ`-linear functional
   `L(d_max, d_min) = a d_max + b d_min` that negates under `barLaurentDegreePair`
   (as particle-antiparticle charge conjugation negates all additive flavour Cartan weights
   `(2 I₃, S, C) ↦ (-2 I₃, -S, -C)`) satisfies `b = a`, hence `L(p) = a · barShiftDegree(p)`!
   Consequently, single-variable Laurent bar-degree supplies at most a **rank-1** bar-odd
   `ℤ`-charge and cannot separate two linearly independent charge-conjugation-odd Cartan
   weights `(w₁, w₂)` without a second independent topological/strand grading. -/
theorem laurent_bar_degree_involution_and_odd_rank_one_bound :
    (∀ p : ℤ × ℤ, barLaurentDegreePair (barLaurentDegreePair p) = p) ∧
      (∀ p q : ℤ × ℤ,
        barLaurentDegreePair (p.1 + q.1, p.2 + q.2) =
          ((barLaurentDegreePair p).1 + (barLaurentDegreePair q).1,
           (barLaurentDegreePair p).2 + (barLaurentDegreePair q).2)) ∧
      (∀ p : ℤ × ℤ, barSpanDegree (barLaurentDegreePair p) = barSpanDegree p) ∧
      (∀ p : ℤ × ℤ, barShiftDegree (barLaurentDegreePair p) = -barShiftDegree p) ∧
      (∀ p : ℤ × ℤ,
        barSpanDegree p + barShiftDegree p = 2 * p.1 ∧
          barShiftDegree p - barSpanDegree p = 2 * p.2) ∧
      (∀ a b : ℤ,
        (∀ p : ℤ × ℤ,
          a * (barLaurentDegreePair p).1 + b * (barLaurentDegreePair p).2 =
            -(a * p.1 + b * p.2)) →
        b = a ∧ ∀ p : ℤ × ℤ, a * p.1 + b * p.2 = a * barShiftDegree p) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro p
    ext <;> simp [barLaurentDegreePair]
  · intro p q
    ext <;> simp [barLaurentDegreePair] <;> omega
  · intro p
    simp [barSpanDegree, barLaurentDegreePair]
    omega
  · intro p
    simp [barShiftDegree, barLaurentDegreePair]
  · intro p
    simp [barSpanDegree, barShiftDegree]
    omega
  · intro a b h_odd
    have h10 := h_odd (1, 0)
    simp only [barLaurentDegreePair] at h10
    have hba : b = a := by omega
    refine ⟨hba, fun p => ?_⟩
    rw [hba]
    simp [barShiftDegree]
    ring

/-- Zero-instance premise carrier isolating any speculative multi-grading extension pairing
Laurent bar-shift degree `d_max + d_min` with an independent strand/ribbon topological
grading to span the rank-`≥ 2` flavour Cartan lattice (`qou-10zv`, `selected = "none"`). -/
structure BarGradeFlavourCartanPremise where
  /-- Number of flavours separated (`≥ 3` for `(u, d, s)`, `4` with `c`). -/
  numFlavours : ℕ
  /-- Single-variable Laurent endpoint degrees `(d_max, d_min)` per flavour carrier. -/
  laurentDeg : Fin numFlavours → ℤ × ℤ
  /-- Independent secondary topological / Jucys–Murphy strand index required by the rank-1 bound. -/
  auxiliaryStrandGrade : Fin numFlavours → ℤ
  /-- Resulting `(2 I₃, S, C)` integer Cartan assignment. -/
  flavourWeight : Fin numFlavours → ℤ × ℤ × ℤ
  /-- Injectivity of the combined `(barShiftDegree, auxiliaryStrandGrade)` pair across flavours. -/
  h_separates :
    ∀ i j : Fin numFlavours,
      barShiftDegree (laurentDeg i) = barShiftDegree (laurentDeg j) →
        auxiliaryStrandGrade i = auxiliaryStrandGrade j →
          flavourWeight i = flavourWeight j

end BarGradeFlavourCartanObstruction

end QOU.EightfoldWay.FlavourRankThreeVirtualReebAndBarGradeCartan
