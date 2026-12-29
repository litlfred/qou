/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps

set_option autoImplicit false

/-!
# Piecewise-linear maps and homeomorphisms between polyhedral sets

`IsPLOn 𝕜 f P`: the set `P` is a finite union of polyhedra on each of which `f` is affine. Source
and target may be different spaces. `PLHomeoOn 𝕜 f g P Q`: `f` and `g` are inverse bijections
between `P` and `Q`, both piecewise linear.

Everything here is finite bookkeeping over an ordered field: composition refines the pieces by
preimages, and gluing takes the union of the pieces.
-/

namespace QOU.MathlibExt.PL

open Set

variable (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F G : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]
  [AddCommGroup G] [Module 𝕜 G]

/-- `f` is **piecewise linear on** `P`: `P` is a finite union of polyhedra, and `f` is affine on
each. -/
def IsPLOn (f : E → F) (P : Set E) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (K : ι → Set E) (A : ι → E →ᵃ[𝕜] F),
    (∀ i, IsPolyhedron 𝕜 (K i)) ∧ (⋃ i, K i) = P ∧ ∀ i, EqOn f (A i) (K i)

/-- `f` and `g` are inverse **piecewise-linear homeomorphisms** between `P` and `Q`. -/
structure PLHomeoOn (f : E → F) (g : F → E) (P : Set E) (Q : Set F) : Prop where
  isPL : IsPLOn 𝕜 f P
  isPL_inv : IsPLOn 𝕜 g Q
  mapsTo : MapsTo f P Q
  mapsTo_inv : MapsTo g Q P
  invOn : InvOn g f P Q

variable {𝕜}

namespace IsPLOn

omit [IsStrictOrderedRing 𝕜] in
lemma congr {f f' : E → F} {P : Set E} (hf : IsPLOn 𝕜 f P) (h : EqOn f' f P) :
    IsPLOn 𝕜 f' P := by
  obtain ⟨ι, _, K, A, hK, hP, hA⟩ := hf
  exact ⟨ι, inferInstance, K, A, hK, hP, fun i x hx =>
    (h (hP ▸ mem_iUnion_of_mem i hx)).trans (hA i hx)⟩

omit [IsStrictOrderedRing 𝕜] in
/-- A map that is piecewise linear on the whole space, in the sense of `IsPL`. -/
lemma univ_iff {f : E → F} : IsPLOn 𝕜 f univ ↔ IsPL 𝕜 f := Iff.rfl

omit [IsStrictOrderedRing 𝕜] in
lemma affine (A : E →ᵃ[𝕜] F) {P : Set E} (hP : IsPolyhedron 𝕜 P) : IsPLOn 𝕜 A P :=
  ⟨Unit, inferInstance, fun _ => P, fun _ => A, fun _ => hP, iUnion_const _,
    fun _ => eqOn_refl _ _⟩

omit [IsStrictOrderedRing 𝕜] in
lemma empty (f : E → F) : IsPLOn 𝕜 f ∅ :=
  ⟨Empty, inferInstance, Empty.elim, Empty.elim, fun i => i.elim, by simp, fun i => i.elim⟩

