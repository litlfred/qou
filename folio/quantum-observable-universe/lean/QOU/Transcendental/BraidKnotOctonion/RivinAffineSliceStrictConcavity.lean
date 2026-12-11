/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex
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

/-- **Strict Global Maximum at an Affine-Slice Critical Point (`mlgp` Gap 3):**
If `F` is strictly concave on `U ∩ A` and `p ∈ U ∩ A` has zero directional derivative at `t = 0`
along every segment `t ↦ p + t • v` (`v ∈ A.direction`, `v ≠ 0`, `p + v ∈ U ∩ A`), then
`F y < F p` for every `y ∈ U ∩ A` with `y ≠ p`. -/
theorem strict_max_of_line_deriv_zero_on_affine_slice {U : Set E} {A : AffineSubspace ℝ E}
    {F : E → ℝ} (hstrict : StrictConcaveOn ℝ (U ∩ (A : Set E)) F)
    {p : E} (hp : p ∈ U ∩ (A : Set E))
    (hcrit : ∀ v ∈ A.direction, v ≠ 0 → p + v ∈ U ∩ (A : Set E) →
      HasDerivAt (fun t : ℝ => F (p + t • v)) 0 0)
    {y : E} (hy : y ∈ U ∩ (A : Set E)) (hy_ne : y ≠ p) :
    F y < F p := by
  by_contra hle
  push_neg at hle
  have hv_dir : y - p ∈ A.direction := AffineSubspace.vsub_mem_direction hy.2 hp.2
  have hv_ne : y - p ≠ 0 := sub_ne_zero.mpr hy_ne
  have hp_add : p + (y - p) ∈ U ∩ (A : Set E) := by rwa [add_sub_cancel]
  set g : ℝ → ℝ := fun t => F (p + t • (y - p))
  have hg_deriv : HasDerivAt g 0 0 := hcrit (y - p) hv_dir hv_ne hp_add
  have hg_strict : StrictConcaveOn ℝ (Icc (0 : ℝ) 1) g :=
    MathlibExt.StrictConcaveOn.restrict_segment hstrict hp hy hy_ne.symm
  have hg0 : g 0 = F p := by simp [g]
  have hg1 : g 1 = F y := by simp [g]
  have hmid_ineq : (1 / 2 : ℝ) * g 0 + (1 / 2 : ℝ) * g 1 < g (1 / 2) := by
    have h := hg_strict.2 (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
      zero_ne_one (by norm_num : (0 : ℝ) < 1 / 2) (by norm_num : (0 : ℝ) < 1 / 2)
      (by norm_num : (1 / 2 : ℝ) + 1 / 2 = 1)
    have hc : (1 / 2 : ℝ) • (0 : ℝ) + (1 / 2 : ℝ) • (1 : ℝ) = 1 / 2 := by norm_num
    rw [hc] at h
    simpa [smul_eq_mul] using h
  have hδ : 0 < g (1 / 2) - g 0 := by linarith
  obtain ⟨r, hr_pos, hr_spec⟩ :=
    Metric.tendsto_nhdsWithin_nhds.mp hg_deriv.tendsto_slope_zero_right (g (1 / 2) - g 0) hδ
  set t₀ : ℝ := min (r / 2) (1 / 4)
  have ht₀_pos : 0 < t₀ := lt_min (half_pos hr_pos) (by norm_num)
  have ht₀_lt_r : t₀ < r := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr_pos)
  have ht₀_le_qtr : t₀ ≤ 1 / 4 := min_le_right _ _
  have hslope_lt : t₀⁻¹ * (g t₀ - g 0) < g (1 / 2) - g 0 := by
    have hd := hr_spec (show t₀ ∈ Ioi (0 : ℝ) from ht₀_pos)
      (by rw [Real.dist_eq, sub_zero, abs_of_pos ht₀_pos]; exact ht₀_lt_r)
    rw [Real.dist_eq, sub_zero, zero_add, smul_eq_mul] at hd
    exact lt_of_le_of_lt (le_abs_self _) hd
  have hgt_upper : g t₀ - g 0 < t₀ * (g (1 / 2) - g 0) := by
    have hm := (mul_lt_mul_iff_of_pos_left ht₀_pos).mpr hslope_lt
    rwa [← mul_assoc, mul_inv_cancel₀ (ne_of_gt ht₀_pos), one_mul] at hm
  have hgt_lower : 2 * t₀ * (g (1 / 2) - g 0) ≤ g t₀ - g 0 := by
    have hhalf_mem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
    have ha : 0 ≤ 1 - 2 * t₀ := by linarith
    have hb : 0 ≤ 2 * t₀ := by linarith
    have hab : (1 - 2 * t₀) + 2 * t₀ = 1 := by ring
    have hcc := (hg_strict.concaveOn).2 (left_mem_Icc.mpr zero_le_one) hhalf_mem ha hb hab
    have hpt : (1 - 2 * t₀) • (0 : ℝ) + (2 * t₀) • (1 / 2 : ℝ) = t₀ := by
      simp only [smul_eq_mul]; ring
    rw [hpt] at hcc
    simp only [smul_eq_mul] at hcc
    linarith
  have hpos_prod : 0 < t₀ * (g (1 / 2) - g 0) := mul_pos ht₀_pos hδ
  linarith

