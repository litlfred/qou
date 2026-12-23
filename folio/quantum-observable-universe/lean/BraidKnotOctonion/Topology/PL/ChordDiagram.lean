/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PolygonParam
import BraidKnotOctonion.Topology.PL.LinkMap
import BraidKnotOctonion.Topology.PL.CurveSample
import QOU.Core.PL.CrossingNumber

/-!
# The diagram of a knot polygon seen through a linear map

Let `P` be a simple polygon in `𝕜³` over an ordered commutative ring with a floor, `A` an injective
linear map, and `h` a linear functional that is nonzero on every nonzero vector that `pr ∘ A` kills
(for a shear making a direction `v` vertical, `h` is the third coordinate). Suppose that, through
`pr ∘ A`,

* (vertices) no point of `P` other than a vertex lies over that vertex, and
* (triples) no three distinct points of `P` lie over one point.

Then the image knot is a regular projection, and its double points are in bijection with the
**chords**: the pairs `(s, t)` of parameters in one period with `pr (A (P.param s)) =
pr (A (P.param t))` and `h (P.param s) < h (P.param t)` (`chordDiagram`). Every chord joins
interior points of two distinct edges.

Ring arithmetic, the order and the floor only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [FloorRing 𝕜]

/-- The chords of `P` through `pr ∘ A`, oriented by `h`. -/
def chords (P : Polygon 𝕜 (Fin 3 → 𝕜)) (A : (Fin 3 → 𝕜) →ₗ[𝕜] (Fin 3 → 𝕜))
    (h : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜) : Set (𝕜 × 𝕜) :=
  {q | q.1 ∈ Ico (0 : 𝕜) ((P.n + 1 : ℕ) : 𝕜) ∧ q.2 ∈ Ico (0 : 𝕜) ((P.n + 1 : ℕ) : 𝕜) ∧
    pr (A (P.param q.1)) = pr (A (P.param q.2)) ∧ h (P.param q.1) < h (P.param q.2)}

