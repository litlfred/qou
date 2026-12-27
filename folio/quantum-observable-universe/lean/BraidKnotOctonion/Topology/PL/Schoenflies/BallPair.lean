/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.ConeExtension
import Mathlib.Algebra.BigOperators.Pi

set_option autoImplicit false

/-!
# Piecewise-linear balls with their boundary spheres

* `stdBall 𝕜 n`, `stdSphere 𝕜 n` — the simplex `{x | -1 ≤ x i, ∑ x i ≤ 1}` in `𝕜ⁿ` and its boundary.
* `IsBallPair 𝕜 n X C` — `(X, C)` is piecewise-linearly homeomorphic to this pair: `X` is a ball
  with boundary sphere `C`. The ball `X` may lie in a space of any dimension.
* `IsBallPair.extend` — a homeomorphism between the boundary spheres of two balls extends to the
  balls.
* `exists_homeo_of_two_balls` — if two sets are each a union of two balls that meet exactly in
  their common boundary sphere, then some homeomorphism between them carries the first ball to the
  first and the second to the second. So two discs in a 2-sphere, each with a disc as complement, are
  carried to each other by a homeomorphism of the sphere.
-/

namespace QOU.MathlibExt.PL

open Set

variable (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The facets of the standard simplex: `∑ x i ≤ 1` and `-x i ≤ 1`. -/
def stdForm (n : ℕ) : Option (Fin n) → (Fin n → 𝕜) →ₗ[𝕜] 𝕜 := fun o =>
  o.elim (∑ i, LinearMap.proj i) fun i => -LinearMap.proj i

/-- The standard `n`-ball: a simplex in `𝕜ⁿ` with `0` in its interior. -/
def stdBall (n : ℕ) : Set (Fin n → 𝕜) := polySet (stdForm 𝕜 n) fun _ => 1

/-- The boundary of the standard ball. -/
def stdSphere (n : ℕ) : Set (Fin n → 𝕜) := gaugeSphere (stdForm 𝕜 n) fun _ => 1

lemma boundedBody_stdForm (n : ℕ) : BoundedBody (stdForm 𝕜 n) := by
  intro y hy
  have h1 : ∀ i, 0 ≤ y i := fun i => by simpa [stdForm] using hy (some i)
  have h2 : ∑ i, y i ≤ 0 := by simpa [stdForm] using hy none
  have h3 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => h1 i).mp
    (le_antisymm h2 (Finset.sum_nonneg fun i _ => h1 i))
  exact funext fun i => h3 i (Finset.mem_univ i)

lemma stdSphere_subset (n : ℕ) : stdSphere 𝕜 n ⊆ stdBall 𝕜 n := fun _ hy =>
  (mem_polySet_iff fun _ => one_pos).mpr (le_of_eq hy)

variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

/-- The boundary of a polyhedral body is polyhedral. -/
lemma isPLOn_id_gaugeSphere {ι : Type} [Fintype ι] {φ : ι → E →ₗ[𝕜] 𝕜} {r : ι → 𝕜}
    (hr : ∀ i, 0 < r i) : IsPLOn 𝕜 (id : E → E) (gaugeSphere φ r) := by
  refine ⟨ι, inferInstance, fun i => polySet φ r ∩ {y | -φ i y ≤ -r i}, fun _ => AffineMap.id 𝕜 E,
    fun i => isPolyhedron_polySet.inter ⟨Unit, inferInstance, fun _ => -φ i, fun _ => -r i, ?_⟩, ?_,
    fun _ _ _ => rfl⟩
  · ext y; simp
  · ext y
    simp only [mem_iUnion, mem_inter_iff, mem_setOf_eq, neg_le_neg_iff]
    constructor
    · rintro ⟨i, h1, h2⟩
      exact polyGauge_eq zero_le_one (fun k => (div_le_one (hr k)).mpr (h1 k))
        (le_antisymm ((div_le_one (hr i)).mpr (h1 i)) ((one_le_div (hr i)).mpr h2))
    · intro hy
      have h1 : polyGauge φ r y = 1 := hy
      obtain ⟨i, hi⟩ := exists_eq_polyGauge (by rw [h1]; exact one_pos : 0 < polyGauge φ r y)
      exact ⟨i, (mem_polySet_iff hr).mpr h1.le, (one_le_div (hr i)).mp (by rw [hi, h1])⟩

