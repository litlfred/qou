/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.Analysis.Convex.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Piecewise-linear maps and polyhedra over an ordered field (issue #8902, `qou-dk7p`)

Pure algebraic / ordered-field core of the piecewise-linear category over any strict ordered field
`[Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]`, free of `NormedSpace`, `TopologicalSpace`,
`ContinuousLinearMap`, and `ContinuousAffineMap`.

Topological and finite-dimensional Archimedean consequences over `ℝ` (`IsPolyhedron.isClosed`,
`IsPL.continuous`, `IsPL.of_leftInverse`) live in
`QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.

## Main definitions

* `IsPolyhedron 𝕜 S` — `S` is a finite intersection of closed half-spaces `{x | φ i x ≤ r i}` with
  algebraic linear functionals `φ i : E →ₗ[𝕜] 𝕜`.
* `IsPL 𝕜 f` — `f` agrees with an algebraic affine map `A i : E →ᵃ[𝕜] F` on each of finitely many
  polyhedra covering `E`.
* `polySet φ r`, `polyGauge φ r` — explicit polyhedral presentation `{y | ∀ i, φ i y ≤ r i}` and
  its piecewise-linear gauge `max 0 (maxᵢ φ i y / r i)`.

## Main results

* `IsPolyhedron.{univ, halfspace, of_iff, inter, iInter, preimage, affine_le, convex}`.
* `IsPL.{affine, linear, id, comp, const, fst, snd, prodMk, add, neg, sub, smul_const, max, min,
  fold_max, fold_min}`.
* `isPolyhedron_polySet`, `convex_polySet`, `isPL_polyGauge`.
-/

namespace QOU.MathlibExt.PL

open Set

section OrderedField

variable (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F G : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]
  [AddCommGroup G] [Module 𝕜 G]

/-- **A polyhedron** over `𝕜`: a finite intersection of closed half-spaces `{x | φ i x ≤ r i}`. -/
def IsPolyhedron (S : Set E) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (φ : ι → E →ₗ[𝕜] 𝕜) (r : ι → 𝕜), S = {x | ∀ i, φ i x ≤ r i}

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- An affine map is its linear part plus its value at `0`. -/
lemma affine_apply_eq (A : E →ᵃ[𝕜] F) (x : E) : A x = A.linear x + A 0 := by
  have := A.map_vadd 0 x
  simpa using this

namespace IsPolyhedron

omit [IsStrictOrderedRing 𝕜] in
lemma univ : IsPolyhedron 𝕜 (Set.univ : Set E) :=
  ⟨Empty, inferInstance, Empty.elim, Empty.elim, by ext; simp⟩

omit [IsStrictOrderedRing 𝕜] in
lemma halfspace (φ : E →ₗ[𝕜] 𝕜) (r : 𝕜) : IsPolyhedron 𝕜 {x | φ x ≤ r} :=
  ⟨Unit, inferInstance, fun _ => φ, fun _ => r, by ext; simp⟩

omit [IsStrictOrderedRing 𝕜] in
lemma of_iff (ψ : F →ₗ[𝕜] 𝕜) (a : 𝕜) {P : F → Prop} (h : ∀ x, P x ↔ ψ x ≤ a) :
    IsPolyhedron 𝕜 {x | P x} := by
  have : {x | P x} = {x | ψ x ≤ a} := by ext x; exact h x
  rw [this]
  exact halfspace 𝕜 ψ a

variable {𝕜}

omit [IsStrictOrderedRing 𝕜] in
lemma inter {K L : Set E} (hK : IsPolyhedron 𝕜 K) (hL : IsPolyhedron 𝕜 L) :
    IsPolyhedron 𝕜 (K ∩ L) := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  obtain ⟨κ, _, ψ, s, rfl⟩ := hL
  refine ⟨ι ⊕ κ, inferInstance, Sum.elim φ ψ, Sum.elim r s, ?_⟩
  ext x
  simp [Sum.forall]

omit [IsStrictOrderedRing 𝕜] in
lemma iInter {κ : Type} [Fintype κ] {K : κ → Set E} (h : ∀ k, IsPolyhedron 𝕜 (K k)) :
    IsPolyhedron 𝕜 (⋂ k, K k) := by
  choose ι hι φ r hK using h
  haveI : ∀ k, Fintype (ι k) := hι
  refine ⟨Σ k, ι k, inferInstance, fun p => φ p.1 p.2, fun p => r p.1 p.2, ?_⟩
  ext x
  simp only [mem_iInter, mem_setOf_eq, Sigma.forall]
  constructor
  · intro hx k i
    have := hx k
    rw [hK k] at this
    exact this i
  · intro hx k
    rw [hK k]
    exact fun i => hx k i

lemma preimage {K : Set F} (hK : IsPolyhedron 𝕜 K) (A : E →ᵃ[𝕜] F) :
    IsPolyhedron 𝕜 (A ⁻¹' K) := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  refine ⟨ι, inferInstance, fun i => (φ i).comp A.linear, fun i => r i - φ i (A 0), ?_⟩
  ext x
  simp only [mem_preimage, mem_setOf_eq, LinearMap.comp_apply, affine_apply_eq 𝕜 A x,
    map_add, le_sub_iff_add_le]

/-- A closed half-space bounded by two affine functions. -/
lemma affine_le (A B : E →ᵃ[𝕜] 𝕜) : IsPolyhedron 𝕜 {x | A x ≤ B x} := by
  have h := halfspace 𝕜 (A.linear - B.linear) (B 0 - A 0)
  convert h using 1
  ext x
  simp only [mem_setOf_eq, LinearMap.sub_apply]
  rw [affine_apply_eq 𝕜 A x, affine_apply_eq 𝕜 B x]
  constructor <;> intro h <;> linarith

/-- Every polyhedron over `𝕜` is convex. -/
lemma convex {K : Set E} (hK : IsPolyhedron 𝕜 K) : Convex 𝕜 K := by
  obtain ⟨ι, _, φ, r, rfl⟩ := hK
  simp only [setOf_forall]
  exact convex_iInter fun i => convex_halfSpace_le (φ i).isLinear (r i)

end IsPolyhedron

/-- **A piecewise-linear map** over `𝕜`: affine on each of finitely many polyhedra covering `E`. -/
def IsPL (f : E → F) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (K : ι → Set E) (A : ι → E →ᵃ[𝕜] F),
    (∀ i, IsPolyhedron 𝕜 (K i)) ∧ (⋃ i, K i) = Set.univ ∧ ∀ i, EqOn f (A i) (K i)

namespace IsPL

omit [IsStrictOrderedRing 𝕜] in
lemma affine (A : E →ᵃ[𝕜] F) : IsPL 𝕜 A :=
  ⟨Unit, inferInstance, fun _ => Set.univ, fun _ => A, fun _ => IsPolyhedron.univ 𝕜, iUnion_const _,
    fun _ => eqOn_refl _ _⟩

omit [IsStrictOrderedRing 𝕜] in
lemma linear (φ : E →ₗ[𝕜] F) : IsPL 𝕜 φ := by
  simpa using affine 𝕜 φ.toAffineMap

omit [IsStrictOrderedRing 𝕜] in
lemma id : IsPL 𝕜 (id : E → E) := by
  simpa using linear 𝕜 (LinearMap.id : E →ₗ[𝕜] E)

omit [IsStrictOrderedRing 𝕜] in
lemma const (c : F) : IsPL 𝕜 (fun _ : E => c) := by
  simpa using affine 𝕜 (AffineMap.const 𝕜 E c)

omit [IsStrictOrderedRing 𝕜] in
lemma fst : IsPL 𝕜 (Prod.fst : E × F → E) := by
  simpa using linear 𝕜 (LinearMap.fst 𝕜 E F)

omit [IsStrictOrderedRing 𝕜] in
lemma snd : IsPL 𝕜 (Prod.snd : E × F → F) := by
  simpa using linear 𝕜 (LinearMap.snd 𝕜 E F)

/-- The product of two affine maps, as an affine map. -/
def affineProd {𝕜 : Type*} [Ring 𝕜] {E F G : Type*} [AddCommGroup E] [Module 𝕜 E]
    [AddCommGroup F] [Module 𝕜 F] [AddCommGroup G] [Module 𝕜 G]
    (A : E →ᵃ[𝕜] F) (B : E →ᵃ[𝕜] G) : E →ᵃ[𝕜] F × G :=
  (A.linear.prod B.linear).toAffineMap + AffineMap.const 𝕜 E (A 0, B 0)

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma affineProd_apply (A : E →ᵃ[𝕜] F) (B : E →ᵃ[𝕜] G) (x : E) :
    affineProd A B x = (A x, B x) := by
  simp [affineProd, affine_apply_eq 𝕜 A x, affine_apply_eq 𝕜 B x]

variable {𝕜}

lemma comp {g : F → G} {f : E → F} (hg : IsPL 𝕜 g) (hf : IsPL 𝕜 f) : IsPL 𝕜 (g ∘ f) := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  obtain ⟨κ, _, L, B, hL, hLu, hgB⟩ := hg
  refine ⟨ι × κ, inferInstance, fun p => K p.1 ∩ A p.1 ⁻¹' L p.2,
    fun p => (B p.2).comp (A p.1), fun p => (hK p.1).inter ((hL p.2).preimage _), ?_, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hKu ▸ mem_univ x)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hLu ▸ mem_univ (A i x))
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  · rintro ⟨i, j⟩ x ⟨hi, hj⟩
    simp only [Function.comp_apply, AffineMap.comp_apply, hfA i hi]
    exact hgB j hj

omit [IsStrictOrderedRing 𝕜] in
lemma prodMk {f : E → F} {g : E → G} (hf : IsPL 𝕜 f) (hg : IsPL 𝕜 g) :
    IsPL 𝕜 (fun x => (f x, g x)) := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  obtain ⟨κ, _, L, B, hL, hLu, hgB⟩ := hg
  refine ⟨ι × κ, inferInstance, fun p => K p.1 ∩ L p.2, fun p => affineProd (A p.1) (B p.2),
    fun p => (hK p.1).inter (hL p.2), ?_, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hKu ▸ mem_univ x)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hLu ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  · rintro ⟨i, j⟩ x ⟨hi, hj⟩
    show (f x, g x) = _
    rw [affineProd_apply 𝕜, hfA i hi, hgB j hj]

lemma add {f g : E → F} (hf : IsPL 𝕜 f) (hg : IsPL 𝕜 g) : IsPL 𝕜 (fun x => f x + g x) := by
  have h := (linear 𝕜 (LinearMap.fst 𝕜 F F + LinearMap.snd 𝕜 F F)).comp (hf.prodMk hg)
  simpa [Function.comp_def] using h

lemma neg {f : E → F} (hf : IsPL 𝕜 f) : IsPL 𝕜 (fun x => -f x) := by
  have h := (linear 𝕜 (-(LinearMap.id : F →ₗ[𝕜] F))).comp hf
  simpa [Function.comp_def] using h

lemma sub {f g : E → F} (hf : IsPL 𝕜 f) (hg : IsPL 𝕜 g) : IsPL 𝕜 (fun x => f x - g x) := by
  simpa [sub_eq_add_neg] using hf.add hg.neg

/-- A scalar PL function times a fixed vector is PL. -/
lemma smul_const {f : E → 𝕜} (hf : IsPL 𝕜 f) (w : F) : IsPL 𝕜 (fun x => f x • w) := by
  have h := (linear 𝕜 ((LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜).smulRight w)).comp hf
  simpa [Function.comp_def] using h

/-- **The maximum of two scalar PL functions is PL.** -/
lemma max {f g : E → 𝕜} (hf : IsPL 𝕜 f) (hg : IsPL 𝕜 g) :
    IsPL 𝕜 (fun x => Max.max (f x) (g x)) := by
  obtain ⟨ι, _, K, A, hK, hKu, hfA⟩ := hf
  obtain ⟨κ, _, L, B, hL, hLu, hgB⟩ := hg
  refine ⟨ι × κ × Bool, inferInstance,
    fun p => K p.1 ∩ L p.2.1 ∩
      (if p.2.2 then {x | B p.2.1 x ≤ A p.1 x} else {x | A p.1 x ≤ B p.2.1 x}),
    fun p => if p.2.2 then A p.1 else B p.2.1, fun p => ?_, ?_, ?_⟩
  · refine ((hK p.1).inter (hL p.2.1)).inter ?_
    split_ifs
    · exact IsPolyhedron.affine_le _ _
    · exact IsPolyhedron.affine_le _ _
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hKu ▸ mem_univ x)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hLu ▸ mem_univ x)
    rcases le_total (B j x) (A i x) with h | h
    · exact mem_iUnion.mpr ⟨(i, j, true), ⟨hi, hj⟩, by simpa using h⟩
    · exact mem_iUnion.mpr ⟨(i, j, false), ⟨hi, hj⟩, by simpa using h⟩
  · rintro ⟨i, j, b⟩ x ⟨⟨hi, hj⟩, hb⟩
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, mem_setOf_eq] at hb ⊢
      rw [hfA i hi, hgB j hj]
      exact max_eq_right hb
    · simp only [↓reduceIte, mem_setOf_eq] at hb ⊢
      rw [hfA i hi, hgB j hj]
      exact max_eq_left hb

lemma min {f g : E → 𝕜} (hf : IsPL 𝕜 f) (hg : IsPL 𝕜 g) :
    IsPL 𝕜 (fun x => Min.min (f x) (g x)) := by
  have h := (hf.neg.max hg.neg).neg
  convert h using 1
  funext x
  simp only [max_neg_neg, neg_neg]

/-- A finite `fold max` of scalar PL functions is PL. -/
lemma fold_max {ι : Type*} (s : Finset ι) (c : 𝕜) {h : ι → E → 𝕜} (hh : ∀ i, IsPL 𝕜 (h i)) :
    IsPL 𝕜 (fun x => s.fold Max.max c (fun i => h i x)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using const 𝕜 (E := E) c
  | insert a s ha ih =>
    simp only [Finset.fold_insert ha]
    exact (hh a).max ih

/-- A finite `fold min` of scalar PL functions is PL. -/
lemma fold_min {ι : Type*} (s : Finset ι) (c : 𝕜) {h : ι → E → 𝕜} (hh : ∀ i, IsPL 𝕜 (h i)) :
    IsPL 𝕜 (fun x => s.fold Min.min c (fun i => h i x)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using const 𝕜 (E := E) c
  | insert a s ha ih =>
    simp only [Finset.fold_insert ha]
    exact (hh a).min ih

end IsPL

section PolySet

variable {𝕜}
variable {ι : Type} [Fintype ι] (φ : ι → E →ₗ[𝕜] 𝕜) (r : ι → 𝕜)

/-- The polyhedron `{y | ∀ i, φ i y ≤ r i}`. -/
def polySet : Set E := {y | ∀ i, φ i y ≤ r i}

/-- `max 0 (maxᵢ φ i y / r i)`. -/
noncomputable def polyGauge (y : E) : 𝕜 := Finset.univ.fold Max.max 0 (fun i => φ i y / r i)

variable {φ r}

omit [IsStrictOrderedRing 𝕜] in
lemma isPolyhedron_polySet : IsPolyhedron 𝕜 (polySet φ r) :=
  ⟨ι, inferInstance, φ, r, rfl⟩

omit [Fintype ι] in
lemma convex_polySet : Convex 𝕜 (polySet φ r) := by
  have : polySet φ r = ⋂ i, {y | φ i y ≤ r i} := by ext; simp [polySet]
  rw [this]
  exact convex_iInter fun i => convex_halfSpace_le (φ i).isLinear _

theorem isPL_polyGauge : IsPL 𝕜 (polyGauge φ r) :=
  IsPL.fold_max _ _ fun i => by
    convert IsPL.linear 𝕜 ((r i)⁻¹ • φ i) using 1
    funext x
    simp [div_eq_inv_mul]

end PolySet

end OrderedField

end QOU.MathlibExt.PL
