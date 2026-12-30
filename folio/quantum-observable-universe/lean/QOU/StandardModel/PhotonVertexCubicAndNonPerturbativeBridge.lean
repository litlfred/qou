/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.BorromeanPhotonFactorisation
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Photon Vertex `σ₀ σ₁⁻¹` Cubic Bar-Odd `-h²` Extraction & `qou-afb0` Non-Perturbative Bridge

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]`, associative
`R`-algebras `[Ring A] [Algebra R A]`, and strict ordered commutative rings
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` placeholders, `0` custom axioms,
`0` division-ring binders, `0` continuum number imports, `0` matrix-type imports, `0` measured
values).

## What This Module Proves

1. **§1. True Photon Vertex `V = σ₀ σ₁⁻¹` Bar-Odd `-h²` & `θ`-Graph `-[3]_q` Extraction
   (`HeckeH3Rel`, closing the `ACCURACY.md` Table 3.3a note [3] algebraic obstruction):**
   Note [3] of `ACCURACY.md` records that the true photon vertex `V = σ₀ σ₁⁻¹` (owner ruling
   2026-12-15) does *not* satisfy the single-crossing Hecke quadratic `σ² = h σ + 1`.
   Building directly on `QOU.Mass.BorromeanPhotonFactorisation.vertex_cubic_factor`:
   - `vertexInv_mul` / `mul_vertexInv`: `V⁻¹ = σ₁ σ₀⁻¹ = b (a - h • 1)` is the two-sided inverse
     of `V = σ₀ σ₁⁻¹`.
   - `vertex_sq_sub_inv`: `V * V - V⁻¹ = -(h ^ 2) • (V - 1)` in every `H₃(q)`-algebra.
   - `vertex_three_cycle_annihilated`: `(V - 1) * (1 + V + V⁻¹ + (h ^ 2) • 1) = 0`.
   - `vertexBar_three_cycle_annihilated` & `conj_three_cycle_annihilated`: the exact
     same annihilated 3-cycle law holds for the bar-image `V̄ = σ₀⁻¹ σ₁` and for every
     `B₃`-conjugate `g V g⁻¹` (`B₃`-conjugacy-class invariance, matching owner ruling 2026-12-15).
   - `photon_cross_four_topology_eq_neg_h_sq`: in **all** of `H₃(q)` (without projecting to the
     2D doublet), pairing the true photon vertex `σ₀ σ₁⁻¹` and its bar-image `σ₀⁻¹ σ₁` against
     the same-chirality pairs `σ₀ σ₁` and `σ₀⁻¹ σ₁⁻¹` cancels identically to `-h²`:
     `(σ₀ σ₁⁻¹) + (σ₀⁻¹ σ₁) - (σ₀ σ₁) - (σ₀⁻¹ σ₁⁻¹) = -(h ^ 2) • 1`.
   - `photon_doublet_three_cycle_eq_neg_h_sq`, `photon_doublet_theta_casimir_and_gap`:
     whenever `V - 1` is left-regular (the 2D photon doublet `V_{(2,1)}`, projecting out the
     1D trivial and sign sectors where `V = 1`):
     * `1 + V + V⁻¹ = -(h ^ 2) • 1` (the exact Form-B bar-odd scalar `-h²` directly from the
       true photon vertex `σ₀ σ₁⁻¹`, as the `q`-deformation of the classical `S₃` 3-cycle identity
       `1 + V + V⁻¹ = 0`),
     * `-(V - 1) * (V⁻¹ - 1) = -(3 + h ^ 2) • 1` (the exact `θ`-graph scalar `-[3]_q`), and
     * `(1 + V + V⁻¹) - (-(V - 1) * (V⁻¹ - 1)) = 3 • 1` (the classical `q = 1` Casimir offset).

2. **§2. Concrete Endomorphism `V_{(2,1)}` Photon Doublet Model over Arbitrary `[CommRing R]`:**
   Realizes `HeckeH3Rel (q - q⁻¹)` concretely on `Module.End R (Fin 2 → R)` for any unit
   `q : Rˣ` (zero matrix-type imports, zero division-ring binders), proving unconditionally:
   - `doublet_rel`: `doubletS0 q`, `doubletS1 q` satisfy all `H₃(q)` Hecke & braid relations;
   - `doublet_photon_vertex_exact_scalars`:
     `1 + V + V⁻¹ = -(h ^ 2) • 1`, `1 + α • (1 + V + V⁻¹) = (1 - h ^ 2 * α) • 1`,
     `-(V - 1) * (V⁻¹ - 1) = -(3 + h ^ 2) • 1`, and
     `(V - 1) * doubletVSubOneAdj q = (3 + h ^ 2) • 1`, certifying that `V - 1` is invertible
     on `V_{(2,1)}` whenever `[3]_q = 3 + h²` is a unit.

3. **§3. Ring-First Bridge from `qou-afb0` Non-Perturbative Bounds (`#21611`, `#21618`, `#21622`,
   `#21638`, `#21661`) to Form B and Form C:**
   Over any strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
   (zero division-ring binders, zero continuum numbers, cleared inverses `r * (1 - t * P) = 1`):
   - `nonpert_shift_diff_cleared` & `nonpert_shift_monotone_cleared`: exact cleared difference
     and monotonicity of the all-orders shift `P / (1 - t P)`.
   - `nonpert_dressed_shift_envelope_cleared`: lifts `UniformLoopBound.dressed_loop_bound`
     (`|P - D_t| ≤ ε`) and `ChargedLoopTwoSided` (`X_ν - δ_lo ≤ P ≤ X_ν`) to an explicit cleared
     two-sided bound `|P * rP - D * rD| ≤ ε * rHi * rD` on the all-orders inverse-coupling shift.
   - `spin_half_screening_floor_cleared`: lifts `#21638`/`#21661` (`0 ≤ P`, `t * P ≤ 1`) to
     exact non-perturbative screening `0 ≤ t * (1 - t * P) ≤ t`.
   - `spinless_ceiling_excludes_form_bc_pair_ring`: pure ordered-ring lift of `#21611`
     `formula_exceeds_ceiling` (`(2/(3π))² < [2]_q/(8π)`) for any `q > 0` (`q * u = 1`) and any
     `π` with `16 < 9 * π` (zero continuum pi).
   - `formC_net_two_loop_curvature_neg_screening_sign`: whenever `0 < Δ_{B₃} < 8 π h²`, Form C's
     net `O(α²)` curvature `c₂ - h² H_q` is strictly negative (screening sign, `A_B < A_C < A_A`).
   - `formC_minus_formB_secant_bracket_cleared`: exact cleared secant identity and two-sided
     bracket for the Form B → Form C jump `A_C - A_B`.

