/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod
import QOU.Core.PL.LinkPositions
import QOU.Core.PL.PlaneCollinear

/-!
# Regular projections and general position, over an ordered ring

The vertical projection `pr : 𝕜³ → 𝕜²`, `x ↦ (x 0, x 1)`, for an ordered commutative ring `𝕜`.

* `eq_of_pr_eq_of_mem_segment`, `pr_mem_segment`: `pr` on a segment.
* `lineForm w`: the linear form `z ↦ det (w, pr z)`, nonzero when `w ≠ 0`.
* `PolygonalLink.IsRegularProj`: every point of the plane has at most two preimages on the link,
  and a vertex is the only point of the link over its image (Reidemeister; Burde and Zieschang,
  *Knots*, 1.12).
* `Shape.GenPos W S`: the vertices in the slots `S` have distinct images, no three collinear, and
  no three edges over a common point.
* `Shape.GenPos.isRegularProj`: **general position of all vertices gives a regular projection.**
* `Shape.GenPos.pe_inter_unique`, `Shape.GenPos.incident`: two edges cross at most once, and a
  vertex over an edge is one of its endpoints.

Ring arithmetic and the order only. That a link can be moved into general position uses Lebesgue
measure on `ℝ³` and stays in `QOU.Transcendental.BraidKnotOctonion.PLRegularProjection`, from
which these statements were extracted and generalised by the per-theorem transcendental strangler
(bean `qou-tnz4`). Names and namespaces are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

section Linear

variable {𝕜 : Type*} [CommRing 𝕜]

/-- **The vertical projection** `𝕜³ → 𝕜²`, `x ↦ (x 0, x 1)`. -/
noncomputable def pr : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜 × 𝕜 := (LinearMap.proj 0).prod (LinearMap.proj 1)

@[simp] lemma pr_apply (x : Fin 3 → 𝕜) : pr x = (x 0, x 1) := rfl

/-- The linear form `z ↦ det (w, pr z)`. -/
noncomputable def lineForm (w : 𝕜 × 𝕜) : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜 :=
  w.1 • LinearMap.proj 1 - w.2 • LinearMap.proj 0

lemma lineForm_apply (w : 𝕜 × 𝕜) (z : Fin 3 → 𝕜) : lineForm w z = det2 w (pr z) := by
  simp [lineForm, det2]

lemma lineForm_ne_zero {w : 𝕜 × 𝕜} (hw : w ≠ 0) : lineForm w ≠ 0 := by
  intro h
  apply hw
  have h0 := LinearMap.congr_fun h (Pi.single 0 1)
  have h1 := LinearMap.congr_fun h (Pi.single 1 1)
  simp [lineForm] at h0 h1
  exact Prod.ext h1 h0

