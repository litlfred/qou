/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.PLOn
import BraidKnotOctonion.Topology.PL.Schoenflies.PolytopeCut
import Mathlib.Analysis.Convex.Segment

set_option autoImplicit false

/-!
# Piecewise-linear maps on polytopes: images, bounds, and the intermediate value theorem

Over any strict ordered field, without completeness:

* `IsPLOn.exists_polytopes` — a piecewise-linear map on a polytope is affine on each of finitely
  many polytopes that cover it, so its image is a finite union of polytopes.
* `IsPLOn.exists_bound` — a scalar piecewise-linear function is bounded on a polytope.
* `IsPLOn.lt_of_ne` — a piecewise-linear function on `[0, 1]` that starts below a value and never
  takes this value ends below it. The pieces are finitely many closed intervals, so the last point
  of the pieces below the value and the first point of the pieces above it would leave a gap.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

/-- A polyhedron cuts a polytope in a polytope. -/
lemma IsPolyhedron.exists_polytope [DecidableEq E] {K : Set E} (hK : IsPolyhedron 𝕜 K)
    (V : Finset E) : ∃ W : Finset E, convexHull 𝕜 (V : Set E) ∩ K = convexHull 𝕜 (W : Set E) := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  obtain ⟨W, hW⟩ := exists_finset_convexHull_inter Finset.univ V
    fun i => AffineMap.const 𝕜 E (r i) - (φ i).toAffineMap
  refine ⟨W, ?_⟩
  rw [← hW]
  ext x
  simp

namespace IsPLOn

/-- A piecewise-linear map on a polytope is affine on finitely many polytopes that cover it. -/
theorem exists_polytopes [DecidableEq E] {f : E → F} {V : Finset E}
    (hf : IsPLOn 𝕜 f (convexHull 𝕜 (V : Set E))) :
    ∃ (ι : Type) (_ : Fintype ι) (W : ι → Finset E) (A : ι → E →ᵃ[𝕜] F),
      (⋃ i, convexHull 𝕜 (W i : Set E)) = convexHull 𝕜 (V : Set E) ∧
        ∀ i, EqOn f (A i) (convexHull 𝕜 (W i : Set E)) := by
  obtain ⟨ι, _, K, A, hK, hKu, hA⟩ := hf
  choose W hW using fun i => (hK i).exists_polytope V
  refine ⟨ι, inferInstance, W, A, ?_, fun i => (hA i).mono ?_⟩
  · simp_rw [← hW, ← inter_iUnion, hKu, inter_self]
  · rw [← hW]; exact inter_subset_right

/-- The image of a polytope under a piecewise-linear map is a finite union of polytopes. -/
theorem exists_image_eq [DecidableEq E] [DecidableEq F] {f : E → F} {V : Finset E}
    (hf : IsPLOn 𝕜 f (convexHull 𝕜 (V : Set E))) :
    ∃ X : Finset (Finset F), f '' convexHull 𝕜 (V : Set E) = ⋃ W ∈ X, convexHull 𝕜 (W : Set F) := by
  obtain ⟨ι, _, W, A, hW, hA⟩ := hf.exists_polytopes
  refine ⟨Finset.univ.image fun i => (W i).image (A i), ?_⟩
  rw [← hW, image_iUnion]
  simp only [Finset.mem_image, Finset.mem_univ, true_and, iUnion_exists, iUnion_iUnion_eq',
    Finset.coe_image]
  refine iUnion_congr fun i => ?_
  rw [(hA i).image_eq, AffineMap.image_convexHull]

/-- A scalar piecewise-linear function is bounded above on a polytope. -/
theorem exists_bound [DecidableEq E] {f : E → 𝕜} {V : Finset E}
    (hf : IsPLOn 𝕜 f (convexHull 𝕜 (V : Set E))) :
    ∃ M, ∀ x ∈ convexHull 𝕜 (V : Set E), f x ≤ M := by
  obtain ⟨X, hX⟩ := hf.exists_image_eq
  have h : ∀ W ∈ X, ∀ y ∈ convexHull 𝕜 (W : Set 𝕜), y ≤ ∑ v ∈ X.biUnion id, |v| := by
    intro W hW y hy
    refine convexHull_min (t := Iic _) (fun v hv => ?_) (convex_Iic _) hy
    exact (le_abs_self v).trans (Finset.single_le_sum (f := fun v : 𝕜 => |v|)
      (fun _ _ => abs_nonneg _) (Finset.mem_biUnion.mpr ⟨W, hW, hv⟩))
  refine ⟨∑ v ∈ X.biUnion id, |v|, fun x hx => ?_⟩
  obtain ⟨W, hW, hy⟩ := mem_iUnion₂.mp (hX.subset (mem_image_of_mem f hx))
  exact h W hW _ hy

