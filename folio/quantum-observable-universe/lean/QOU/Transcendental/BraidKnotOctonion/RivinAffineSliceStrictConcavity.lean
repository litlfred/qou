/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex
import QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex.StrictConcaveOnTotalVol
import BraidKnotOctonion.GluingData
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Data.Fin.VecNotation

/-!
# Strict Concavity of Casson–Rivin Hyperbolic Volume on Affine Angle-Structure Slices (`mlgp` Gap 3)

Closes bean `qou-mlgp` **Gap 3** inside the `QOU/Transcendental/` analytic subgraph (`0 sorry`,
`0` custom axioms) by proving a reusable, Mathlib-grade second-derivative theorem for strict
concavity on an `AffineSubspace ℝ E` and connecting it directly to `RivinConcavity`'s
$\Lambda''(\theta) = -\cot\theta$ + sum-of-squares tangent Hessian (`cot_quadratic_pos`) and
`GluingData`'s Casson–Rivin edge equations:

1. **§1 General Affine-Subspace Second-Derivative Strict Concavity & Critical-Maximizer Uniqueness:**
   - `strictConcaveOn_of_line_deriv2_neg`: for any real vector space `E`, convex `U : Set E`, and
     affine subspace `A : AffineSubspace ℝ E`, if `F : E → ℝ` is continuous on `[0, 1]` and has
     strictly negative second directional derivative `deriv^[2] (fun t => F (x + t • v)) t < 0` on
     `(0, 1)` along every segment `x + t • v` with `x ∈ U ∩ A`, `0 ≠ v ∈ A.direction`, and
     `x + v ∈ U ∩ A`, then `StrictConcaveOn ℝ (U ∩ (A : Set E)) F`.
   - `unique_maximizer_on_affine_slice`: any two global maximizers of a strictly concave `F` on
     `U ∩ A` coincide.
   - `strict_max_of_line_deriv_zero_on_affine_slice` & `critical_maximizer_unique_on_affine_slice`:
     any affine-slice critical point `p ∈ U ∩ A` (`HasDerivAt (fun t => F (p + t • v)) 0 0` along
     valid nonzero `v ∈ A.direction`) satisfies `F y < F p` for every `y ∈ U ∩ A` with `y ≠ p`,
     making `p` the **unique strict global maximizer** of `F` on `U ∩ A`.

2. **§2 Single Ideal Tetrahedron Volume on `tetAngleAffineSlice` (`strictConcaveOn_idealSimplexVolume`):**
   - Applies `strictConcaveOn_of_line_deriv2_neg` directly to `RivinConcavity.deriv2_tetVolLine_neg`
     on the open orthant `posAngles3` intersected with `tetAngleAffineSlice` (`θ₀ + θ₁ + θ₂ = π`),
     and proves `regular_strict_max_idealSimplexVolume`: `regTetAngles = (π/3, π/3, π/3)` is an
     affine-slice critical point (`-log(2 sin(π/3)) · (v₀ + v₁ + v₂) = 0`) and hence the unique
     strict global maximizer of `idealSimplexVolume`.

3. **§3 Multi-Tetrahedron Casson–Rivin Gluing Slice & `4_1` (`m004`) Global Maximizer:**
   - Defines `gluingAngleAffineSlice (G : GluingData n e)` cut out by all per-tetrahedron sums
     `∑_j θ_{i,j} = π` and all Casson–Rivin edge equations `∑_{i,j} G.exp k i j · θ_{i,j} = 2π`.
   - Proves from `hasDerivAt_deriv_Lob` + `cot_quadratic_pos` that the multi-tetrahedron line
     second derivative equals `-∑_i cotQuadratic(...) < 0` along every nonzero tangent vector of
     `(gluingAngleAffineSlice G).direction`, yielding `strictConcaveOn_triangulationAngleSlice`
     and `unique_maximizer_triangulationAngleSlice` via `strictConcaveOn_of_line_deriv2_neg`.
   - Instantiates SnapPy's 2-tetrahedron figure-eight (`m004`) gluing system `m004GluingData` and
     proves `m004_regular_strict_global_maximizer`: `θ_{i,j} = π/3` strictly maximizes
     `cassonRivinVolume` (`= 6 Λ(π/3)`) across every distinct feasible `m004` angle structure.