omit [IsStrictOrderedRing 𝕜] in
/-- **Gluing.** -/
lemma union {f : E → F} {P P' : Set E} (h : IsPLOn 𝕜 f P) (h' : IsPLOn 𝕜 f P') :
    IsPLOn 𝕜 f (P ∪ P') := by
  obtain ⟨ι, _, K, A, hK, rfl, hA⟩ := h
  obtain ⟨κ, _, L, B, hL, rfl, hB⟩ := h'
  refine ⟨ι ⊕ κ, inferInstance, Sum.elim K L, Sum.elim A B, ?_, by simp [iUnion_sum], ?_⟩
  · rintro (i | i)
    exacts [hK i, hL i]
  · rintro (i | i)
    exacts [hA i, hB i]

omit [IsStrictOrderedRing 𝕜] in
lemma iUnion {ι : Type} [Fintype ι] {f : E → F} {P : ι → Set E} (h : ∀ i, IsPLOn 𝕜 f (P i)) :
    IsPLOn 𝕜 f (⋃ i, P i) := by
  choose κ hκ K A hK hP hA using h
  haveI : ∀ i, Fintype (κ i) := hκ
  refine ⟨Σ i, κ i, inferInstance, fun p => K p.1 p.2, fun p => A p.1 p.2, fun p => hK p.1 p.2, ?_,
    fun p => hA p.1 p.2⟩
  rw [iUnion_sigma]
  exact iUnion_congr hP

lemma comp {g : F → G} {f : E → F} {P : Set E} {Q : Set F} (hg : IsPLOn 𝕜 g Q)
    (hf : IsPLOn 𝕜 f P) (hPQ : MapsTo f P Q) : IsPLOn 𝕜 (g ∘ f) P := by
  obtain ⟨ι, _, K, A, hK, rfl, hA⟩ := hf
  obtain ⟨κ, _, L, B, hL, rfl, hB⟩ := hg
  refine ⟨ι × κ, inferInstance, fun p => K p.1 ∩ A p.1 ⁻¹' L p.2, fun p => (B p.2).comp (A p.1),
    fun p => (hK p.1).inter ((hL p.2).preimage _), ?_, ?_⟩
  · ext x
    simp only [mem_iUnion, mem_inter_iff, mem_preimage, Prod.exists]
    constructor
    · rintro ⟨i, _, h, _⟩
      exact ⟨i, h⟩
    · rintro ⟨i, h⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hPQ (mem_iUnion_of_mem i h))
      exact ⟨i, j, h, hA i h ▸ hj⟩
  · rintro ⟨i, j⟩ x ⟨h1, h2⟩
    simp only [Function.comp_apply, AffineMap.comp_apply]
    rw [hA i h1]
    exact hB j h2

omit [IsStrictOrderedRing 𝕜] in
/-- Restriction to a polyhedron. -/
lemma inter {f : E → F} {P K' : Set E} (hf : IsPLOn 𝕜 f P) (hK' : IsPolyhedron 𝕜 K') :
    IsPLOn 𝕜 f (P ∩ K') := by
  obtain ⟨ι, _, K, A, hK, rfl, hA⟩ := hf
  exact ⟨ι, inferInstance, fun i => K i ∩ K', A, fun i => (hK i).inter hK',
    (iUnion_inter _ _).symm, fun i => (hA i).mono inter_subset_left⟩

omit [IsStrictOrderedRing 𝕜] in
/-- Restriction to another polyhedral set, given by any map that is piecewise linear on it. -/
lemma inter_set {f : E → F} {f' : E → G} {P P' : Set E} (hf : IsPLOn 𝕜 f P)
    (hf' : IsPLOn 𝕜 f' P') : IsPLOn 𝕜 f (P ∩ P') := by
  obtain ⟨ι, _, K, A, hK, rfl, -⟩ := hf'
  rw [inter_iUnion]
  exact iUnion fun i => hf.inter (hK i)

end IsPLOn

namespace PLHomeoOn

omit [IsStrictOrderedRing 𝕜] in
lemma symm {f : E → F} {g : F → E} {P : Set E} {Q : Set F} (h : PLHomeoOn 𝕜 f g P Q) :
    PLHomeoOn 𝕜 g f Q P :=
  ⟨h.isPL_inv, h.isPL, h.mapsTo_inv, h.mapsTo, h.invOn.symm⟩

lemma trans {f : E → F} {g : F → E} {f' : F → G} {g' : G → F} {P : Set E} {Q : Set F} {R : Set G}
    (h : PLHomeoOn 𝕜 f g P Q) (h' : PLHomeoOn 𝕜 f' g' Q R) :
    PLHomeoOn 𝕜 (f' ∘ f) (g ∘ g') P R where
  isPL := h'.isPL.comp h.isPL h.mapsTo
  isPL_inv := h.isPL_inv.comp h'.isPL_inv h'.mapsTo_inv
  mapsTo := h'.mapsTo.comp h.mapsTo
  mapsTo_inv := h.mapsTo_inv.comp h'.mapsTo_inv
  invOn := h.invOn.comp h'.invOn h.mapsTo h'.mapsTo_inv

omit [IsStrictOrderedRing 𝕜] in
lemma image_eq {f : E → F} {g : F → E} {P : Set E} {Q : Set F} (h : PLHomeoOn 𝕜 f g P Q) :
    f '' P = Q :=
  h.mapsTo.image_subset.antisymm fun y hy => ⟨g y, h.mapsTo_inv hy, h.invOn.2 hy⟩

omit [IsStrictOrderedRing 𝕜] in
/-- Restriction to a polyhedral subset of the source and its image. -/
lemma restrict {f : E → F} {g : F → E} {P P' : Set E} {Q Q' : Set F}
    (h : PLHomeoOn 𝕜 f g P Q) (hP : P' ⊆ P) (hQ : Q' ⊆ Q) (hf : MapsTo f P' Q')
    (hg : MapsTo g Q' P') (hP' : IsPLOn 𝕜 (id : E → E) P') (hQ' : IsPLOn 𝕜 (id : F → F) Q') :
    PLHomeoOn 𝕜 f g P' Q' where
  isPL := by simpa [inter_eq_self_of_subset_right hP] using h.isPL.inter_set hP'
  isPL_inv := by simpa [inter_eq_self_of_subset_right hQ] using h.isPL_inv.inter_set hQ'
  mapsTo := hf
  mapsTo_inv := hg
  invOn := h.invOn.mono hP hQ

omit [IsStrictOrderedRing 𝕜] in
/-- **Gluing two homeomorphisms** given by the same pair of maps. -/
lemma union {f : E → F} {g : F → E} {P P' : Set E} {Q Q' : Set F}
    (h : PLHomeoOn 𝕜 f g P Q) (h' : PLHomeoOn 𝕜 f g P' Q') :
    PLHomeoOn 𝕜 f g (P ∪ P') (Q ∪ Q') where
  isPL := h.isPL.union h'.isPL
  isPL_inv := h.isPL_inv.union h'.isPL_inv
  mapsTo := h.mapsTo.union_union h'.mapsTo
  mapsTo_inv := h.mapsTo_inv.union_union h'.mapsTo_inv
  invOn := ⟨fun _ hx => hx.elim (fun k => h.invOn.1 k) fun k => h'.invOn.1 k,
    fun _ hy => hy.elim (fun k => h.invOn.2 k) fun k => h'.invOn.2 k⟩

omit [IsStrictOrderedRing 𝕜] in
lemma congr {f f' : E → F} {g g' : F → E} {P : Set E} {Q : Set F} (h : PLHomeoOn 𝕜 f g P Q)
    (hf : EqOn f' f P) (hg : EqOn g' g Q) : PLHomeoOn 𝕜 f' g' P Q where
  isPL := h.isPL.congr hf
  isPL_inv := h.isPL_inv.congr hg
  mapsTo := h.mapsTo.congr hf.symm
  mapsTo_inv := h.mapsTo_inv.congr hg.symm
  invOn := ⟨fun x hx => by rw [hf hx, hg (h.mapsTo hx)]; exact h.invOn.1 hx,
    fun y hy => by rw [hg hy, hf (h.mapsTo_inv hy)]; exact h.invOn.2 hy⟩

omit [IsStrictOrderedRing 𝕜] in
/-- **Gluing two homeomorphisms that agree on the common part.** If `f` and `f'` agree on `P ∩ P'`,
and `g` and `g'` on `Q ∩ Q'`, then the pieces fit together. -/
theorem glue {f f' : E → F} {g g' : F → E} {P P' : Set E} {Q Q' : Set F}
    [DecidablePred (· ∈ P)] [DecidablePred (· ∈ Q)]
    (h : PLHomeoOn 𝕜 f g P Q) (h' : PLHomeoOn 𝕜 f' g' P' Q')
    (hf : EqOn f f' (P ∩ P')) (hg : EqOn g g' (Q ∩ Q')) :
    PLHomeoOn 𝕜 (P.piecewise f f') (Q.piecewise g g') (P ∪ P') (Q ∪ Q') := by
  refine (h.congr (piecewise_eqOn _ _ _) (piecewise_eqOn _ _ _)).union (h'.congr ?_ ?_)
  · intro x hx
    by_cases hxP : x ∈ P
    · rw [piecewise_eq_of_mem _ _ _ hxP, hf ⟨hxP, hx⟩]
    · rw [piecewise_eq_of_notMem _ _ _ hxP]
  · intro y hy
    by_cases hyQ : y ∈ Q
    · rw [piecewise_eq_of_mem _ _ _ hyQ, hg ⟨hyQ, hy⟩]
    · rw [piecewise_eq_of_notMem _ _ _ hyQ]

end PLHomeoOn

end QOU.MathlibExt.PL