/-- **Intermediate value theorem** for piecewise-linear functions on `[0, 1]`. -/
theorem lt_of_ne {g : 𝕜 → 𝕜} {c : 𝕜} (hg : IsPLOn 𝕜 g (Icc 0 1)) (h0 : g 0 < c)
    (hne : ∀ t ∈ Icc (0 : 𝕜) 1, g t ≠ c) : g 1 < c := by
  have hI : convexHull 𝕜 (({0, 1} : Finset 𝕜) : Set 𝕜) = Icc 0 1 := by
    rw [Finset.coe_insert, Finset.coe_singleton, convexHull_pair, segment_eq_Icc zero_le_one]
  rw [← hI] at hg
  obtain ⟨ι, _, W, A, hW, hA⟩ := hg.exists_polytopes
  rw [hI] at hW
  -- on one piece `g` stays on one side of `c`
  have side : ∀ i, ∀ x ∈ convexHull 𝕜 (W i : Set 𝕜), ∀ y ∈ convexHull 𝕜 (W i : Set 𝕜),
      g x < c → g y < c := by
    intro i x hx y hy hxc
    by_contra hyc
    have hconv : Convex 𝕜 (A i '' convexHull 𝕜 (W i : Set 𝕜)) :=
      (convex_convexHull 𝕜 _).affine_image (A i)
    have hcmem : c ∈ Icc (A i x) (A i y) :=
      ⟨by rw [← hA i hx]; exact hxc.le, by rw [← hA i hy]; exact not_lt.mp hyc⟩
    obtain ⟨z, hz, hzc⟩ := hconv.ordConnected.out (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
      hcmem
    exact hne z (hW ▸ mem_iUnion_of_mem i hz) (by rw [hA i hz, hzc])
  by_contra h1
  have hcov : ∀ t ∈ Icc (0 : 𝕜) 1, ∃ i, t ∈ convexHull 𝕜 (W i : Set 𝕜) := fun t ht =>
    mem_iUnion.mp (hW.symm.subset ht)
  have hsub : ∀ i, ∀ t ∈ convexHull 𝕜 (W i : Set 𝕜), t ∈ Icc (0 : 𝕜) 1 := fun i t ht =>
    hW.subset (mem_iUnion_of_mem i ht)
  -- all the vertices of the pieces
  set S : Finset 𝕜 := Finset.univ.biUnion W with hS
  have hSmem : ∀ {i v}, v ∈ W i → v ∈ S := fun hv => Finset.mem_biUnion.mpr ⟨_, Finset.mem_univ _, hv⟩
  have hSpiece : ∀ {v}, v ∈ S → ∃ i, v ∈ convexHull 𝕜 (W i : Set 𝕜) := fun hv => by
    obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.mp hv
    exact ⟨i, subset_convexHull 𝕜 _ hi⟩
  -- every point of a piece lies between two vertices of the piece
  have hbetween : ∀ i, ∀ t ∈ convexHull 𝕜 (W i : Set 𝕜), (∃ v ∈ W i, v ≤ t) ∧ ∃ v ∈ W i, t ≤ v := by
    intro i t ht
    constructor
    · by_contra hcon
      push_neg at hcon
      exact lt_irrefl t (convexHull_min (t := Ioi t) (fun v hv => hcon v hv) (convex_Ioi t) ht)
    · by_contra hcon
      push_neg at hcon
      exact lt_irrefl t (convexHull_min (t := Iio t) (fun v hv => hcon v hv) (convex_Iio t) ht)
  -- the last vertex at which `g` is below `c`
  obtain ⟨i₀, hi₀⟩ := hcov 0 (left_mem_Icc.mpr zero_le_one)
  obtain ⟨v₀, hv₀, -⟩ := (hbetween i₀ 0 hi₀).2
  have hlow : (S.filter fun v => g v < c).Nonempty := ⟨v₀, Finset.mem_filter.mpr
    ⟨hSmem hv₀, side i₀ 0 hi₀ v₀ (subset_convexHull 𝕜 _ hv₀) h0⟩⟩
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image _ id hlow
  obtain ⟨hmS, hmc⟩ := Finset.mem_filter.mp hm
  obtain ⟨i₁, hi₁⟩ := hSpiece hmS
  have hmI := hsub i₁ m hi₁
  have hm1 : m < 1 := lt_of_le_of_ne hmI.2 fun h => h1 (h ▸ hmc)
  -- beyond `m` the function is above `c`
  have hhigh : ∀ t ∈ Icc (0 : 𝕜) 1, m < t → ¬ g t < c := by
    intro t ht hmt htc
    obtain ⟨i, hi⟩ := hcov t ht
    obtain ⟨v, hv, htv⟩ := (hbetween i t hi).2
    have := hmax v (Finset.mem_filter.mpr
      ⟨hSmem hv, side i t hi v (subset_convexHull 𝕜 _ hv) htc⟩)
    exact absurd (hmt.trans_le htv) (not_lt.mpr this)
  -- a vertex beyond `m` before every point beyond `m`
  have hfirst : ∀ t ∈ Icc (0 : 𝕜) 1, m < t → ∃ v ∈ S, m < v ∧ v ≤ t := by
    intro t ht hmt
    obtain ⟨i, hi⟩ := hcov t ht
    obtain ⟨v, hv, hvt⟩ := (hbetween i t hi).1
    refine ⟨v, hSmem hv, ?_, hvt⟩
    by_contra hvm
    have hmi : m ∈ convexHull 𝕜 (W i : Set 𝕜) :=
      (convex_convexHull 𝕜 _).ordConnected.out (subset_convexHull 𝕜 _ hv) hi ⟨not_lt.mp hvm, hmt.le⟩
    exact hhigh t ht hmt (side i m hmi t hi hmc)
  obtain ⟨v₁, hv₁, hmv₁, hv₁1⟩ := hfirst 1 (right_mem_Icc.mpr zero_le_one) hm1
  obtain ⟨a, ha, hmin⟩ := Finset.exists_min_image (S.filter fun v => m < v) id
    ⟨v₁, Finset.mem_filter.mpr ⟨hv₁, hmv₁⟩⟩
  have hma := (Finset.mem_filter.mp ha).2
  have ha1 : a ≤ 1 := (hmin v₁ (Finset.mem_filter.mpr ⟨hv₁, hmv₁⟩)).trans hv₁1
  obtain ⟨v, hv, hmv, hvt⟩ := hfirst ((m + a) / 2) ⟨by linarith [hmI.1], by linarith⟩ (by linarith)
  have := hmin v (Finset.mem_filter.mpr ⟨hv, hmv⟩)
  simp only [id] at this
  linarith

end IsPLOn

end QOU.MathlibExt.PL