/-- Corollary: an affine-slice critical point `p ∈ U ∩ A` of a strictly concave `F` is a global
maximizer (`∀ z ∈ U ∩ A, F z ≤ F p`) and the unique such maximizer on `U ∩ A`. -/
theorem critical_maximizer_unique_on_affine_slice {U : Set E} {A : AffineSubspace ℝ E}
    {F : E → ℝ} (hstrict : StrictConcaveOn ℝ (U ∩ (A : Set E)) F)
    {p : E} (hp : p ∈ U ∩ (A : Set E))
    (hcrit : ∀ v ∈ A.direction, v ≠ 0 → p + v ∈ U ∩ (A : Set E) →
      HasDerivAt (fun t : ℝ => F (p + t • v)) 0 0) :
    (∀ z ∈ U ∩ (A : Set E), F z ≤ F p) ∧
      ∀ q ∈ U ∩ (A : Set E), (∀ z ∈ U ∩ (A : Set E), F z ≤ F q) → q = p := by
  have hp_max : ∀ z ∈ U ∩ (A : Set E), F z ≤ F p := by
    intro z hz
    rcases eq_or_ne z p with rfl | hne
    · exact le_rfl
    · exact (strict_max_of_line_deriv_zero_on_affine_slice hstrict hp hcrit hz hne).le
  exact ⟨hp_max, fun q hqA hq_max =>
    unique_maximizer_on_affine_slice hstrict hqA hq_max hp hp_max⟩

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

theorem mem_tetAngleAffineSlice_iff (θ : Fin 3 → ℝ) :
    θ ∈ tetAngleAffineSlice ↔ θ 0 + θ 1 + θ 2 = Real.pi := by
  rw [tetAngleAffineSlice, AffineSubspace.mem_mk', LinearMap.mem_ker]
  unfold angleSum3LinearMap regTetAngles
  simp only [LinearMap.coe_mk, AddHom.coe_mk, vsub_eq_sub, Pi.sub_apply]
  constructor <;> intro h <;> linarith

theorem mem_tetAngleAffineSlice_direction_iff (v : Fin 3 → ℝ) :
    v ∈ tetAngleAffineSlice.direction ↔ v 0 + v 1 + v 2 = 0 := by
  rw [tetAngleAffineSlice, AffineSubspace.direction_mk', LinearMap.mem_ker]
  rfl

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

/-- **Strict Concavity of `idealSimplexVolume` on `posAngles3 ∩ tetAngleAffineSlice` (`mlgp` Gap 3):**
Proved directly via `strictConcaveOn_of_line_deriv2_neg`, `hasDerivAt_tetVolLine`, and
`deriv2_tetVolLine_neg` (`Λ'' = -cot` + `cot_quadratic_pos`). -/
theorem strictConcaveOn_idealSimplexVolume :
    StrictConcaveOn ℝ (posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)))
      idealSimplexVolume := by
  refine strictConcaveOn_of_line_deriv2_neg convex_posAngles3 tetAngleAffineSlice ?_ ?_
  · intro x hx v hv _ hxv
    have hsum : x 0 + x 1 + x 2 = Real.pi := (mem_tetAngleAffineSlice_iff x).mp hx.2
    have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
    have hfun : (fun t : ℝ => idealSimplexVolume (x + t • v)) =
        tetVolLine (x 0) (x 1) (x 2) (v 0) (v 1) (v 2) := by
      funext t
      simp [idealSimplexVolume, tetVolLine]
    rw [hfun]
    intro t ht
    exact ((hasDerivAt_tetVolLine hsum htan
      (mem_tetLineDomain_of_posAngles3 hx.1 hxv.1 ht)).continuousAt).continuousWithinAt
  · intro x hx v hv hv_ne hxv t ht
    have hsum : x 0 + x 1 + x 2 = Real.pi := (mem_tetAngleAffineSlice_iff x).mp hx.2
    have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
    have hne01 : ¬ (v 0 = 0 ∧ v 1 = 0) := not_both_zero_of_sum_zero_ne_zero htan hv_ne
    have hfun : (fun s : ℝ => idealSimplexVolume (x + s • v)) =
        tetVolLine (x 0) (x 1) (x 2) (v 0) (v 1) (v 2) := by
      funext s
      simp [idealSimplexVolume, tetVolLine]
    rw [hfun]
    exact deriv2_tetVolLine_neg hsum htan hne01
      (mem_tetLineDomain_of_posAngles3 hx.1 hxv.1 ⟨ht.1.le, ht.2.le⟩)