/-- `X` is a **piecewise-linear `n`-ball with boundary sphere `C`**. -/
def IsBallPair (n : ℕ) (X C : Set E) : Prop :=
  ∃ (f : (Fin n → 𝕜) → E) (g : E → Fin n → 𝕜),
    PLHomeoOn 𝕜 f g (stdBall 𝕜 n) X ∧ PLHomeoOn 𝕜 f g (stdSphere 𝕜 n) C

variable {𝕜}

omit [IsStrictOrderedRing 𝕜] in
/-- Membership in a polyhedral set is decidable: it is a finite list of linear inequalities. -/
lemma IsPLOn.nonempty_decidable {f : E → F} {P : Set E} (h : IsPLOn 𝕜 f P) :
    Nonempty (DecidablePred (· ∈ P)) := by
  obtain ⟨ι, _, K, -, hK, rfl, -⟩ := h
  choose M hM χ a hKeq using hK
  haveI : ∀ i, Fintype (M i) := hM
  refine ⟨fun x => decidable_of_iff (∃ i, ∀ m, χ i m x ≤ a i m) ?_⟩
  simp only [mem_iUnion]
  exact exists_congr fun i => by rw [hKeq i, mem_setOf_eq]

namespace IsBallPair

variable {n : ℕ} {X C : Set E} {X' C' : Set F}

lemma subset (h : IsBallPair 𝕜 n X C) : C ⊆ X := by
  obtain ⟨f, g, h1, h2⟩ := h
  rw [← h1.image_eq, ← h2.image_eq]
  exact image_mono (stdSphere_subset 𝕜 n)