## Honest Scope Boundary

Section 1–2 closes the algebraic obstruction in `ACCURACY.md` Table 3.3a note [3] by proving that
the true photon vertex `V = σ₀ σ₁⁻¹` generates the exact bar-odd scalar `-h²` via its `H₃(q)`
3-cycle defect `1 + V + V⁻¹ = -h²` on `V_{(2,1)}` and via the universal 4-topology cross-pair sum
in all of `H₃(q)`. That this algebraic scalar enters the dynamical inverse-coupling equation as
the `O(α²)` coefficient remains the physical bar-odd loop-sign premise, and Form C's `Δ_{B₃}`
coefficient remains conditional on `conj:alpha-em-two-loop-bloch-schwinger`.

-- Ref: [iwahori1964] N. Iwahori, J. Fac. Sci. Univ. Tokyo 10 (1964), 215–236.
-- Ref: [kassel2008] C. Kassel and V. Turaev, Braid Groups, Springer GTM 247 (2008).
-- Ref: [schwinger1948] J. Schwinger, Phys. Rev. 73 (1948), 416.
-- Ref: [luscher1977] M. Lüscher, Commun. Math. Phys. 54 (1977), 283–292.
-- Ref: [leitner2026] docs/audits/2026-12-30-alpha-photon-vertex-cubic-and-nonpert-bridge.md
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonVertexCubicAndNonPerturbativeBridge

open QOU.Mass.BorromeanPhotonFactorisation

/-! ## §1. Universal Non-Commutative Photon-Vertex `V = σ₀ σ₁⁻¹` Identities in `H₃(q)` -/

section UniversalHeckePhotonVertex

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- Inverse of the first generator: `a⁻¹ = a - h • 1`. -/
def genAInv (h : R) (a : A) : A := a - h • 1

/-- Inverse of the second generator: `b⁻¹ = b - h • 1`. -/
def genBInv (h : R) (b : A) : A := b - h • 1

/-- Inverse of the photon vertex `V = σ₀ σ₁⁻¹`: `V⁻¹ = σ₁ σ₀⁻¹ = b (a - h • 1)`. -/
def vertexInv (h : R) (a b : A) : A := b * (a - h • 1)

/-- Bar-conjugate of the photon vertex: `V̄ = σ₀⁻¹ σ₁ = (a - h • 1) b`. -/
def vertexBar (h : R) (a b : A) : A := (a - h • 1) * b

/-- Inverse of the bar-conjugate photon vertex: `V̄⁻¹ = σ₁⁻¹ σ₀ = (b - h • 1) a`. -/
def vertexBarInv (h : R) (a b : A) : A := (b - h • 1) * a

theorem genA_mul_inv (H : HeckeH3Rel h a b) : a * genAInv h a = 1 := by
  unfold genAInv
  rw [mul_sub, mul_smul_comm, mul_one, H.quad_a]
  abel

theorem genA_inv_mul (H : HeckeH3Rel h a b) : genAInv h a * a = 1 := by
  unfold genAInv
  rw [sub_mul, smul_mul_assoc, one_mul, H.quad_a]
  abel

theorem genB_mul_inv (H : HeckeH3Rel h a b) : b * genBInv h b = 1 :=
  H.mul_inv

theorem genB_inv_mul (H : HeckeH3Rel h a b) : genBInv h b * b = 1 :=
  H.inv_mul

/-- `V * V⁻¹ = 1` in any `H₃(q)`-algebra. -/
theorem vertex_mul_inv (H : HeckeH3Rel h a b) :
    vertex h a b * vertexInv h a b = 1 := by
  have ha : a * (a - h • 1) = 1 := genA_mul_inv H
  unfold vertex vertexInv
  calc a * (b - h • 1) * (b * (a - h • 1))
      = a * (((b - h • 1) * b) * (a - h • 1)) := by simp only [mul_assoc]
    _ = a * (1 * (a - h • 1)) := by rw [H.inv_mul]
    _ = a * (a - h • 1) := by rw [one_mul]
    _ = 1 := ha

/-- `V⁻¹ * V = 1` in any `H₃(q)`-algebra. -/
theorem vertexInv_mul (H : HeckeH3Rel h a b) :
    vertexInv h a b * vertex h a b = 1 := by
  have ha : (a - h • 1) * a = 1 := genA_inv_mul H
  unfold vertex vertexInv
  calc b * (a - h • 1) * (a * (b - h • 1))
      = b * (((a - h • 1) * a) * (b - h • 1)) := by simp only [mul_assoc]
    _ = b * (1 * (b - h • 1)) := by rw [ha]
    _ = b * (b - h • 1) := by rw [one_mul]
    _ = 1 := H.mul_inv

/-- `V̄ * V̄⁻¹ = 1` in any `H₃(q)`-algebra. -/
theorem vertexBar_mul_inv (H : HeckeH3Rel h a b) :
    vertexBar h a b * vertexBarInv h a b = 1 := by
  have ha : (a - h • 1) * a = 1 := genA_inv_mul H
  unfold vertexBar vertexBarInv
  calc (a - h • 1) * b * ((b - h • 1) * a)
      = (a - h • 1) * ((b * (b - h • 1)) * a) := by simp only [mul_assoc]
    _ = (a - h • 1) * (1 * a) := by rw [H.mul_inv]
    _ = (a - h • 1) * a := by rw [one_mul]
    _ = 1 := ha

/-- `V̄⁻¹ * V̄ = 1` in any `H₃(q)`-algebra. -/
theorem vertexBarInv_mul (H : HeckeH3Rel h a b) :
    vertexBarInv h a b * vertexBar h a b = 1 := by
  have ha : a * (a - h • 1) = 1 := genA_mul_inv H
  unfold vertexBar vertexBarInv
  calc (b - h • 1) * a * ((a - h • 1) * b)
      = (b - h • 1) * ((a * (a - h • 1)) * b) := by simp only [mul_assoc]
    _ = (b - h • 1) * (1 * b) := by rw [ha]
    _ = (b - h • 1) * b := by rw [one_mul]
    _ = 1 := H.inv_mul