theorem regTetAngles_mem_slice :
    regTetAngles ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)) := by
  refine ⟨fun _ => by unfold regTetAngles; linarith [Real.pi_pos], ?_⟩
  rw [SetLike.mem_coe, mem_tetAngleAffineSlice_iff]
  unfold regTetAngles
  ring

/-- **Regular Ideal Tetrahedron `(π/3, π/3, π/3)` Strictly Maximizes `idealSimplexVolume`:**
At `regTetAngles`, all three coordinates share `Λ'(π/3) = -log(2 sin(π/3))`, so the directional
derivative along every tangent vector `v₀ + v₁ + v₂ = 0` vanishes identically. -/
theorem regular_strict_max_idealSimplexVolume {θ : Fin 3 → ℝ}
    (hθ : θ ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)))
    (hne : θ ≠ regTetAngles) :
    idealSimplexVolume θ < idealSimplexVolume regTetAngles := by
  refine strict_max_of_line_deriv_zero_on_affine_slice strictConcaveOn_idealSimplexVolume
    regTetAngles_mem_slice (fun v hv _ _ => ?_) hθ hne
  have hsum : regTetAngles 0 + regTetAngles 1 + regTetAngles 2 = Real.pi :=
    (mem_tetAngleAffineSlice_iff regTetAngles).mp regTetAngles_mem_slice.2
  have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
  have ht0 : (0 : ℝ) ∈ tetLineDomain (regTetAngles 0) (regTetAngles 1) (regTetAngles 2)
      (v 0) (v 1) (v 2) := by
    unfold tetLineDomain regTetAngles
    simp only [Set.mem_setOf_eq, zero_mul, add_zero]
    exact ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hd := hasDerivAt_tetVolLine hsum htan ht0
  have hfun : (fun t : ℝ => idealSimplexVolume (regTetAngles + t • v)) =
      tetVolLine (regTetAngles 0) (regTetAngles 1) (regTetAngles 2) (v 0) (v 1) (v 2) := by
    funext t
    simp [idealSimplexVolume, tetVolLine]
  have hzero :
      -Real.log (2 * Real.sin (regTetAngles 0 + 0 * v 0)) * v 0 +
        -Real.log (2 * Real.sin (regTetAngles 1 + 0 * v 1)) * v 1 +
        -Real.log (2 * Real.sin (regTetAngles 2 + 0 * v 2)) * v 2 = 0 := by
    simp only [regTetAngles, zero_mul, add_zero]
    linear_combination (-Real.log (2 * Real.sin (Real.pi / 3))) * htan
  rw [hfun]
  rwa [hzero] at hd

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

