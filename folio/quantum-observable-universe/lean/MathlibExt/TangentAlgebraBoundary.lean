/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Category.Basic
import MathlibExt.TangentComonad

/-!
# The defining boundary of a brane, for the tangent algebra

**Proposition** `prop:brane-boundary`. Write `A` for `A_{n-1}`, a commutative algebra over a
commutative ring `R`. The next level of the brane tower is the tangent algebra
`A_n = Sym_A(Ω[A⁄R])`, with ascent `ℓ = incl` and restriction `r = retr`.

* `isCompl_range_ker`: `ker r` is a complement of `ℓ(A)` in `A_n`;
* `ker_retr_ne_bot_iff`: `ker r` is non-zero exactly when `Ω[A⁄R]` is;
* `boundary`, `boundary_nonempty_iff`: the subobjects on which `r` has a non-zero kernel, and
  there is one exactly when `Ω[A⁄R]` is non-zero;
* `descend_ascend`, `proj_idem`, `proj_eq_self_iff`, `ascend_comp`: in any category, for a split
  pair, the descent projection on endomorphisms is idempotent, its fixed part is its image, and
  that is the set of endomorphisms `r ≫ β ≫ ℓ`, closed under composition.

-- Ref: [leitner2026] lifting-and-descent/brane-boundary-structure.md
-/

open CategoryTheory

namespace MathlibExt.TangentAlgebraBoundary

section Kernel

open TangentAlgebra

variable (R A : Type*) [CommRing R] [CommRing A] [Algebra R A]