/-- The image of a ball under a homeomorphism is a ball. -/
lemma map {u : E → F} {v : F → E} (h : IsBallPair 𝕜 n X C) (hX : PLHomeoOn 𝕜 u v X X')
    (hC : PLHomeoOn 𝕜 u v C C') : IsBallPair 𝕜 n X' C' := by
  obtain ⟨f, g, h1, h2⟩ := h
  exact ⟨_, _, h1.trans hX, h2.trans hC⟩

/-- **A homeomorphism between the boundary spheres of two balls extends to the balls.** -/
theorem extend {u : E → F} {v : F → E} (h : IsBallPair 𝕜 n X C) (h' : IsBallPair 𝕜 n X' C')
    (hu : PLHomeoOn 𝕜 u v C C') :
    ∃ (U : E → F) (V : F → E), PLHomeoOn 𝕜 U V X X' ∧ PLHomeoOn 𝕜 U V C C' ∧ EqOn U u C ∧
      EqOn V v C' := by
  obtain ⟨f, g, h1, h2⟩ := h
  obtain ⟨f', g', h1', h2'⟩ := h'
  obtain ⟨H, hH, hH', hHe, hHe', hHi⟩ := coneExtension (fun _ => one_pos) (fun _ => one_pos)
    (boundedBody_stdForm 𝕜 n) (boundedBody_stdForm 𝕜 n) ((h2.trans hu).trans h2'.symm)
  have hball : IsPLOn 𝕜 (id : (Fin n → 𝕜) → Fin n → 𝕜) (stdBall 𝕜 n) :=
    IsPLOn.affine (AffineMap.id 𝕜 _) isPolyhedron_polySet
  have hHb : PLHomeoOn 𝕜 H H.symm (stdBall 𝕜 n) (stdBall 𝕜 n) := by
    refine (PLHomeoOn.mk (P := univ) (Q := univ) hH hH' (mapsTo_univ _ _) (mapsTo_univ _ _)
      ⟨fun x _ => H.symm_apply_apply x, fun x _ => H.apply_symm_apply x⟩).restrict
      (subset_univ _) (subset_univ _) ?_ ?_ hball hball
    · exact fun x hx => hHi.subset (mem_image_of_mem H hx)
    · intro y hy
      obtain ⟨x, hx, rfl⟩ := hHi.symm.subset hy
      rw [H.symm_apply_apply]; exact hx
  have hU : EqOn (f' ∘ H ∘ g) u C := fun x hx => by
    simp only [Function.comp_apply]
    rw [hHe (h2.mapsTo_inv hx)]
    simp only [Function.comp_apply]
    rw [h2.invOn.2 hx, h2'.invOn.2 (hu.mapsTo hx)]
  have hV : EqOn (f ∘ H.symm ∘ g') v C' := fun x hx => by
    simp only [Function.comp_apply]
    rw [hHe' (h2'.mapsTo_inv hx)]
    simp only [Function.comp_apply]
    rw [h2'.invOn.2 hx, h2.invOn.2 (hu.mapsTo_inv hx)]
  exact ⟨f' ∘ H ∘ g, f ∘ H.symm ∘ g', (h1.symm.trans hHb).trans h1', hu.congr hU hV, hU, hV⟩

end IsBallPair

/-- **Two balls glued along their boundary.** Let `X` and `Y` be `n`-balls that meet exactly in the
common boundary sphere `C`, and let `X'`, `Y'`, `C'` be the same in another space. Then some
piecewise-linear homeomorphism `X ∪ Y → X' ∪ Y'` carries `X` to `X'`, `Y` to `Y'` and `C` to `C'`. -/
theorem exists_homeo_of_two_balls {n : ℕ} {X Y C : Set E} {X' Y' C' : Set F}
    (hX : IsBallPair 𝕜 n X C) (hY : IsBallPair 𝕜 n Y C) (hXY : X ∩ Y ⊆ C)
    (hX' : IsBallPair 𝕜 n X' C') (hY' : IsBallPair 𝕜 n Y' C') (hXY' : X' ∩ Y' ⊆ C') :
    ∃ (U : E → F) (V : F → E), PLHomeoOn 𝕜 U V (X ∪ Y) (X' ∪ Y') ∧ PLHomeoOn 𝕜 U V X X' ∧
      PLHomeoOn 𝕜 U V Y Y' ∧ PLHomeoOn 𝕜 U V C C' := by
  obtain ⟨u, v, h1, h2⟩ : ∃ (u : E → F) (v : F → E), PLHomeoOn 𝕜 u v X X' ∧ PLHomeoOn 𝕜 u v C C' := by
    obtain ⟨f, g, a1, a2⟩ := hX
    obtain ⟨f', g', b1, b2⟩ := hX'
    exact ⟨_, _, a1.symm.trans b1, a2.symm.trans b2⟩
  obtain ⟨u', v', h1', -, he, he'⟩ := hY.extend hY' h2
  obtain ⟨_⟩ := h1.isPL.nonempty_decidable
  obtain ⟨_⟩ := h1.isPL_inv.nonempty_decidable
  have eU : EqOn (X.piecewise u u') u X := piecewise_eqOn _ _ _
  have eV : EqOn (X'.piecewise v v') v X' := piecewise_eqOn _ _ _
  have eU' : EqOn (X.piecewise u u') u' Y := fun x hx => by
    by_cases hxX : x ∈ X
    · rw [eU hxX, he (hXY ⟨hxX, hx⟩)]
    · rw [piecewise_eq_of_notMem _ _ _ hxX]
  have eV' : EqOn (X'.piecewise v v') v' Y' := fun x hx => by
    by_cases hxX : x ∈ X'
    · rw [eV hxX, he' (hXY' ⟨hxX, hx⟩)]
    · rw [piecewise_eq_of_notMem _ _ _ hxX]
  have r1 := h1.congr eU eV
  have r2 := h1'.congr eU' eV'
  exact ⟨_, _, r1.union r2, r1, r2, h2.congr (eU.mono hX.subset) (eV.mono hX'.subset)⟩

end QOU.MathlibExt.PL