theorem mem_gluingAngleAffineSlice_iff {n e : ℕ} (G : GluingData n e)
    (θ : Fin n → Fin 3 → ℝ) :
    θ ∈ gluingAngleAffineSlice G ↔
      (∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi) ∧
        (∀ k : Fin e, ∑ i : Fin n, ∑ j : Fin 3, (G.exp k i j : ℝ) * θ i j = 2 * Real.pi) := by
  rw [gluingAngleAffineSlice, AffineSubspace.mem_comap, AffineSubspace.mem_mk',
    Submodule.mem_bot, vsub_eq_zero_iff_eq]
  change gluingConstraintLinearMap G θ = gluingRhs n e ↔ _
  rw [Prod.ext_iff, funext_iff, funext_iff]
  rfl

/-- Any tangent vector `v ∈ (gluingAngleAffineSlice G).direction` at a point of the slice satisfies
the homogeneous per-tetrahedron and edge equations `gluingConstraintLinearMap G v = 0`. -/
theorem gluingAngleAffineSlice_direction_equations {n e : ℕ} (G : GluingData n e)
    {x v : Fin n → Fin 3 → ℝ} (hx : x ∈ gluingAngleAffineSlice G)
    (hv : v ∈ (gluingAngleAffineSlice G).direction) :
    (∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0) ∧
      (∀ k : Fin e, ∑ i : Fin n, ∑ j : Fin 3, (G.exp k i j : ℝ) * v i j = 0) := by
  have hvx_mem : v + x ∈ gluingAngleAffineSlice G :=
    AffineSubspace.vadd_mem_of_mem_direction hv hx
  obtain ⟨hx1, hx2⟩ := (mem_gluingAngleAffineSlice_iff G x).mp hx
  obtain ⟨hvx1, hvx2⟩ := (mem_gluingAngleAffineSlice_iff G (v + x)).mp hvx_mem
  refine ⟨fun i => ?_, fun k => ?_⟩
  · have hi := hvx1 i
    simp only [Pi.add_apply] at hi
    linarith [hx1 i]
  · have hk := hvx2 k
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib] at hk
    linarith [hx2 k]