/-- **Exact Square-Minus-Inverse Law for `V = σ₀ σ₁⁻¹`:**
In every `H₃(q)`-algebra over any `[CommRing R]`, `V² - V⁻¹ = -(h²) • (V - 1)`. -/
theorem vertex_sq_sub_inv (H : HeckeH3Rel h a b) :
    vertex h a b * vertex h a b - vertexInv h a b =
      -(h ^ 2) • (vertex h a b - 1) := by
  have hcube := borromean_cube_reduce H
  have hv := vertex_mul_inv H
  set V := vertex h a b
  set Vi := vertexInv h a b
  have hmul : (V * V * V) * Vi = (1 + (h ^ 2) • V - (h ^ 2) • (V * V)) * Vi :=
    congrArg (· * Vi) hcube
  have hL : (V * V * V) * Vi = V * V := by
    calc (V * V * V) * Vi = (V * V) * (V * Vi) := by simp only [mul_assoc]
      _ = (V * V) * 1 := by rw [hv]
      _ = V * V := mul_one _
  have hR : (1 + (h ^ 2) • V - (h ^ 2) • (V * V)) * Vi =
      Vi + (h ^ 2) • 1 - (h ^ 2) • V := by
    rw [sub_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc, hv, mul_one]
  rw [hL, hR] at hmul
  rw [hmul, smul_sub, neg_smul, neg_smul]
  abel

/-- **Universal Annihilated 3-Cycle Defect in All of `H₃(q)`:**
`(V - 1) * (1 + V + V⁻¹ + h² • 1) = 0` in every `H₃(q)`-algebra. -/
theorem vertex_three_cycle_annihilated (H : HeckeH3Rel h a b) :
    (vertex h a b - 1) * (1 + vertex h a b + vertexInv h a b + (h ^ 2) • (1 : A)) = 0 := by
  have hfac := vertex_cubic_factor H
  have hv := vertex_mul_inv H
  set V := vertex h a b
  set Vi := vertexInv h a b
  have hmul : ((V - 1) * (V * V + (1 + h ^ 2) • V + 1)) * Vi = 0 * Vi :=
    congrArg (· * Vi) hfac
  rw [zero_mul, mul_assoc] at hmul
  have hinner : (V * V + (1 + h ^ 2) • V + 1) * Vi = 1 + V + Vi + (h ^ 2) • (1 : A) := by
    rw [add_mul, add_mul, one_mul, mul_assoc, smul_mul_assoc, hv, mul_one, add_smul, one_smul]
    abel
  rw [hinner] at hmul
  exact hmul

/-- **Symmetry of `HeckeH3Rel` under swapping `a ↔ b`:** `b a b = a b a`. -/
theorem HeckeH3Rel.swap (H : HeckeH3Rel h a b) : HeckeH3Rel h b a where
  quad_a := H.quad_b
  quad_b := H.quad_a
  braid := H.braid.symm

/-- **Bar-Image `V̄ = σ₀⁻¹ σ₁` is `a`-conjugate to `V⁻¹ = σ₁ σ₀⁻¹`:**
`a⁻¹ * V⁻¹ * a = V̄`. -/
theorem vertexBar_eq_conj_vertexInv (H : HeckeH3Rel h a b) :
    vertexBar h a b = genAInv h a * vertexInv h a b * a := by
  have ha : (a - h • 1) * a = 1 := genA_inv_mul H
  unfold vertexBar vertexInv genAInv
  calc (a - h • 1) * b
      = (a - h • 1) * b * 1 := (mul_one _).symm
    _ = (a - h • 1) * b * ((a - h • 1) * a) := by congr 1; exact ha.symm
    _ = (a - h • 1) * (b * (a - h • 1)) * a := by simp only [mul_assoc]

/-- **`B₃`-Conjugacy Invariance of the Annihilated 3-Cycle Law:**
For any invertible `g` (`g * gi = 1`, `gi * g = 1`), if `(x - 1) * (1 + x + xi + h² • 1) = 0`,
then the conjugate `g * x * gi` (with `g * xi * gi`) satisfies the identical annihilated 3-cycle law. -/
theorem conj_three_cycle_annihilated {x xi g gi : A}
    (hg : g * gi = 1) (hgi : gi * g = 1)
    (h3 : (x - 1) * (1 + x + xi + (h ^ 2) • (1 : A)) = 0) :
    (g * x * gi - 1) * (1 + g * x * gi + g * xi * gi + (h ^ 2) • (1 : A)) = 0 := by
  have h1 : g * x * gi - 1 = g * (x - 1) * gi := by
    calc g * x * gi - 1 = g * x * gi - g * gi := by rw [hg]
      _ = (g * x - g * 1) * gi := by rw [sub_mul, mul_one]
      _ = g * (x - 1) * gi := by rw [mul_sub]
  have h2 : 1 + g * x * gi + g * xi * gi + (h ^ 2) • (1 : A) =
      g * (1 + x + xi + (h ^ 2) • (1 : A)) * gi := by
    simp only [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, hg]
  rw [h1, h2]
  calc g * (x - 1) * gi * (g * (1 + x + xi + (h ^ 2) • (1 : A)) * gi)
      = g * (x - 1) * (gi * g) * (1 + x + xi + (h ^ 2) • (1 : A)) * gi := by
          simp only [mul_assoc]
    _ = g * (x - 1) * 1 * (1 + x + xi + (h ^ 2) • (1 : A)) * gi := by rw [hgi]
    _ = g * ((x - 1) * (1 + x + xi + (h ^ 2) • (1 : A))) * gi := by
          simp only [mul_one, mul_assoc]
    _ = g * 0 * gi := by rw [h3]
    _ = 0 := by simp only [mul_zero, zero_mul]

/-- **Bar-Involution Invariance of the Photon-Vertex 3-Cycle Law:**
The bar-image `V̄ = σ₀⁻¹ σ₁` satisfies the exact same annihilated 3-cycle identity
`(V̄ - 1) * (1 + V̄ + V̄⁻¹ + h² • 1) = 0`. -/
theorem vertexBar_three_cycle_annihilated (H : HeckeH3Rel h a b) :
    (vertexBar h a b - 1) *
        (1 + vertexBar h a b + vertexBarInv h a b + (h ^ 2) • (1 : A)) = 0 := by
  have ha : (a - h • 1) * a = 1 := genA_inv_mul H
  have hswap := vertex_three_cycle_annihilated (HeckeH3Rel.swap H)
  have hv_swap : vertex h b a = vertexInv h a b := rfl
  have hvi_swap : vertexInv h b a = vertex h a b := rfl
  rw [hv_swap, hvi_swap] at hswap
  have hbar : vertexBar h a b = genAInv h a * vertexInv h a b * a :=
    vertexBar_eq_conj_vertexInv H
  have hbarInv : vertexBarInv h a b = genAInv h a * vertex h a b * a := by
    unfold vertexBarInv vertex genAInv
    calc (b - h • 1) * a
        = 1 * ((b - h • 1) * a) := (one_mul _).symm
      _ = ((a - h • 1) * a) * ((b - h • 1) * a) := by congr 1; exact ha.symm
      _ = (a - h • 1) * (a * (b - h • 1)) * a := by simp only [mul_assoc]
  rw [hbar, hbarInv]
  exact conj_three_cycle_annihilated (genA_inv_mul H) (genA_mul_inv H) hswap