-- Ref: [rivin1994] Rivin, Ann. of Math. 139 (1994) 553-580
-- Ref: [rivin2003] Rivin, Geometriae Dedicata 131 (2003), arXiv:math/9907032
-- Ref: [futer-gueritaud-angled] Futer & Guéritaud, Algebr. Geom. Topol. 11 (2011), arXiv:1004.0440

Archimedean step: T3 `strictConcaveOn_of_line_deriv2_neg`. The remaining 16 statement(s) of this file are one per module in the `RivinAffineSliceStrictConcavity/` chain; import `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CassonRivinVolumeM004RegAngles` for all of them.
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-! ## §1 General Affine-Subspace Second-Derivative Strict Concavity & Maximizer Uniqueness -/

section AffineSliceGeneral

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- Intersection of a convex set `U` with an `AffineSubspace ℝ E` is convex. -/
theorem convex_inter_affineSubspace {U : Set E} (hU : Convex ℝ U)
    (A : AffineSubspace ℝ E) :
    Convex ℝ (U ∩ (A : Set E)) :=
  hU.inter A.convex

/-- **Strict Concavity on an Affine Slice from Directional Second Derivatives (`mlgp` Gap 3):**
Let `U ⊆ E` be convex and `A : AffineSubspace ℝ E` have direction `A.direction : Submodule ℝ E`.
If along every non-degenerate segment `t ↦ x + t • v` (`x ∈ U ∩ A`, `v ∈ A.direction`, `v ≠ 0`,
`x + v ∈ U ∩ A`), `F` is continuous on `[0, 1]` and satisfies `deriv^[2] (fun s => F (x + s • v)) t < 0`
for all `t ∈ (0, 1)`, then `F` is `StrictConcaveOn ℝ (U ∩ (A : Set E))`. -/
theorem strictConcaveOn_of_line_deriv2_neg {U : Set E} (hU : Convex ℝ U)
    (A : AffineSubspace ℝ E) {F : E → ℝ}
    (hcont : ∀ x ∈ U ∩ (A : Set E), ∀ v ∈ A.direction, v ≠ 0 → x + v ∈ U ∩ (A : Set E) →
      ContinuousOn (fun t : ℝ => F (x + t • v)) (Icc (0 : ℝ) 1))
    (hneg : ∀ x ∈ U ∩ (A : Set E), ∀ v ∈ A.direction, v ≠ 0 → x + v ∈ U ∩ (A : Set E) →
      ∀ t ∈ Ioo (0 : ℝ) 1, deriv^[2] (fun s : ℝ => F (x + s • v)) t < 0) :
    StrictConcaveOn ℝ (U ∩ (A : Set E)) F := by
  refine MathlibExt.strictConcaveOn_of_deriv2_neg_along_segments
    (convex_inter_affineSubspace hU A) ?_ ?_
  · intro x hx y hy
    by_cases hxy : x = y
    · subst hxy
      simp only [sub_self, smul_zero, add_zero]
      exact continuousOn_const
    · have hv_dir : y - x ∈ A.direction := AffineSubspace.vsub_mem_direction hy.2 hx.2
      have hv_ne : y - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hxy)
      have hx_add : x + (y - x) ∈ U ∩ (A : Set E) := by rwa [add_sub_cancel]
      exact hcont x hx (y - x) hv_dir hv_ne hx_add
  · intro x hx y hy hxy t ht
    have hv_dir : y - x ∈ A.direction := AffineSubspace.vsub_mem_direction hy.2 hx.2
    have hv_ne : y - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hxy)
    have hx_add : x + (y - x) ∈ U ∩ (A : Set E) := by rwa [add_sub_cancel]
    exact hneg x hx (y - x) hv_dir hv_ne hx_add t ht

/-- **Uniqueness of Maximizer on an Affine Slice (`mlgp` Gap 3):**
Any two global maximizers of a strictly concave functional `F` on `U ∩ A` are equal. -/
theorem unique_maximizer_on_affine_slice {U : Set E} {A : AffineSubspace ℝ E} {F : E → ℝ}
    (hstrict : StrictConcaveOn ℝ (U ∩ (A : Set E)) F)
    {p q : E} (hpA : p ∈ U ∩ (A : Set E)) (hp : ∀ z ∈ U ∩ (A : Set E), F z ≤ F p)
    (hqA : q ∈ U ∩ (A : Set E)) (hq : ∀ z ∈ U ∩ (A : Set E), F z ≤ F q) :
    p = q := by
  by_contra hpq
  have hhalf : (0 : ℝ) < 1 / 2 := by norm_num
  have hsum1 : (1 / 2 : ℝ) + (1 / 2 : ℝ) = 1 := by norm_num
  have hm_mem : (1 / 2 : ℝ) • p + (1 / 2 : ℝ) • q ∈ U ∩ (A : Set E) :=
    hstrict.1 hpA hqA hhalf.le hhalf.le hsum1
  have hmid := hstrict.2 hpA hqA hpq hhalf hhalf hsum1
  have hm_le : F ((1 / 2 : ℝ) • p + (1 / 2 : ℝ) • q) ≤ F p := hp _ hm_mem
  have hp_le_q : F p ≤ F q := hq p hpA
  simp only [smul_eq_mul] at hmid
  linarith