/-- Total Casson–Rivin volume functional `∑_{i=1}^n (Λ(θ_{i,0}) + Λ(θ_{i,1}) + Λ(θ_{i,2}))`. -/
noncomputable def cassonRivinVolume {n : ℕ} (θ : Fin n → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin n, idealSimplexVolume (θ i)

/-- **First Derivative of `cassonRivinVolume` Along Any Tangent Line in the Gluing Slice:** -/
theorem hasDerivAt_cassonRivinVolume_line {n : ℕ} {θ v : Fin n → Fin 3 → ℝ}
    (hsum : ∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi)
    (htan : ∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0)
    {t : ℝ} (ht : ∀ i : Fin n, t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) :
    HasDerivAt (fun s : ℝ => cassonRivinVolume (θ + s • v))
      (∑ i : Fin n,
        (-Real.log (2 * Real.sin (θ i 0 + t * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (θ i 1 + t * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (θ i 2 + t * v i 2)) * v i 2)) t := by
  have hfun : (fun s : ℝ => cassonRivinVolume (θ + s • v)) =
      ∑ i : Fin n, tetVolLine (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := by
    ext s
    simp [cassonRivinVolume, idealSimplexVolume, tetVolLine]
  rw [hfun]
  exact HasDerivAt.sum fun i _ => hasDerivAt_tetVolLine (hsum i) (htan i) (ht i)

/-- **Second Derivative of `cassonRivinVolume` Along Any Nonzero Tangent Vector is `-∑ cotQuadratic < 0`:**
Connects `RivinConcavity.hasDerivAt_neg_log_two_sin` (`Λ'' = -cot`) directly to `cot_quadratic_pos`
across all `n` coupled tetrahedra. -/
theorem deriv2_cassonRivinVolume_line_neg {n : ℕ} {θ v : Fin n → Fin 3 → ℝ}
    (hsum : ∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi)
    (htan : ∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0)
    (hv_ne : v ≠ 0) {t : ℝ}
    (ht : ∀ i : Fin n, t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) :
    deriv^[2] (fun s : ℝ => cassonRivinVolume (θ + s • v)) t < 0 := by
  have hopen_i : ∀ i : Fin n,
      IsOpen (tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) := by
    intro i
    have heq : tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) =
        (fun s : ℝ => θ i 0 + s * v i 0) ⁻¹' Ioi 0 ∩
          ((fun s : ℝ => θ i 1 + s * v i 1) ⁻¹' Ioi 0 ∩
            (fun s : ℝ => θ i 2 + s * v i 2) ⁻¹' Ioi 0) := by
      ext s; simp [tetLineDomain]
    rw [heq]
    exact (isOpen_Ioi.preimage (by fun_prop)).inter
      ((isOpen_Ioi.preimage (by fun_prop)).inter (isOpen_Ioi.preimage (by fun_prop)))
  have hnhds : (⋂ i : Fin n, tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) ∈
      nhds t :=
    (isOpen_iInter_of_finite hopen_i).mem_nhds (Set.mem_iInter.mpr ht)
  have hev : deriv (fun s : ℝ => cassonRivinVolume (θ + s • v)) =ᶠ[nhds t]
      fun s : ℝ => ∑ i : Fin n,
        (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2) := by
    filter_upwards [hnhds] with s hs
    exact (hasDerivAt_cassonRivinVolume_line hsum htan (Set.mem_iInter.mp hs)).deriv
  have hd_each : ∀ i : Fin n,
      HasDerivAt
        (fun s : ℝ =>
          -Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
          -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
          -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2)
        (-cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2)) t := by
    intro i
    obtain ⟨h1, h2, h3⟩ := ht i
    have hs_i := tetLine_sum (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) t (hsum i) (htan i)
    have b1 : θ i 0 + t * v i 0 < Real.pi := by linarith
    have b2 : θ i 1 + t * v i 1 < Real.pi := by linarith
    have b3 : θ i 2 + t * v i 2 < Real.pi := by linarith
    have i1 : HasDerivAt (fun s : ℝ => θ i 0 + s * v i 0) (v i 0) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 0)).const_add (θ i 0)
    have i2 : HasDerivAt (fun s : ℝ => θ i 1 + s * v i 1) (v i 1) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 1)).const_add (θ i 1)
    have i3 : HasDerivAt (fun s : ℝ => θ i 2 + s * v i 2) (v i 2) t := by
      simpa using ((hasDerivAt_id t).mul_const (v i 2)).const_add (θ i 2)
    have d1 := ((hasDerivAt_neg_log_two_sin h1 b1).comp t i1).mul_const (v i 0)
    have d2 := ((hasDerivAt_neg_log_two_sin h2 b2).comp t i2).mul_const (v i 1)
    have d3 := ((hasDerivAt_neg_log_two_sin h3 b3).comp t i3).mul_const (v i 2)
    have hd_raw := (d1.add d2).add d3
    have hval :
        -(Real.cos (θ i 0 + t * v i 0) / Real.sin (θ i 0 + t * v i 0)) * v i 0 * v i 0 +
        -(Real.cos (θ i 1 + t * v i 1) / Real.sin (θ i 1 + t * v i 1)) * v i 1 * v i 1 +
        -(Real.cos (θ i 2 + t * v i 2) / Real.sin (θ i 2 + t * v i 2)) * v i 2 * v i 2 =
        -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2) := by
      unfold cotQuadratic; ring
    rwa [hval] at hd_raw
  have hd2 : HasDerivAt (deriv (fun s : ℝ => cassonRivinVolume (θ + s • v)))
      (∑ i : Fin n, -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
        (v i 0) (v i 1) (v i 2)) t := by
    have hsum_d : HasDerivAt
        (fun s : ℝ => ∑ i : Fin n,
          (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
           -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
           -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2))
        (∑ i : Fin n, -cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
          (v i 0) (v i 1) (v i 2)) t := by
      have hfn_eq :
          (fun s : ℝ => ∑ i : Fin n,
            (-Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
             -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
             -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2)) =
          ∑ i : Fin n, fun s : ℝ =>
            -Real.log (2 * Real.sin (θ i 0 + s * v i 0)) * v i 0 +
            -Real.log (2 * Real.sin (θ i 1 + s * v i 1)) * v i 1 +
            -Real.log (2 * Real.sin (θ i 2 + s * v i 2)) * v i 2 := by
        ext s; simp
      rw [hfn_eq]
      exact HasDerivAt.sum fun i _ => hd_each i
    exact hsum_d.congr_of_eventuallyEq hev
  rw [Function.iterate_succ, Function.iterate_one, Function.comp_apply, hd2.deriv,
    Finset.sum_neg_distrib]
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin n, v i₀ ≠ 0 := Function.ne_iff.mp hv_ne
  have hpos_sum : 0 < ∑ i : Fin n,
      cotQuadratic (θ i 0 + t * v i 0) (θ i 1 + t * v i 1) (θ i 2 + t * v i 2)
        (v i 0) (v i 1) (v i 2) := by
    refine Finset.sum_pos' (fun i _ => ?_) ⟨i₀, Finset.mem_univ i₀, ?_⟩
    · by_cases hvi : v i = 0
      · have hv0 : v i 0 = 0 := congrFun hvi 0
        have hv1 : v i 1 = 0 := congrFun hvi 1
        have hv2 : v i 2 = 0 := congrFun hvi 2
        unfold cotQuadratic
        rw [hv0, hv1, hv2]
        norm_num
      · obtain ⟨h1, h2, h3⟩ := ht i
        have hs_i := tetLine_sum (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) t (hsum i) (htan i)
        exact (cot_quadratic_pos h1 h2 h3 hs_i (htan i)
          (not_both_zero_of_sum_zero_ne_zero (htan i) hvi)).le
    · obtain ⟨h1, h2, h3⟩ := ht i₀
      have hs_i := tetLine_sum (θ i₀ 0) (θ i₀ 1) (θ i₀ 2) (v i₀ 0) (v i₀ 1) (v i₀ 2) t
        (hsum i₀) (htan i₀)
      exact cot_quadratic_pos h1 h2 h3 hs_i (htan i₀)
        (not_both_zero_of_sum_zero_ne_zero (htan i₀) hi₀)
  linarith