/-- The kernel of the restriction is a complement of the image of the ascent. -/
theorem isCompl_range_ker :
    IsCompl (LinearMap.range (incl R (A := A)).toLinearMap)
      (LinearMap.ker (retr R (A := A)).toLinearMap) := by
  constructor
  · rw [Submodule.disjoint_def]
    rintro _ ⟨a, rfl⟩ h
    have h' : a = 0 := by simpa using h
    simp [h']
  · rw [codisjoint_iff, eq_top_iff]
    intro x _
    refine Submodule.mem_sup.mpr ⟨incl R (retr R x), ⟨retr R x, rfl⟩, x - incl R (retr R x), ?_, ?_⟩
    · simp
    · abel

/-- The kernel of the restriction is non-zero exactly when there are non-zero differentials. -/
theorem ker_retr_ne_bot_iff :
    LinearMap.ker (retr R (A := A)).toLinearMap ≠ ⊥ ↔ Nontrivial (Ω[A⁄R]) := by
  rw [← not_subsingleton_iff_nontrivial, ← incl_comp_retr_eq_id_iff, not_iff_not]
  constructor
  · intro h
    refine AlgHom.ext fun x => ?_
    have hx : x - incl R (retr R x) ∈ LinearMap.ker (retr R (A := A)).toLinearMap := by simp
    rw [h, Submodule.mem_bot, sub_eq_zero] at hx
    exact hx.symm
  · intro h
    rw [eq_bot_iff]
    intro x hx
    have hx' : retr R x = 0 := hx
    have := AlgHom.congr_fun h x
    rw [AlgHom.comp_apply, hx', map_zero] at this
    exact this.symm

/-- The defining boundary: the subobjects of `A_n` on which the restriction has a non-zero
    kernel. -/
def boundary : Set (Submodule R (TangentAlgebra R A)) :=
  {S | LinearMap.ker ((retr R (A := A)).toLinearMap.domRestrict S) ≠ ⊥}

/-- With non-zero differentials the kernel of the restriction lies in the defining boundary. -/
theorem ker_mem_boundary [Nontrivial (Ω[A⁄R])] :
    LinearMap.ker (retr R (A := A)).toLinearMap ∈ boundary R A := by
  obtain ⟨x, hx, h0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    ((ker_retr_ne_bot_iff R A).mpr inferInstance)
  intro h
  have hm : (⟨x, hx⟩ : LinearMap.ker (retr R (A := A)).toLinearMap) ∈
      LinearMap.ker ((retr R (A := A)).toLinearMap.domRestrict _) := hx
  rw [h, Submodule.mem_bot] at hm
  exact h0 (congrArg Subtype.val hm)

/-- The defining boundary is non-empty exactly when there are non-zero differentials. -/
theorem boundary_nonempty_iff : (boundary R A).Nonempty ↔ Nontrivial (Ω[A⁄R]) := by
  constructor
  · rintro ⟨S, hS⟩
    obtain ⟨x, hx, h0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hS
    refine (ker_retr_ne_bot_iff R A).mp fun h => h0 (Subtype.ext ?_)
    have hm : (x : TangentAlgebra R A) ∈ LinearMap.ker (retr R (A := A)).toLinearMap := hx
    rwa [h, Submodule.mem_bot] at hm
  · intro _
    exact ⟨_, ker_mem_boundary R A⟩

end Kernel

section Projection

variable {C : Type*} [Category C] {M N : C} (l : N ⟶ M) (r : M ⟶ N)

/-- The ascent on endomorphisms, `β ↦ ℓ ∘ β ∘ r`. -/
def ascend (β : N ⟶ N) : M ⟶ M := r ≫ β ≫ l

/-- The descent on endomorphisms, `φ ↦ r ∘ φ ∘ ℓ`. -/
def descend (φ : M ⟶ M) : N ⟶ N := l ≫ φ ≫ r

/-- The descent projection: descend, then ascend. -/
def proj (φ : M ⟶ M) : M ⟶ M := ascend l r (descend l r φ)

variable {l r} (h : l ≫ r = 𝟙 N)
include h

/-- Descent undoes ascent. -/
theorem descend_ascend (β : N ⟶ N) : descend l r (ascend l r β) = β := by
  have h' : l ≫ r ≫ β = β := by rw [← Category.assoc, h, Category.id_comp]
  simp [descend, ascend, h, h']

/-- The descent projection is idempotent. -/
theorem proj_idem (φ : M ⟶ M) : proj l r (proj l r φ) = proj l r φ := by
  rw [proj, proj, descend_ascend h]

/-- Its fixed endomorphisms are those of the form `ℓ ∘ β ∘ r`. -/
theorem proj_eq_self_iff (φ : M ⟶ M) : proj l r φ = φ ↔ ∃ β : N ⟶ N, φ = r ≫ β ≫ l := by
  constructor
  · intro hφ
    exact ⟨descend l r φ, hφ.symm⟩
  · rintro ⟨β, rfl⟩
    exact congrArg (ascend l r) (descend_ascend h β)

/-- The endomorphisms `ℓ ∘ β ∘ r` are closed under composition. -/
theorem ascend_comp (β γ : N ⟶ N) :
    ascend l r β ≫ ascend l r γ = ascend l r (β ≫ γ) := by
  have h' : l ≫ r ≫ γ ≫ l = γ ≫ l := by rw [← Category.assoc, h, Category.id_comp]
  simp [ascend, h']

end Projection

/-- **`prop:brane-boundary`.** (1) For the tangent algebra the kernel of the restriction is a
    complement of the image of the ascent; the kernel is non-zero, and the defining boundary is
    non-empty, exactly when there are non-zero differentials. (2) For a split pair in any category
    the descent projection on endomorphisms is idempotent, its fixed part is its image, this image
    consists of the endomorphisms `ℓ ∘ β ∘ r`, and these are closed under composition. -/
-- Ref: [leitner2026] lifting-and-descent/brane-boundary-structure-proof.md
theorem brane_boundary_properties (R A : Type*) [CommRing R] [CommRing A] [Algebra R A]
    {C : Type*} [Category C] {M N : C} (l : N ⟶ M) (r : M ⟶ N) (h : l ≫ r = 𝟙 N) :
    (IsCompl (LinearMap.range (TangentAlgebra.incl R (A := A)).toLinearMap)
        (LinearMap.ker (TangentAlgebra.retr R (A := A)).toLinearMap) ∧
      (LinearMap.ker (TangentAlgebra.retr R (A := A)).toLinearMap ≠ ⊥ ↔ Nontrivial (Ω[A⁄R])) ∧
      ((boundary R A).Nonempty ↔ Nontrivial (Ω[A⁄R]))) ∧
    ((∀ φ : M ⟶ M, proj l r (proj l r φ) = proj l r φ) ∧
      (∀ φ : M ⟶ M, proj l r φ = φ ↔ φ ∈ Set.range (proj l r)) ∧
      (∀ φ : M ⟶ M, φ ∈ Set.range (proj l r) ↔ ∃ β : N ⟶ N, φ = r ≫ β ≫ l) ∧
      ∀ β γ : N ⟶ N, (r ≫ β ≫ l) ≫ (r ≫ γ ≫ l) = r ≫ (β ≫ γ) ≫ l) := by
  have hr : ∀ φ : M ⟶ M, proj l r φ = φ ↔ φ ∈ Set.range (proj l r) := fun φ =>
    ⟨fun hφ => ⟨φ, hφ⟩, by rintro ⟨ψ, rfl⟩; exact proj_idem h ψ⟩
  exact ⟨⟨isCompl_range_ker R A, ker_retr_ne_bot_iff R A, boundary_nonempty_iff R A⟩,
    proj_idem h, hr, fun φ => (hr φ).symm.trans (proj_eq_self_iff h φ), ascend_comp h⟩

end MathlibExt.TangentAlgebraBoundary