end AffineSliceGeneral

/-! ## §2 Single Ideal Tetrahedron Volume on `tetAngleAffineSlice` (`Fin 3 → ℝ`) -/

section SingleIdealSimplex

/-- Positive dihedral angle orthant in `Fin 3 → ℝ`. -/
def posAngles3 : Set (Fin 3 → ℝ) := {θ | ∀ j : Fin 3, 0 < θ j}

theorem convex_posAngles3 : Convex ℝ posAngles3 := by
  intro x hx y hy a b ha hb hab j
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases ha.lt_or_eq with ha_pos | ha0
  · exact add_pos_of_pos_of_nonneg (mul_pos ha_pos (hx j)) (mul_nonneg hb (hy j).le)
  · have hb1 : b = 1 := by linarith
    rw [← ha0, hb1, zero_mul, one_mul, zero_add]
    exact hy j

/-- Linear angle-sum functional `θ ↦ θ 0 + θ 1 + θ 2` on `Fin 3 → ℝ`. -/
def angleSum3LinearMap : (Fin 3 → ℝ) →ₗ[ℝ] ℝ where
  toFun θ := θ 0 + θ 1 + θ 2
  map_add' x y := by simp only [Pi.add_apply]; ring
  map_smul' c x := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- Regular ideal tetrahedron dihedral angle vector `(π/3, π/3, π/3)`. -/
noncomputable def regTetAngles : Fin 3 → ℝ := fun _ => Real.pi / 3

/-- Affine hyperplane `θ 0 + θ 1 + θ 2 = π` in `Fin 3 → ℝ` as a Mathlib `AffineSubspace`. -/
noncomputable def tetAngleAffineSlice : AffineSubspace ℝ (Fin 3 → ℝ) :=
  AffineSubspace.mk' regTetAngles (LinearMap.ker angleSum3LinearMap)

/-- Milnor–Lobachevsky volume `Λ(θ₀) + Λ(θ₁) + Λ(θ₂)` on `Fin 3 → ℝ`. -/
noncomputable def idealSimplexVolume (θ : Fin 3 → ℝ) : ℝ :=
  BlochWignerLobachevsky.Lob (θ 0) + BlochWignerLobachevsky.Lob (θ 1) + BlochWignerLobachevsky.Lob (θ 2)

/-- Helper: a nonzero zero-sum vector in `Fin 3 → ℝ` cannot vanish in both coordinates `0` and `1`. -/
theorem not_both_zero_of_sum_zero_ne_zero {v : Fin 3 → ℝ}
    (hsum : v 0 + v 1 + v 2 = 0) (hne : v ≠ 0) :
    ¬ (v 0 = 0 ∧ v 1 = 0) := by
  rintro ⟨h0, h1⟩
  have h2 : v 2 = 0 := by linarith
  apply hne
  ext j
  fin_cases j
  · exact h0
  · exact h1
  · exact h2

/-- Segment membership in `tetLineDomain` along any segment in `posAngles3`. -/
theorem mem_tetLineDomain_of_posAngles3 {θ v : Fin 3 → ℝ}
    (hθ : θ ∈ posAngles3) (hθv : θ + v ∈ posAngles3) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    t ∈ tetLineDomain (θ 0) (θ 1) (θ 2) (v 0) (v 1) (v 2) := by
  have pos_seg : ∀ j : Fin 3, 0 < θ j + t * v j := by
    intro j
    have h1 : 0 < θ j := hθ j
    have h2 : 0 < θ j + v j := hθv j
    have heq : θ j + t * v j = (1 - t) * θ j + t * (θ j + v j) := by ring
    rw [heq]
    rcases eq_or_lt_of_le ht.2 with rfl | ht1
    · simpa using h2
    · exact add_pos_of_pos_of_nonneg (mul_pos (by linarith) h1) (mul_nonneg ht.1 h2.le)
  exact ⟨pos_seg 0, pos_seg 1, pos_seg 2⟩