end Linear

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- `pr` is injective on a segment whose endpoints have different images. -/
lemma eq_of_pr_eq_of_mem_segment {p q x y : Fin 3 → 𝕜} (hpq : pr p ≠ pr q)
    (hx : x ∈ segment 𝕜 p q) (hy : y ∈ segment 𝕜 p q) (h : pr x = pr y) : x = y := by
  obtain ⟨a, b, -, -, hab, rfl⟩ := hx
  obtain ⟨a', b', -, -, hab', rfl⟩ := hy
  obtain rfl : a = 1 - b := by linarith
  obtain rfl : a' = 1 - b' := by linarith
  have hb : b = b' := by
    by_contra hb
    apply hpq
    have hb' : b - b' ≠ 0 := sub_ne_zero.mpr hb
    simp only [map_add, map_smul, pr_apply, Prod.mk.injEq] at h ⊢
    simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq] at h
    constructor
    · have := (mul_eq_zero.mp (show (b - b') * (q 0 - p 0) = 0 by linear_combination h.1)).resolve_left hb'
      linarith
    · have := (mul_eq_zero.mp (show (b - b') * (q 1 - p 1) = 0 by linear_combination h.2)).resolve_left hb'
      linarith
  rw [hb]

omit [IsStrictOrderedRing 𝕜] in
lemma pr_mem_segment {p q x : Fin 3 → 𝕜} (hx : x ∈ segment 𝕜 p q) :
    pr x ∈ segment 𝕜 (pr p) (pr q) := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hx
  exact ⟨a, b, ha, hb, hab, by simp only [map_add, map_smul]⟩

/-- **A regular projection** (Reidemeister; Burde–Zieschang 1.12) for the vertical projection
`pr`: every point of the plane has at most two preimages on the link, and a vertex is the only
point of the link over its image. -/
def PolygonalLink.IsRegularProj (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Prop :=
  (∀ x ∈ L.carrier, ∀ y ∈ L.carrier, ∀ z ∈ L.carrier, pr x = pr y → pr x = pr z →
      x = y ∨ x = z ∨ y = z) ∧
    ∀ i (j : Fin ((L.comp i).n + 1)), ∀ x ∈ L.carrier, pr x = pr ((L.comp i).v j) →
      x = (L.comp i).v j

namespace Shape

variable {σ : Shape}

/-- The image in the plane of the edge in slot `e`. -/
def pe (W : σ.Slot → Fin 3 → 𝕜) (e : σ.Slot) : Set (𝕜 × 𝕜) :=
  segment 𝕜 (pr (W e)) (pr (W (nx e)))

omit [IsStrictOrderedRing 𝕜] in
lemma pr_mem_pe {W : σ.Slot → Fin 3 → 𝕜} {e : σ.Slot} {x : Fin 3 → 𝕜}
    (hx : x ∈ edgeW 𝕜 W e) : pr x ∈ pe W e :=
  pr_mem_segment hx

/-- **General position of the vertices in `S`**: distinct images, no three images collinear,
and no three edges with all endpoints in `S` whose images share a point. -/
structure GenPos (W : σ.Slot → Fin 3 → 𝕜) (S : Set σ.Slot) : Prop where
  inj : ∀ t ∈ S, ∀ u ∈ S, t ≠ u → pr (W t) ≠ pr (W u)
  noncoll : ∀ t ∈ S, ∀ u ∈ S, ∀ v ∈ S, t ≠ u → t ≠ v → u ≠ v →
    ¬ Coll (pr (W t)) (pr (W u)) (pr (W v))
  notriple : ∀ e f g : σ.Slot, e ∈ S → nx e ∈ S → f ∈ S → nx f ∈ S → g ∈ S → nx g ∈ S →
    e ≠ f → e ≠ g → f ≠ g → ∀ y, y ∈ pe W e → y ∈ pe W f → y ∈ pe W g → False

omit [IsStrictOrderedRing 𝕜] in
lemma genPos_empty (W : σ.Slot → Fin 3 → 𝕜) : GenPos W ∅ :=
  ⟨by simp, by simp, by simp⟩

variable {W : σ.Slot → Fin 3 → 𝕜}

/-- **General position of all vertices gives a regular projection.** -/
theorem GenPos.isRegularProj (hW : Simple 𝕜 W) (hG : GenPos W univ) :
    (link 𝕜 W hW).IsRegularProj := by
  have hedge : ∀ e, pr (W e) ≠ pr (W (nx e)) := fun e =>
    hG.inj e trivial (nx e) trivial (nx_ne e).symm
  refine ⟨fun x hx y hy z hz hxy hxz => ?_, fun i j x hx hxv => ?_⟩
  · rw [link_carrier] at hx hy hz
    obtain ⟨e, hxe⟩ := mem_iUnion.mp hx
    obtain ⟨f, hyf⟩ := mem_iUnion.mp hy
    obtain ⟨g, hzg⟩ := mem_iUnion.mp hz
    by_cases hef : e = f
    · rw [← hef] at hyf
      exact Or.inl (eq_of_pr_eq_of_mem_segment (hedge e) hxe hyf hxy)
    by_cases heg : e = g
    · rw [← heg] at hzg
      exact Or.inr (Or.inl (eq_of_pr_eq_of_mem_segment (hedge e) hxe hzg hxz))
    by_cases hfg : f = g
    · rw [← hfg] at hzg
      exact Or.inr (Or.inr (eq_of_pr_eq_of_mem_segment (hedge f) hyf hzg (hxy.symm.trans hxz)))
    exact (hG.notriple e f g trivial trivial trivial trivial trivial trivial hef heg hfg (pr x)
      (pr_mem_pe hxe) (hxy ▸ pr_mem_pe hyf) (hxz ▸ pr_mem_pe hzg)).elim
  · show x = W ⟨i, j⟩
    have hxv' : pr x = pr (W ⟨i, j⟩) := hxv
    rw [link_carrier] at hx
    obtain ⟨e, hxe⟩ := mem_iUnion.mp hx
    by_cases h1 : (⟨i, j⟩ : σ.Slot) = e
    · exact eq_of_pr_eq_of_mem_segment (hedge e) hxe
        (by rw [h1]; exact left_mem_edgeW e) hxv'
    by_cases h2 : (⟨i, j⟩ : σ.Slot) = nx e
    · exact eq_of_pr_eq_of_mem_segment (hedge e) hxe
        (by rw [h2]; exact right_mem_edgeW e) hxv'
    exfalso
    have hc := coll_of_mem_segment (pr_mem_pe hxe)
    rw [hxv'] at hc
    exact hG.noncoll e trivial (nx e) trivial ⟨i, j⟩ trivial (nx_ne e).symm (Ne.symm h1)
      (Ne.symm h2) hc

variable {S : Set σ.Slot}

/-- In general position, the images of two distinct edges meet in at most one point. -/
lemma GenPos.pe_inter_unique (hG : GenPos W S) {e f : σ.Slot} (he : e ∈ S) (hne : nx e ∈ S)
    (hf : f ∈ S) (hnf : nx f ∈ S) (hef : e ≠ f) {y y' : 𝕜 × 𝕜} (hy : y ∈ pe W e)
    (hyf : y ∈ pe W f) (hy' : y' ∈ pe W e) (hyf' : y' ∈ pe W f) : y = y' := by
  by_contra hne'
  obtain ⟨h3, h4⟩ := coll_of_two_mem hne' hy hyf hy' hyf'
  by_cases h1 : f = nx e
  · refine hG.noncoll e he (nx e) hne (nx f) hnf (nx_ne e).symm ?_ ?_ h4
    · rw [h1]; exact (nx_nx_ne e).symm
    · exact fun h => hef (nx_injective h)
  · exact hG.noncoll e he (nx e) hne f hf (nx_ne e).symm hef (Ne.symm h1) h3

/-- In general position, a vertex of `S` whose image is on the image of an edge is one of the
edge's endpoints. -/
lemma GenPos.incident (hG : GenPos W S) {e x : σ.Slot} (he : e ∈ S) (hne : nx e ∈ S)
    (hx : x ∈ S) (h : pr (W x) ∈ pe W e) : x = e ∨ x = nx e := by
  by_contra hc
  push_neg at hc
  exact hG.noncoll e he (nx e) hne x hx (nx_ne e).symm (Ne.symm hc.1) (Ne.symm hc.2)
    (coll_of_mem_segment h)

end Shape

end QOU.MathlibExt.PL