/-- **Universal 4-Topology Cross-Pair Identity in ALL of `H₃(q)` (No Doublet Projection Needed):**
Pairing the true photon vertex `σ₀ σ₁⁻¹` and its bar-image `σ₀⁻¹ σ₁` against the same-chirality
pairs `σ₀ σ₁` and `σ₀⁻¹ σ₁⁻¹` cancels identically to `-(h²) • 1` in every `H₃(q)`-algebra:
`(σ₀ σ₁⁻¹) + (σ₀⁻¹ σ₁) - (σ₀ σ₁) - (σ₀⁻¹ σ₁⁻¹) = -(h²) • 1`. -/
theorem photon_cross_four_topology_eq_neg_h_sq (H : HeckeH3Rel h a b) :
    vertex h a b + vertexBar h a b - a * b - genAInv h a * genBInv h b =
      -(h ^ 2) • (1 : A) := by
  have _ := H
  unfold vertex vertexBar genAInv genBInv
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
    smul_sub, smul_smul, pow_two, neg_smul]
  abel

/-- **Photon Doublet `V_{(2,1)}` Extraction of the Form-B Bar-Odd Scalar `-h²`:**
Whenever `V - 1` is left-regular (i.e. on the 2D photon doublet `V_{(2,1)}`, projecting out the
1D trivial & sign sectors where `V = 1`), the true photon vertex `V = σ₀ σ₁⁻¹` satisfies
`1 + V + V⁻¹ = -(h²) • 1`, and `1 + α • (1 + V + V⁻¹) = (1 - h² α) • 1`. -/
theorem photon_doublet_three_cycle_eq_neg_h_sq (H : HeckeH3Rel h a b)
    (hreg : IsLeftRegular (vertex h a b - 1)) (α : R) :
    1 + vertex h a b + vertexInv h a b = -(h ^ 2) • (1 : A) ∧
    (1 : A) + α • (1 + vertex h a b + vertexInv h a b) = (1 - h ^ 2 * α) • (1 : A) := by
  have hzero : 1 + vertex h a b + vertexInv h a b + (h ^ 2) • (1 : A) = 0 := by
    apply hreg
    simpa only [mul_zero] using vertex_three_cycle_annihilated H
  have h3 : 1 + vertex h a b + vertexInv h a b = -(h ^ 2) • (1 : A) := by
    rw [neg_smul]
    exact eq_neg_of_add_eq_zero_left hzero
  refine ⟨h3, ?_⟩
  rw [h3, smul_smul, sub_smul, one_smul]
  have hcomm : α * -(h ^ 2) = -(h ^ 2 * α) := by ring
  rw [hcomm, neg_smul, sub_eq_add_neg]

/-- **Photon Doublet `V_{(2,1)}` Extraction of the `θ`-Graph Scalar `-[3]_q = -(3 + h²)`
and Exact Classical Casimir Offset `3`:**
On the same photon doublet (`IsLeftRegular (V - 1)`):
1. `-(V - 1) * (V⁻¹ - 1) = -(3 + h²) • 1` (the `θ`-graph scalar `-[3]_q`),
2. `(1 + V + V⁻¹) - (-(V - 1) * (V⁻¹ - 1)) = 3 • 1` (Form B minus `θ`-graph = classical `S₃`
   3-cycle Casimir `3`). -/
theorem photon_doublet_theta_casimir_and_gap (H : HeckeH3Rel h a b)
    (hreg : IsLeftRegular (vertex h a b - 1)) :
    -((vertex h a b - 1) * (vertexInv h a b - 1)) = -(3 + h ^ 2) • (1 : A) ∧
    (1 + vertex h a b + vertexInv h a b) -
        (-((vertex h a b - 1) * (vertexInv h a b - 1))) = (3 : R) • (1 : A) := by
  have h3 := (photon_doublet_three_cycle_eq_neg_h_sq H hreg 0).1
  have hv := vertex_mul_inv H
  set V := vertex h a b
  set Vi := vertexInv h a b
  have hexp : -((V - 1) * (Vi - 1)) = (1 + V + Vi) - (3 : R) • (1 : A) := by
    rw [sub_mul, mul_sub, mul_sub, hv, one_mul, mul_one, mul_one]
    have h3s : (3 : R) • (1 : A) = (1 : A) + 1 + 1 := by
      rw [show (3 : R) = 1 + 1 + 1 by norm_num, add_smul, add_smul, one_smul]
    rw [h3s]
    abel
  have htheta : -((V - 1) * (Vi - 1)) = -(3 + h ^ 2) • (1 : A) := by
    rw [hexp, h3, show -(3 + h ^ 2) = -(h ^ 2) - 3 by ring, sub_smul]
  refine ⟨htheta, ?_⟩
  rw [hexp]
  abel

end UniversalHeckePhotonVertex

/-! ## §2. Concrete Endomorphism `V_{(2,1)}` Photon Doublet Model over Arbitrary `[CommRing R]` -/

section ConcreteDoubletModel

variable {R : Type*} [CommRing R]