/-- **The diagram of a knot polygon through a linear map is regular, with one double point for
each chord.** -/
theorem chordDiagram {P : Polygon 𝕜 (Fin 3 → 𝕜)} (hP : P.IsSimple)
    {A : (Fin 3 → 𝕜) →ₗ[𝕜] (Fin 3 → 𝕜)} (hA : Function.Injective A)
    {h : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜} (h0 : ∀ a, pr (A a) = 0 → h a = 0 → a = 0)
    (hvert : ∀ k, ∀ y ∈ P.carrier, pr (A y) = pr (A (P.v k)) → y = P.v k)
    (htrip : ∀ x ∈ P.carrier, ∀ y ∈ P.carrier, ∀ z ∈ P.carrier,
      pr (A x) = pr (A y) → pr (A x) = pr (A z) → x = y ∨ x = z ∨ y = z) :
    ((knotOf P hP).map A hA).IsRegularProj ∧
      ((knotOf P hP).map A hA).doublePoints =
        (fun q : 𝕜 × 𝕜 => pr (A (P.param q.1))) '' chords P A h ∧
      InjOn (fun q : 𝕜 × 𝕜 => pr (A (P.param q.1))) (chords P A h) ∧
      ∀ q ∈ chords P A h, Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧ P.idx q.1 ≠ P.idx q.2 := by
  have hcar : ((knotOf P hP).map A hA).carrier = A '' P.carrier := by
    rw [PolygonalLink.carrier_map, knotOf_carrier]
  have hpr : ∀ x y, pr (A x) = pr (A y) ↔ pr (A (y - x)) = 0 := fun x y => by
    rw [map_sub, map_sub, sub_eq_zero, eq_comm]
  -- a chord is not at a vertex and not inside one edge
  have hint : ∀ q ∈ chords P A h, Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧ P.idx q.1 ≠ P.idx q.2 := by
    rintro ⟨s, t⟩ ⟨hs, ht, he, hlt⟩
    have hne : P.param s ≠ P.param t := fun e => (ne_of_lt hlt) (by rw [e])
    refine ⟨fun hf => ?_, fun hf => ?_, fun hi => ?_⟩
    · have hv : P.param s = P.v (P.idx s) := by simp [Polygon.param, hf]
      exact hne (hv.trans (hvert _ _ (P.param_mem_carrier t) (by rw [← hv, he])).symm)
    · have hv : P.param t = P.v (P.idx t) := by simp [Polygon.param, hf]
      exact hne (hvert _ _ (P.param_mem_carrier s) (by rw [← hv, he]) |>.trans hv.symm)
    · -- inside one edge, the chord is a multiple of the edge
      have hd : P.param t - P.param s =
          (Int.fract t - Int.fract s) • (P.v (P.next (P.idx s)) - P.v (P.idx s)) := by
        simp only [Polygon.param, ← hi, sub_smul]; abel
      have hft : Int.fract t - Int.fract s ≠ 0 := fun e => hne (by
        have := hd; rw [e, zero_smul, sub_eq_zero] at this; exact this.symm)
      have hz : pr (A (P.v (P.next (P.idx s)) - P.v (P.idx s))) = 0 := by
        have := (hpr _ _).mp he
        rw [hd, map_smul, map_smul, smul_eq_zero] at this
        exact this.resolve_left hft
      exact P.next_ne _ (hP.1 (hvert _ _ (P.vertex_mem_carrier _) ((hpr _ _).mpr hz).symm))
  refine ⟨⟨?_, ?_⟩, ?_, ?_, hint⟩
  · rw [hcar]
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ hxy hxz
    rcases htrip x hx y hy z hz hxy hxz with e | e | e <;> simp [e]
  · intro i j x hx hxv
    rw [hcar] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact congrArg A (hvert j y hy hxv)
  · ext y
    constructor
    · rintro ⟨x, hx, x', hx', hne, rfl, hxx'⟩
      rw [hcar] at hx hx'
      obtain ⟨x, hx, rfl⟩ := hx
      obtain ⟨x', hx', rfl⟩ := hx'
      have hne' : x ≠ x' := fun e => hne (by rw [e])
      obtain ⟨s, hs, rfl⟩ := P.carrier_subset_param_image hx
      obtain ⟨t, ht, rfl⟩ := P.carrier_subset_param_image hx'
      have hh : h (P.param s) ≠ h (P.param t) := fun e => hne' (by
        have := h0 (P.param t - P.param s) ((hpr _ _).mp hxx'.symm) (by rw [map_sub, e, sub_self])
        exact (sub_eq_zero.mp this).symm)
      rcases lt_or_gt_of_ne hh with hlt | hlt
      · exact ⟨(s, t), ⟨hs, ht, hxx'.symm, hlt⟩, rfl⟩
      · exact ⟨(t, s), ⟨ht, hs, hxx', hlt⟩, hxx'⟩
    · rintro ⟨⟨s, t⟩, ⟨hs, ht, he, hlt⟩, rfl⟩
      refine ⟨A (P.param s), ?_, A (P.param t), ?_, fun e => ?_, rfl, he.symm⟩
      · rw [hcar]; exact mem_image_of_mem _ (P.param_mem_carrier s)
      · rw [hcar]; exact mem_image_of_mem _ (P.param_mem_carrier t)
      · exact (ne_of_lt hlt) (by rw [hA e])
  · rintro ⟨s, t⟩ ⟨hs, ht, he, hlt⟩ ⟨s', t'⟩ ⟨hs', ht', he', hlt'⟩ hq
    have hq' : pr (A (P.param s)) = pr (A (P.param s')) := hq
    have c1 := P.param_mem_carrier s
    have c2 := P.param_mem_carrier t
    have c3 := P.param_mem_carrier s'
    have c4 := P.param_mem_carrier t'
    have hst : P.param s ≠ P.param t := fun e => (ne_of_lt hlt) (by rw [e])
    have hst' : P.param s' ≠ P.param t' := fun e => (ne_of_lt hlt') (by rw [e])
    have hss : P.param s = P.param s' := by
      by_contra hss
      have e1 : P.param t = P.param s' := by
        rcases htrip _ c1 _ c2 _ c3 he hq' with e | e | e
        · exact absurd e hst
        · exact absurd e hss
        · exact e
      have e2 : P.param t' = P.param s := by
        rcases htrip _ c1 _ c4 _ c3 (hq'.trans he') hq' with e | e | e
        · exact e.symm
        · exact absurd e hss
        · exact absurd e.symm hst'
      rw [e1] at hlt
      rw [e2] at hlt'
      exact lt_asymm hlt hlt'
    have htt : P.param t = P.param t' := by
      rcases htrip _ c1 _ c2 _ c4 he (hq'.trans he') with e | e | e
      · exact absurd e hst
      · exact absurd (hss.symm.trans e) hst'
      · exact e
    exact Prod.ext (hP.param_injOn hs hs' hss) (hP.param_injOn ht ht' htt)

end QOU.MathlibExt.PL
