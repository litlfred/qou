/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Convex.Combination

set_option autoImplicit false

/-!
# Triangulations, subdivisions and regular neighbourhoods over an ordered field
(issue #8902, Moise build part A, `qou-dk7p`)

Vocabulary for simplicial triangulations, derived subdivisions, and regular neighbourhoods over any
strict ordered field `[Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]`, built on Mathlib's
`Geometry.SimplicialComplex 𝕜 E` and pure algebraic `AffineMap` (`E →ᵃ[𝕜] F`).

Compactness of triangulated sets over `ℝ` (`Triangulates.isCompact`,
`IsCompactPolyhedron.isCompact`) lives in
`QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.

## Main definitions

* `Triangulates K P` — `K` has finitely many faces and its underlying space is `P`.
* `IsCompactPolyhedron 𝕜 P` — `P` is triangulated by some finite `K : SimplicialComplex 𝕜 E`.
* `IsSubcomplex L K`, `IsFull L K`, `Subdivides K' K`.
* `IsLinearOn K f` — `f` agrees with an algebraic affine map `E →ᵃ[𝕜] F` on every face of `K`.
* `simplicialNbhd K L`, `IsDerived K' K`, `IsRegularNbhd 𝕜 N P M`.

## Main results

* `Subdivides.refl`, `Subdivides.trans`, `IsSubcomplex.space_subset`, `IsLinearOn.mono`.
-/

namespace QOU.MathlibExt.PL

open Set Geometry

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

/-- `K` **triangulates** `P`: finitely many faces, underlying space `P`. -/
def Triangulates (K : SimplicialComplex 𝕜 E) (P : Set E) : Prop :=
  K.faces.Finite ∧ K.space = P

/-- A **compact polyhedron** (combinatorial PL sense): the underlying space of a finite simplicial
complex over `𝕜`. -/
def IsCompactPolyhedron (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (P : Set E) : Prop :=
  ∃ K : SimplicialComplex 𝕜 E, Triangulates K P

/-- `L` is a **subcomplex** of `K`. -/
def IsSubcomplex (L K : SimplicialComplex 𝕜 E) : Prop := L.faces ⊆ K.faces

/-- `L` is a **full** subcomplex of `K`. -/
def IsFull (L K : SimplicialComplex 𝕜 E) : Prop :=
  IsSubcomplex L K ∧ ∀ s ∈ K.faces, (↑s : Set E) ⊆ L.vertices → s ∈ L.faces

/-- `K'` **subdivides** `K`. -/
def Subdivides (K' K : SimplicialComplex 𝕜 E) : Prop :=
  K'.space = K.space ∧
    ∀ s ∈ K'.faces, ∃ t ∈ K.faces, convexHull 𝕜 (s : Set E) ⊆ convexHull 𝕜 (t : Set E)

/-- `f` is **linear (affine) on the simplices of `K`**. -/
def IsLinearOn (K : SimplicialComplex 𝕜 E) (f : E → F) : Prop :=
  ∀ s ∈ K.faces, ∃ A : E →ᵃ[𝕜] F, EqOn f A (convexHull 𝕜 (s : Set E))

/-- The **simplicial neighbourhood** of `L` in `K`: the faces of `K` meeting `L.space`. -/
def simplicialNbhd (K L : SimplicialComplex 𝕜 E) : Set E :=
  ⋃ s ∈ {s | s ∈ K.faces ∧ (convexHull 𝕜 (s : Set E) ∩ L.space).Nonempty},
    convexHull 𝕜 (s : Set E)

/-- `K'` is a **derived subdivision** of `K`: a point `a σ` in the relative interior of each face
`σ`, and the faces of `K'` are the images of strict chains of faces. -/
def IsDerived (K' K : SimplicialComplex 𝕜 E) : Prop :=
  ∃ a : Finset E → E,
    (∀ σ ∈ K.faces, ∃ w : E → 𝕜, (∀ v ∈ σ, 0 < w v) ∧ ∑ v ∈ σ, w v = 1 ∧
      a σ = σ.centerMass w id) ∧
    K'.faces = {s : Finset E | ∃ C : Finset (Finset E), C.Nonempty ∧ (∀ σ ∈ C, σ ∈ K.faces) ∧
      (∀ σ ∈ C, ∀ τ ∈ C, σ ⊆ τ ∨ τ ⊆ σ) ∧ (s : Set E) = a '' (C : Set (Finset E))}

/-- `N` is a **regular (second-derived) neighbourhood** of `P` in `M` over `𝕜`. -/
def IsRegularNbhd (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (N P M : Set E) : Prop :=
  ∃ K K' K'' L'' : SimplicialComplex 𝕜 E,
    Triangulates K M ∧ (∃ L, IsSubcomplex L K ∧ L.space = P) ∧
    IsDerived K' K ∧ Subdivides K' K ∧ IsDerived K'' K' ∧ Subdivides K'' K' ∧
    IsSubcomplex L'' K'' ∧ L''.space = P ∧ N = simplicialNbhd K'' L''

namespace Subdivides

omit [IsStrictOrderedRing 𝕜] in
theorem refl (K : SimplicialComplex 𝕜 E) : Subdivides K K :=
  ⟨rfl, fun s hs => ⟨s, hs, subset_rfl⟩⟩

omit [IsStrictOrderedRing 𝕜] in
theorem trans {K'' K' K : SimplicialComplex 𝕜 E} (h₁ : Subdivides K'' K') (h₂ : Subdivides K' K) :
    Subdivides K'' K := by
  refine ⟨h₁.1.trans h₂.1, fun s hs => ?_⟩
  obtain ⟨t, ht, hst⟩ := h₁.2 s hs
  obtain ⟨u, hu, htu⟩ := h₂.2 t ht
  exact ⟨u, hu, hst.trans htu⟩

end Subdivides

omit [IsStrictOrderedRing 𝕜] in
theorem IsSubcomplex.space_subset {L K : SimplicialComplex 𝕜 E} (h : IsSubcomplex L K) :
    L.space ⊆ K.space := by
  intro x hx
  rw [SimplicialComplex.mem_space_iff] at hx ⊢
  obtain ⟨s, hs, hx⟩ := hx
  exact ⟨s, h hs, hx⟩

omit [IsStrictOrderedRing 𝕜] in
/-- **Linearity on `K` passes to a subdivision.** -/
theorem IsLinearOn.mono {K K' : SimplicialComplex 𝕜 E} {f : E → F} (hf : IsLinearOn K f)
    (h : Subdivides K' K) : IsLinearOn K' f := by
  intro s hs
  obtain ⟨t, ht, hst⟩ := h.2 s hs
  obtain ⟨A, hA⟩ := hf t ht
  exact ⟨A, hA.mono hst⟩

end QOU.MathlibExt.PL