/-- Pure Stage-`T2` associative `R`-algebra realization `End2 R` of the 2D photon doublet
`V_{(2,1)}` (zero `Module.End` / `LinearMap` / `Matrix` imports). -/
@[ext]
structure End2 (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R

namespace End2

instance : Zero (End2 R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (End2 R) := ⟨⟨1, 0, 0, 1⟩⟩
instance : Add (End2 R) :=
  ⟨fun x y => ⟨x.a11 + y.a11, x.a12 + y.a12, x.a21 + y.a21, x.a22 + y.a22⟩⟩
instance : Neg (End2 R) := ⟨fun x => ⟨-x.a11, -x.a12, -x.a21, -x.a22⟩⟩
instance : Sub (End2 R) :=
  ⟨fun x y => ⟨x.a11 - y.a11, x.a12 - y.a12, x.a21 - y.a21, x.a22 - y.a22⟩⟩
instance : Mul (End2 R) :=
  ⟨fun x y =>
    ⟨x.a11 * y.a11 + x.a12 * y.a21, x.a11 * y.a12 + x.a12 * y.a22,
     x.a21 * y.a11 + x.a22 * y.a21, x.a21 * y.a12 + x.a22 * y.a22⟩⟩
instance : SMul R (End2 R) :=
  ⟨fun c x => ⟨c * x.a11, c * x.a12, c * x.a21, c * x.a22⟩⟩

@[simp] theorem zero_a11 : (0 : End2 R).a11 = 0 := rfl
@[simp] theorem zero_a12 : (0 : End2 R).a12 = 0 := rfl
@[simp] theorem zero_a21 : (0 : End2 R).a21 = 0 := rfl
@[simp] theorem zero_a22 : (0 : End2 R).a22 = 0 := rfl
@[simp] theorem one_a11 : (1 : End2 R).a11 = 1 := rfl
@[simp] theorem one_a12 : (1 : End2 R).a12 = 0 := rfl
@[simp] theorem one_a21 : (1 : End2 R).a21 = 0 := rfl
@[simp] theorem one_a22 : (1 : End2 R).a22 = 1 := rfl
@[simp] theorem add_a11 (x y : End2 R) : (x + y).a11 = x.a11 + y.a11 := rfl
@[simp] theorem add_a12 (x y : End2 R) : (x + y).a12 = x.a12 + y.a12 := rfl
@[simp] theorem add_a21 (x y : End2 R) : (x + y).a21 = x.a21 + y.a21 := rfl
@[simp] theorem add_a22 (x y : End2 R) : (x + y).a22 = x.a22 + y.a22 := rfl
@[simp] theorem neg_a11 (x : End2 R) : (-x).a11 = -x.a11 := rfl
@[simp] theorem neg_a12 (x : End2 R) : (-x).a12 = -x.a12 := rfl
@[simp] theorem neg_a21 (x : End2 R) : (-x).a21 = -x.a21 := rfl
@[simp] theorem neg_a22 (x : End2 R) : (-x).a22 = -x.a22 := rfl
@[simp] theorem sub_a11 (x y : End2 R) : (x - y).a11 = x.a11 - y.a11 := rfl
@[simp] theorem sub_a12 (x y : End2 R) : (x - y).a12 = x.a12 - y.a12 := rfl
@[simp] theorem sub_a21 (x y : End2 R) : (x - y).a21 = x.a21 - y.a21 := rfl
@[simp] theorem sub_a22 (x y : End2 R) : (x - y).a22 = x.a22 - y.a22 := rfl
@[simp] theorem mul_a11 (x y : End2 R) : (x * y).a11 = x.a11 * y.a11 + x.a12 * y.a21 := rfl
@[simp] theorem mul_a12 (x y : End2 R) : (x * y).a12 = x.a11 * y.a12 + x.a12 * y.a22 := rfl
@[simp] theorem mul_a21 (x y : End2 R) : (x * y).a21 = x.a21 * y.a11 + x.a22 * y.a21 := rfl
@[simp] theorem mul_a22 (x y : End2 R) : (x * y).a22 = x.a21 * y.a12 + x.a22 * y.a22 := rfl
@[simp] theorem smul_a11 (c : R) (x : End2 R) : (c • x).a11 = c * x.a11 := rfl
@[simp] theorem smul_a12 (c : R) (x : End2 R) : (c • x).a12 = c * x.a12 := rfl
@[simp] theorem smul_a21 (c : R) (x : End2 R) : (c • x).a21 = c * x.a21 := rfl
@[simp] theorem smul_a22 (c : R) (x : End2 R) : (c • x).a22 = c * x.a22 := rfl

instance : Ring (End2 R) where
  add_assoc := fun a b c => by ext <;> simp <;> ring
  zero_add := fun a => by ext <;> simp
  add_zero := fun a => by ext <;> simp
  add_comm := fun a b => by ext <;> simp <;> ring
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel := fun a => by ext <;> simp
  sub_eq_add_neg := fun a b => by ext <;> simp [sub_eq_add_neg]
  mul_assoc := fun a b c => by ext <;> simp <;> ring
  one_mul := fun a => by ext <;> simp
  mul_one := fun a => by ext <;> simp
  zero_mul := fun a => by ext <;> simp
  mul_zero := fun a => by ext <;> simp
  left_distrib := fun a b c => by ext <;> simp <;> ring
  right_distrib := fun a b c => by ext <;> simp <;> ring

instance : Algebra R (End2 R) where
  algebraMap :=
    { toFun := fun c => ⟨c, 0, 0, c⟩
      map_one' := rfl
      map_mul' := fun a b => by ext <;> simp
      map_zero' := rfl
      map_add' := fun a b => by ext <;> simp }
  smul := (· • ·)
  commutes' := fun c x => by ext <;> simp <;> ring
  smul_def' := fun c x => by ext <;> simp

end End2

/-- Construct an element of `End2 R` from its four entries `a11, a12, a21, a22`. -/
def lin2 (a11 a12 a21 a22 : R) : End2 R := ⟨a11, a12, a21, a22⟩

/-- Skein parameter `h(q) = q - q⁻¹` for a unit `q : Rˣ`. -/
def hOfUnit (q : Rˣ) : R := (q : R) - (↑q⁻¹ : R)

/-- First `H₃(q)` generator `σ₀` on the 2D photon doublet `V_{(2,1)}`: `[[-q⁻¹, -1], [0, q]]`. -/
def doubletS0 (q : Rˣ) : End2 R := lin2 (-(↑q⁻¹ : R)) (-1) 0 (q : R)

/-- Second `H₃(q)` generator `σ₁` on the 2D photon doublet `V_{(2,1)}`: `[[q, 0], [-1, -q⁻¹]]`. -/
def doubletS1 (q : Rˣ) : End2 R := lin2 (q : R) 0 (-1) (-(↑q⁻¹ : R))

/-- Adjugate of `V - 1` on `V_{(2,1)}`, certifying `(V - 1) * adj = (3 + h²) • 1 = [3]_q • 1`. -/
def doubletVSubOneAdj (q : Rˣ) : End2 R :=
  lin2 (-(q : R) ^ 2 - 1) (-(q : R)) (q : R) (-((↑q⁻¹ : R) ^ 2))

private lemma unit_mul_inv_val (q : Rˣ) : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q

/-- **Concrete `H₃(q)` Representation on `V_{(2,1)}` over Any `[CommRing R]`:**
`doubletS0 q` and `doubletS1 q` satisfy both Hecke quadratics and the braid relation for every
unit `q : Rˣ`. -/
theorem doublet_rel (q : Rˣ) :
    HeckeH3Rel (hOfUnit q) (doubletS0 q) (doubletS1 q) where
  quad_a := by
    have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
    have hq' : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
    ext <;> simp [doubletS0, lin2, hOfUnit] <;> ring_nf <;> simp [hq, hq']
  quad_b := by
    have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
    have hq' : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
    ext <;> simp [doubletS1, lin2, hOfUnit] <;> ring_nf <;> simp [hq, hq']
  braid := by
    ext <;> simp [doubletS0, doubletS1, lin2]

/-- **Unconditional Form-B `-h²` and `θ`-Graph `-[3]_q` Evaluation on `V_{(2,1)}`:**
Directly on the concrete 2D photon doublet `V_{(2,1)}` over any `[CommRing R]` with `q : Rˣ`
(requiring **no** invertibility of `[3]_q` and **no** division-ring hypothesis!):
1. `1 + V + V⁻¹ = -(h²) • 1`,
2. `1 + α • (1 + V + V⁻¹) = (1 - h² α) • 1`,
3. `-(V - 1) * (V⁻¹ - 1) = -(3 + h²) • 1`,
4. `(V - 1) * doubletVSubOneAdj q = (3 + h²) • 1` (`det(V - 1) = 3 + h² = [3]_q`). -/
theorem doublet_photon_vertex_exact_scalars (q : Rˣ) (α : R) :
    let h := hOfUnit q
    let V := vertex h (doubletS0 q) (doubletS1 q)
    let Vi := vertexInv h (doubletS0 q) (doubletS1 q)
    (1 + V + Vi = -(h ^ 2) • (1 : End2 R)) ∧
    ((1 : End2 R) + α • (1 + V + Vi) = (1 - h ^ 2 * α) • (1 : End2 R)) ∧
    (-((V - 1) * (Vi - 1)) = -(3 + h ^ 2) • (1 : End2 R)) ∧
    ((V - 1) * doubletVSubOneAdj q = (3 + h ^ 2) • (1 : End2 R)) := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hq' : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  have hq2 : (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = 1 := by
    calc (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 = ((q : R) * (↑q⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [hq, one_pow]
  have hq2' : (↑q⁻¹ : R) ^ 2 * (q : R) ^ 2 = 1 := by
    calc (↑q⁻¹ : R) ^ 2 * (q : R) ^ 2 = ((↑q⁻¹ : R) * (q : R)) ^ 2 := by ring
      _ = 1 := by rw [hq', one_pow]
  dsimp only
  have h1 :
      1 + vertex (hOfUnit q) (doubletS0 q) (doubletS1 q) +
          vertexInv (hOfUnit q) (doubletS0 q) (doubletS1 q) =
        -(hOfUnit q ^ 2) • (1 : End2 R) := by
    ext <;> simp [vertex, vertexInv, doubletS0, doubletS1, lin2, hOfUnit] <;> ring_nf <;>
      simp [hq, hq']
  have h2 :
      (1 : End2 R) +
          α • (1 + vertex (hOfUnit q) (doubletS0 q) (doubletS1 q) +
                vertexInv (hOfUnit q) (doubletS0 q) (doubletS1 q)) =
        (1 - hOfUnit q ^ 2 * α) • (1 : End2 R) := by
    rw [h1, smul_smul, sub_smul, one_smul]
    have hcomm : α * -(hOfUnit q ^ 2) = -(hOfUnit q ^ 2 * α) := by ring
    rw [hcomm, neg_smul, sub_eq_add_neg]
  have h3 :
      -((vertex (hOfUnit q) (doubletS0 q) (doubletS1 q) - 1) *
          (vertexInv (hOfUnit q) (doubletS0 q) (doubletS1 q) - 1)) =
        -(3 + hOfUnit q ^ 2) • (1 : End2 R) := by
    have hv := vertex_mul_inv (doublet_rel q)
    set V := vertex (hOfUnit q) (doubletS0 q) (doubletS1 q)
    set Vi := vertexInv (hOfUnit q) (doubletS0 q) (doubletS1 q)
    have hexp : -((V - 1) * (Vi - 1)) = (1 + V + Vi) - (3 : R) • (1 : End2 R) := by
      rw [sub_mul, mul_sub, mul_sub, hv, one_mul, mul_one, mul_one]
      have h3s : (3 : R) • (1 : End2 R) = (1 : End2 R) + 1 + 1 := by
        rw [show (3 : R) = 1 + 1 + 1 by norm_num, add_smul, add_smul, one_smul]
      rw [h3s]
      abel
    rw [hexp, h1, show -(3 + hOfUnit q ^ 2) = -(hOfUnit q ^ 2) - 3 by ring, sub_smul]
  have h4 :
      (vertex (hOfUnit q) (doubletS0 q) (doubletS1 q) - 1) * doubletVSubOneAdj q =
        (3 + hOfUnit q ^ 2) • (1 : End2 R) := by
    ext <;> simp [vertex, doubletS0, doubletS1, doubletVSubOneAdj, lin2, hOfUnit] <;>
      ring_nf <;>
      simp [hq, hq', hq2, hq2',
        show (↑q⁻¹ : R) ^ 2 * (q : R) = (↑q⁻¹ : R) by
          calc (↑q⁻¹ : R) ^ 2 * (q : R) = (↑q⁻¹ : R) * ((↑q⁻¹ : R) * (q : R)) := by ring
            _ = (↑q⁻¹ : R) := by rw [hq', mul_one]] <;>
      ring
  exact ⟨h1, h2, h3, h4⟩

end ConcreteDoubletModel

/-! ## §3. Ring-First Bridge from `qou-afb0` Non-Perturbative Bounds to Form B & Form C -/

section NonPerturbativeAlphaBridge

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Difference of All-Orders Inverse-Coupling Shifts (`[CommRing R]`):**
For `r₁ (1 - t P₁) = 1` and `r₂ (1 - t P₂) = 1`, the shifted responses `P₂ r₂` and `P₁ r₁`
satisfy `P₂ r₂ - P₁ r₁ = (P₂ - P₁) r₁ r₂`. -/
theorem nonpert_shift_diff_cleared (t P₁ P₂ r₁ r₂ : R)
    (h1 : r₁ * (1 - t * P₁) = 1) (h2 : r₂ * (1 - t * P₂) = 1) :
    P₂ * r₂ - P₁ * r₁ = (P₂ - P₁) * (r₁ * r₂) := by
  linear_combination (P₁ * r₁) * h2 - (P₂ * r₂) * h1

/-- **Cleared Secant Factorization of the Form B → Form C Cubic Shift (`[CommRing R]`):**
If `A_B³ - T₀ A_B² - H A_B + h² H = 0` (Form B) and
`A_C³ - T₀ A_C² - H A_C + (h² H - c₂) = 0` (Form C), then
`(A_C - A_B) * (A_C² + A_C A_B + A_B² - T₀ (A_C + A_B) - H) = c₂`. -/
theorem formC_minus_formB_secant_cleared (T₀ H h2H c₂ A_B A_C : R)
    (hB : A_B ^ 3 - T₀ * A_B ^ 2 - H * A_B + h2H = 0)
    (hC : A_C ^ 3 - T₀ * A_C ^ 2 - H * A_C + (h2H - c₂) = 0) :
    (A_C - A_B) * (A_C ^ 2 + A_C * A_B + A_B ^ 2 - T₀ * (A_C + A_B) - H) = c₂ := by
  linear_combination hC - hB

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Monotonicity of the All-Orders Inverse-Coupling Shift (`P / (1 - t P)`):**
If `P₁ ≤ P₂` and `0 ≤ r₁, r₂` with `rᵢ (1 - t Pᵢ) = 1`, then `P₁ r₁ ≤ P₂ r₂`. -/
theorem nonpert_shift_monotone_cleared {t P₁ P₂ r₁ r₂ : R}
    (hP : P₁ ≤ P₂) (hr1 : 0 ≤ r₁) (hr2 : 0 ≤ r₂)
    (h1 : r₁ * (1 - t * P₁) = 1) (h2 : r₂ * (1 - t * P₂) = 1) :
    P₁ * r₁ ≤ P₂ * r₂ := by
  have hdiff := nonpert_shift_diff_cleared t P₁ P₂ r₁ r₂ h1 h2
  have hnonneg : 0 ≤ (P₂ - P₁) * (r₁ * r₂) :=
    mul_nonneg (sub_nonneg.2 hP) (mul_nonneg hr1 hr2)
  linarith

/-- **Non-Perturbative Dressed-Loop Envelope Lifted to `1/α_far - 1/α_bare`:**
Lifts `UniformLoopBound.dressed_loop_bound` (`|P - D_t| ≤ ε`, PR #21618) and
`ChargedLoopTwoSided` (PR #21622) directly to the all-orders inverse-coupling shift `P r_P`:
if `|P - D| ≤ ε`, `0 ≤ t`, `0 ≤ r_P`, `0 ≤ r_D`, `0 ≤ r_hi` with `r_P (1 - t P) = 1`,
`r_D (1 - t D) = 1`, `r_hi (1 - t (D + ε)) = 1`, then
`|P r_P - D r_D| ≤ ε * r_hi * r_D`. -/
theorem nonpert_dressed_shift_envelope_cleared {t P D ε rP rD rHi : R}
    (ht : 0 ≤ t) (hε : 0 ≤ ε) (hrP : 0 ≤ rP) (hrD : 0 ≤ rD) (hrHi : 0 ≤ rHi)
    (hP : rP * (1 - t * P) = 1) (hD : rD * (1 - t * D) = 1)
    (hHi : rHi * (1 - t * (D + ε)) = 1) (hclose : |P - D| ≤ ε) :
    |P * rP - D * rD| ≤ ε * rHi * rD := by
  have hdiff := nonpert_shift_diff_cleared t D P rD rP hD hP
  have hPle : P ≤ D + ε := by linarith [(abs_le.1 hclose).2]
  have hrPle : rP ≤ rHi := by
    have hsub : rHi - rP = rHi * rP * (t * (D + ε - P)) := by
      linear_combination rP * hHi - rHi * hP
    have hnn : 0 ≤ rHi * rP * (t * (D + ε - P)) :=
      mul_nonneg (mul_nonneg hrHi hrP) (mul_nonneg ht (sub_nonneg.2 hPle))
    linarith
  rw [hdiff, abs_mul, abs_of_nonneg (mul_nonneg hrD hrP)]
  calc |P - D| * (rD * rP)
      ≤ ε * (rD * rHi) :=
        mul_le_mul hclose (mul_le_mul_of_nonneg_left hrPle hrD) (mul_nonneg hrD hrP) hε
    _ = ε * rHi * rD := by ring

/-- **Spin-1/2 Non-Perturbative Screening Floor (`#21638`, `#21661`):**
Whenever `0 ≤ t`, `0 ≤ P`, and `t * P ≤ 1`, the observed coupling `t_obs = t (1 - t P)`
satisfies `0 ≤ t_obs ≤ t` (pure screening, matching `1/α_far ≥ 1/α_bare`). -/
theorem spin_half_screening_floor_cleared {t P : R}
    (ht : 0 ≤ t) (hP : 0 ≤ P) (hceil : t * P ≤ 1) :
    0 ≤ t * (1 - t * P) ∧ t * (1 - t * P) ≤ t := by
  refine ⟨mul_nonneg ht (sub_nonneg.2 hceil), ?_⟩
  have hsq : 0 ≤ t * (t * P) := mul_nonneg ht (mul_nonneg ht hP)
  linarith [show t - t * (1 - t * P) = t * (t * P) by ring]

/-- **Pure Ordered-Ring Lift of `#21611` `formula_exceeds_ceiling` (Zero Continuum Pi):**
For any `q > 0` with `q * u = 1` and any `π` with `16 < 9 * π` in any strict ordered
commutative ring `R`, `32 * π < 9 * π² * (q + u)` — i.e. `(2/(3π))² < [2]_q/(8π)` without
transcendental numbers, ruling out matching both `2/(3π)` and `[2]_q/(8π) α` to one spinless
strand's `4π P/(1 - t P)`. -/
theorem spinless_ceiling_excludes_form_bc_pair_ring {q u pi : R}
    (hq : 0 < q) (hu : q * u = 1) (hpi : 16 < 9 * pi) :
    32 * pi < 9 * pi ^ 2 * (q + u) := by
  have hpi_pos : 0 < pi := by linarith
  have h2le : 2 ≤ q + u := by
    have hsq : 0 ≤ (q - 1) ^ 2 := sq_nonneg (q - 1)
    have hmul : q * (q + u - 2) = (q - 1) ^ 2 := by linear_combination hu
    have hnn : 0 ≤ q + u - 2 := by
      rcases lt_trichotomy (q + u - 2) 0 with hlt | heq | hgt
      · exfalso
        have : q * (q + u - 2) < 0 := mul_neg_of_pos_of_neg hq hlt
        linarith
      · linarith
      · exact hgt.le
    linarith
  have h1 : 32 * pi < 18 * pi ^ 2 := by
    have hmul : 2 * pi * 16 < 2 * pi * (9 * pi) := mul_lt_mul_of_pos_left hpi (by linarith)
    linarith
  have h2 : 18 * pi ^ 2 ≤ 9 * pi ^ 2 * (q + u) := by
    have h9pi2 : 0 ≤ 9 * pi ^ 2 := mul_nonneg (by norm_num) (sq_nonneg pi)
    have := mul_le_mul_of_nonneg_left h2le h9pi2
    linarith
  exact lt_of_lt_of_le h1 h2

/-- **Form-C Net Two-Loop Screening-Sign Dichotomy (`A_B < A_C < A_A`):**
Whenever `0 < q2` (`[2]_q`), `0 < deltaB3`, and `deltaB3 < 8 * pi * h²`, the cleared
Form-C `O(α²)` curvature `q2 * deltaB3 - 8 * pi * h² * q2` is **strictly negative**
(screening sign matching `P(t) ≤ X_ν ≤ X`), while `0 < q2 * deltaB3` places Form C strictly
above Form B (`A_B < A_C`). -/
theorem formC_net_two_loop_curvature_neg_screening_sign {q2 pi h deltaB3 : R}
    (hq2 : 0 < q2) (hdelta_pos : 0 < deltaB3) (hdelta_lt : deltaB3 < 8 * pi * h ^ 2) :
    0 < q2 * deltaB3 ∧ q2 * deltaB3 - 8 * pi * h ^ 2 * q2 < 0 := by
  refine ⟨mul_pos hq2 hdelta_pos, ?_⟩
  have hmul : q2 * deltaB3 < q2 * (8 * pi * h ^ 2) := mul_lt_mul_of_pos_left hdelta_lt hq2
  linarith

/-- **Two-Sided Cleared Bracket on the Form B → Form C Jump `A_C - A_B`:**
For Form B root `A_B` and Form C root `A_C` satisfying `T₀ ≤ A_B`, `T₀ ≤ A_C`, `A_B ≤ A_C`,
`A_C ≤ U`, and `H < T₀²`, the cleared secant slope
`S = A_C² + A_C A_B + A_B² - T₀ (A_C + A_B) - H` satisfies
`0 < T₀² - H ≤ S ≤ 3 U² - 2 T₀² - H`, giving the two-sided cleared bracket
`(A_C - A_B) * (T₀² - H) ≤ c₂` and `c₂ ≤ (A_C - A_B) * (3 * U ^ 2 - 2 * T₀ ^ 2 - H)`. -/
theorem formC_minus_formB_secant_bracket_cleared {T₀ H h2H c₂ A_B A_C U : R}
    (hB : A_B ^ 3 - T₀ * A_B ^ 2 - H * A_B + h2H = 0)
    (hC : A_C ^ 3 - T₀ * A_C ^ 2 - H * A_C + (h2H - c₂) = 0)
    (hT0 : 0 ≤ T₀) (hAB_lo : T₀ ≤ A_B) (hAC_lo : T₀ ≤ A_C)
    (hBC : A_B ≤ A_C) (hAC_hi : A_C ≤ U) (hHT : H < T₀ ^ 2) :
    0 < T₀ ^ 2 - H ∧
    (A_C - A_B) * (T₀ ^ 2 - H) ≤ c₂ ∧
    c₂ ≤ (A_C - A_B) * (3 * U ^ 2 - 2 * T₀ ^ 2 - H) := by
  have hsec := formC_minus_formB_secant_cleared T₀ H h2H c₂ A_B A_C hB hC
  have hdiff_nn : 0 ≤ A_C - A_B := sub_nonneg.2 hBC
  have hS_lo : T₀ ^ 2 - H ≤ A_C ^ 2 + A_C * A_B + A_B ^ 2 - T₀ * (A_C + A_B) - H := by
    nlinarith [mul_nonneg (sub_nonneg.2 hAB_lo) (sub_nonneg.2 hAC_lo),
      mul_nonneg hT0 (sub_nonneg.2 hAB_lo),
      mul_nonneg hT0 (sub_nonneg.2 hAC_lo),
      sq_nonneg (A_C - T₀), sq_nonneg (A_B - T₀)]
  have hAB_hi : A_B ≤ U := hBC.trans hAC_hi
  have hS_hi : A_C ^ 2 + A_C * A_B + A_B ^ 2 - T₀ * (A_C + A_B) - H ≤
      3 * U ^ 2 - 2 * T₀ ^ 2 - H := by
    have hAB_nn : 0 ≤ A_B := hT0.trans hAB_lo
    have hAC_nn : 0 ≤ A_C := hT0.trans hAC_lo
    have hU_nn : 0 ≤ U := hAC_nn.trans hAC_hi
    have h1 : A_C ^ 2 ≤ U ^ 2 := by rw [sq, sq]; exact mul_le_mul hAC_hi hAC_hi hAC_nn hU_nn
    have h2 : A_B ^ 2 ≤ U ^ 2 := by rw [sq, sq]; exact mul_le_mul hAB_hi hAB_hi hAB_nn hU_nn
    have h3 : A_C * A_B ≤ U ^ 2 := by rw [sq]; exact mul_le_mul hAC_hi hAB_hi hAB_nn hU_nn
    have h4 : 2 * T₀ ^ 2 ≤ T₀ * (A_C + A_B) := by
      nlinarith [mul_nonneg hT0 (sub_nonneg.2 hAB_lo), mul_nonneg hT0 (sub_nonneg.2 hAC_lo)]
    linarith
  refine ⟨sub_pos.2 hHT, ?_, ?_⟩
  · rw [← hsec]
    exact mul_le_mul_of_nonneg_left hS_lo hdiff_nn
  · rw [← hsec]
    exact mul_le_mul_of_nonneg_left hS_hi hdiff_nn

end Ordered

end NonPerturbativeAlphaBridge

end QOU.StandardModel.PhotonVertexCubicAndNonPerturbativeBridge