end SingleIdealSimplex

/-! ## §3 Multi-Tetrahedron Casson–Rivin Gluing Affine Slice & `4_1` (`m004`) Global Maximizer -/

section TriangulationAffineSlice

/-- Open positive-angle orthant for an `n`-tetrahedron triangulation (`Fin n → Fin 3 → ℝ`). -/
def posTriangulationAngles (n : ℕ) : Set (Fin n → Fin 3 → ℝ) :=
  {θ | ∀ (i : Fin n) (j : Fin 3), 0 < θ i j}

theorem convex_posTriangulationAngles (n : ℕ) : Convex ℝ (posTriangulationAngles n) := by
  intro x hx y hy a b ha hb hab i j
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases ha.lt_or_eq with ha_pos | ha0
  · exact add_pos_of_pos_of_nonneg (mul_pos ha_pos (hx i j)) (mul_nonneg hb (hy i j).le)
  · have hb1 : b = 1 := by linarith
    rw [← ha0, hb1, zero_mul, one_mul, zero_add]
    exact hy i j

/-- Combined linear map of per-tetrahedron angle sums and Casson–Rivin edge-gluing angle sums
for `G : GluingData n e`. -/
def gluingConstraintLinearMap {n e : ℕ} (G : GluingData n e) :
    (Fin n → Fin 3 → ℝ) →ₗ[ℝ] (Fin n → ℝ) × (Fin e → ℝ) where
  toFun θ :=
    (fun i => θ i 0 + θ i 1 + θ i 2,
     fun k => ∑ i : Fin n, ∑ j : Fin 3, (G.exp k i j : ℝ) * θ i j)
  map_add' x y := by
    ext i
    · simp only [Pi.add_apply, Prod.fst_add]; ring
    · simp only [Pi.add_apply, Prod.snd_add, mul_add, Finset.sum_add_distrib]
  map_smul' c x := by
    ext i
    · simp only [Pi.smul_apply, Prod.smul_fst, smul_eq_mul, RingHom.id_apply]; ring
    · simp only [Pi.smul_apply, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring

/-- Target right-hand side `(π, …, π; 2π, …, 2π)` of the Casson–Rivin angle equations. -/
noncomputable def gluingRhs (n e : ℕ) : (Fin n → ℝ) × (Fin e → ℝ) :=
  (fun _ => Real.pi, fun _ => 2 * Real.pi)

/-- **The Casson–Rivin Angle-Structure Affine Subspace (`gluingAngleAffineSlice G`):**
Cut out inside `Fin n → Fin 3 → ℝ` by `∀ i, θ i 0 + θ i 1 + θ i 2 = π` and
`∀ k, ∑ i, ∑ j, G.exp k i j · θ i j = 2π`. -/
noncomputable def gluingAngleAffineSlice {n e : ℕ} (G : GluingData n e) :
    AffineSubspace ℝ (Fin n → Fin 3 → ℝ) :=
  AffineSubspace.comap (gluingConstraintLinearMap G).toAffineMap
    (AffineSubspace.mk' (gluingRhs n e) ⊥)

/-- Total Casson–Rivin volume functional `∑_{i=1}^n (Λ(θ_{i,0}) + Λ(θ_{i,1}) + Λ(θ_{i,2}))`. -/
noncomputable def cassonRivinVolume {n : ℕ} (θ : Fin n → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin n, idealSimplexVolume (θ i)

/-! ### Concrete Instantiation: SnapPy `m004` (`4_1` Figure-Eight Knot, 2 Ideal Tetrahedra) -/

/-- SnapPy `m004` (`4_1` figure-eight knot complement) 2-tetrahedron, 2-edge gluing multiplicities,
matching `M004AngleStructure.GA` (`edge₁ : 2α₁ + β₁ + α₂ + 2γ₂ = 2π`,
`edge₂ : β₁ + 2γ₁ + α₂ + 2β₂ = 2π`). -/
def m004GluingData : GluingData 2 2 where
  exp := ![![![2, 1, 0], ![1, 0, 2]], ![![0, 1, 2], ![1, 2, 0]]]

/-- Regular 2-tetrahedron ideal angle structure `θ_{i,j} = π / 3` for `m004`. -/
noncomputable def m004RegAngles : Fin 2 → Fin 3 → ℝ := fun _ _ => Real.pi / 3

end TriangulationAffineSlice

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