/-- **Strict Concavity of Casson–Rivin Hyperbolic Volume on the Affine Gluing Slice (`mlgp` Gap 3):**
For any ideal-triangulation gluing datum `G : GluingData n e`, `cassonRivinVolume` is strictly
concave on `posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set _)`, proved directly from
`strictConcaveOn_of_line_deriv2_neg` and `deriv2_cassonRivinVolume_line_neg`. -/
theorem strictConcaveOn_triangulationAngleSlice {n e : ℕ} (G : GluingData n e) :
    StrictConcaveOn ℝ
      (posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
      cassonRivinVolume := by
  refine strictConcaveOn_of_line_deriv2_neg (convex_posTriangulationAngles n)
    (gluingAngleAffineSlice G) ?_ ?_
  · intro θ hθ v hv _ hθv t ht
    have hsum := ((mem_gluingAngleAffineSlice_iff G θ).mp hθ.2).1
    have htan := (gluingAngleAffineSlice_direction_equations G hθ.2 hv).1
    have hdom : ∀ i : Fin n,
        t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := fun i =>
      mem_tetLineDomain_of_posAngles3 (fun j => hθ.1 i j) (fun j => hθv.1 i j) ht
    exact ((hasDerivAt_cassonRivinVolume_line hsum htan hdom).continuousAt).continuousWithinAt
  · intro θ hθ v hv hv_ne hθv t ht
    have hsum := ((mem_gluingAngleAffineSlice_iff G θ).mp hθ.2).1
    have htan := (gluingAngleAffineSlice_direction_equations G hθ.2 hv).1
    have hdom : ∀ i : Fin n,
        t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := fun i =>
      mem_tetLineDomain_of_posAngles3 (fun j => hθ.1 i j) (fun j => hθv.1 i j) ⟨ht.1.le, ht.2.le⟩
    exact deriv2_cassonRivinVolume_line_neg hsum htan hv_ne hdom

/-- **Uniqueness of the Volume-Maximizing Angle Structure on `gluingAngleAffineSlice G`:** -/
theorem unique_maximizer_triangulationAngleSlice {n e : ℕ} (G : GluingData n e)
    {p q : Fin n → Fin 3 → ℝ}
    (hpG : p ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
    (hp : ∀ z ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
      cassonRivinVolume z ≤ cassonRivinVolume p)
    (hqG : q ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
    (hq : ∀ z ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
      cassonRivinVolume z ≤ cassonRivinVolume q) :
    p = q :=
  unique_maximizer_on_affine_slice (strictConcaveOn_triangulationAngleSlice G) hpG hp hqG hq

/-! ### Concrete Instantiation: SnapPy `m004` (`4_1` Figure-Eight Knot, 2 Ideal Tetrahedra) -/

/-- SnapPy `m004` (`4_1` figure-eight knot complement) 2-tetrahedron, 2-edge gluing multiplicities,
matching `M004AngleStructure.GA` (`edge₁ : 2α₁ + β₁ + α₂ + 2γ₂ = 2π`,
`edge₂ : β₁ + 2γ₁ + α₂ + 2β₂ = 2π`). -/
def m004GluingData : GluingData 2 2 where
  exp := ![![![2, 1, 0], ![1, 0, 2]], ![![0, 1, 2], ![1, 2, 0]]]

/-- Regular 2-tetrahedron ideal angle structure `θ_{i,j} = π / 3` for `m004`. -/
noncomputable def m004RegAngles : Fin 2 → Fin 3 → ℝ := fun _ _ => Real.pi / 3

theorem m004RegAngles_mem :
    m004RegAngles ∈
      posTriangulationAngles 2 ∩ (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)) := by
  refine ⟨fun _ _ => by unfold m004RegAngles; linarith [Real.pi_pos], ?_⟩
  rw [SetLike.mem_coe, mem_gluingAngleAffineSlice_iff]
  refine ⟨fun _ => by unfold m004RegAngles; ring, fun k => ?_⟩
  fin_cases k <;>
    simp [m004GluingData, m004RegAngles, Fin.sum_univ_two, Fin.sum_univ_three] <;>
    ring

/-- **The Regular Angle Structure `θ_{i,j} = π / 3` Is the Unique Strict Global Maximizer of
Casson–Rivin Volume on the `m004` (`4_1`) Gluing Affine Slice (`mlgp` Gap 3):**
Every distinct feasible angle structure `θ ≠ m004RegAngles` on the 3-dimensional `m004`
Casson–Rivin polytope has strictly smaller hyperbolic volume `cassonRivinVolume θ < 6 Λ(π/3)`. -/
theorem m004_regular_strict_global_maximizer
    {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)))
    (hne : θ ≠ m004RegAngles) :
    cassonRivinVolume θ < cassonRivinVolume m004RegAngles := by
  refine strict_max_of_line_deriv_zero_on_affine_slice
    (strictConcaveOn_triangulationAngleSlice m004GluingData) m004RegAngles_mem
    (fun v hv _ _ => ?_) hθ hne
  have hsum := ((mem_gluingAngleAffineSlice_iff m004GluingData m004RegAngles).mp
    m004RegAngles_mem.2).1
  have htan := (gluingAngleAffineSlice_direction_equations m004GluingData
    m004RegAngles_mem.2 hv).1
  have ht0 : ∀ i : Fin 2, (0 : ℝ) ∈ tetLineDomain (m004RegAngles i 0) (m004RegAngles i 1)
      (m004RegAngles i 2) (v i 0) (v i 1) (v i 2) := by
    intro i
    unfold tetLineDomain m004RegAngles
    simp only [Set.mem_setOf_eq, zero_mul, add_zero]
    exact ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hd := hasDerivAt_cassonRivinVolume_line hsum htan ht0
  have hzero :
      (∑ i : Fin 2,
        (-Real.log (2 * Real.sin (m004RegAngles i 0 + 0 * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (m004RegAngles i 1 + 0 * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (m004RegAngles i 2 + 0 * v i 2)) * v i 2)) = 0 := by
    refine Finset.sum_eq_zero fun i _ => ?_
    simp only [m004RegAngles, zero_mul, add_zero]
    linear_combination (-Real.log (2 * Real.sin (Real.pi / 3))) * (htan i)
  rwa [hzero] at hd

theorem cassonRivinVolume_m004RegAngles :
    cassonRivinVolume m004RegAngles = 6 * BlochWignerLobachevsky.Lob (Real.pi / 3) := by
  simp [cassonRivinVolume, idealSimplexVolume, m004RegAngles]
  ring

end TriangulationAffineSlice

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
