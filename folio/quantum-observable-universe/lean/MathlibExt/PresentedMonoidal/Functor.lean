/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PresentedMonoidal.Monoidal
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Linear monoidal categories by generators and relations: functors

An assignment of a combination of strings to each generator extends to strings, and to a strict
monoidal linear functor when it respects the given relations. Two such assignments that are
inverse to each other on the generators give an isomorphism of categories.
-/

set_option autoImplicit false

namespace MathlibExt.PresentedMonoidal

open CategoryTheory MonoidalCategory

noncomputable section

variable {R : Type*} [CommRing R] {A : Type*} {σ τ υ : Signature A}

/-- A combination of strings in `τ` for each generator of `σ`, with the same source and target. -/
structure Assignment (R : Type*) [CommRing R] (σ τ : Signature A) where
  /-- The image of a generator. -/
  im : σ.Gen → PA R τ
  mem : ∀ g, im g ∈ supp R τ (σ.src g) (σ.tgt g)

namespace Assignment

variable (φ : Assignment R σ τ)

/-- The image of a layer. -/
def step (s : Step σ) : PA R τ := whiskA s.l s.r (φ.im s.g)

/-- The extension to combinations of strings. -/
def ext : PA R σ →ₐ[R] PA R τ := MonoidAlgebra.lift R _ _ (FreeMonoid.lift φ.step)

theorem ext_pth (π : List (Step σ)) : φ.ext (pth π) = (π.map φ.step).prod := by
  rw [ext, pth, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_ofList]

theorem ext_nil : φ.ext (pth []) = 1 := by rw [ext_pth]; rfl

theorem ext_cons (s : Step σ) (π : List (Step σ)) :
    φ.ext (pth (s :: π)) = φ.step s * φ.ext (pth π) := by
  rw [ext_pth, ext_pth, List.map_cons, List.prod_cons]

theorem step_mem (s : Step σ) : φ.step s ∈ supp R τ s.src s.tgt := whiskA_mem_supp _ _ (φ.mem s.g)

theorem step_whisk (a b : List A) (s : Step σ) :
    φ.step (s.whisk a b) = whiskA a b (φ.step s) := by
  rw [step, step, whiskA_whiskA]; rfl

theorem ext_whiskA (a b : List A) (f : PA R σ) : φ.ext (whiskA a b f) = whiskA a b (φ.ext f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, map_add, map_add, hf, hg]
  | single m r =>
    rw [single_eq_smul_pth, map_smul, map_smul, map_smul, map_smul, whiskA_pth]
    congr 1
    induction m.toList with
    | nil => rw [List.map_nil, pth_nil, map_one, whiskA_one]
    | cons s π ih => rw [List.map_cons, ext_cons, ext_cons, whiskA_mul, ih, step_whisk]

theorem ext_mem {x y : List A} {f : PA R σ} (hf : f ∈ supp R σ x y) : φ.ext f ∈ supp R τ x y := by
  refine supp_induction (P := fun f => φ.ext f ∈ supp R τ x y) (by simp)
    (fun f g hf hg => ?_) (fun c f hf => ?_) (fun π hπ => ?_) hf
  · beta_reduce at *; rw [map_add]; exact Submodule.add_mem _ hf hg
  · beta_reduce at *; rw [map_smul]; exact Submodule.smul_mem _ c hf
  · clear hf
    beta_reduce
    induction π generalizing x with
    | nil => subst hπ; rw [ext_nil]; exact one_mem_supp rfl
    | cons s π ih =>
      obtain ⟨rfl, h⟩ := hπ
      rw [ext_cons]; exact mul_mem_supp (φ.step_mem s) (ih h)

variable {P : Relations R σ} {Q : Relations R τ}

/-- The assignment respects the given relations. -/
def Respects (P : Relations R σ) (Q : Relations R τ) : Prop :=
  ∀ ρ, φ.ext (P.lhs ρ) - φ.ext (P.rhs ρ) ∈ rels Q (P.src ρ) (P.tgt ρ)

variable {φ}

theorem ext_rels (h : φ.Respects P Q) {x y : List A} {f : PA R σ} (hf : f ∈ rels P x y) :
    φ.ext f ∈ rels Q x y := by
  induction hf using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨ρ, a, b, π, π', h1, h2, rfl⟩ := hf
    rw [map_mul, map_mul, ext_whiskA]
    refine mul_mem_rels_left (mul_mem_rels_right (φ.ext_mem (pth_mem_supp h1))
      (whiskA_mem_rels a b ?_)) (φ.ext_mem (pth_mem_supp h2))
    cases ρ with
    | given ρ => rw [Relator.rel, map_sub]; exact h ρ
    | ichg g g' m =>
      have := ichg_supp (P := Q) (φ.mem g) (whiskA_mem_supp m [] (φ.mem g'))
      rw [Relator.rel, map_sub, Relator.lhs, Relator.rhs, ext_pth, ext_pth]
      simpa [step, Relator.src, Relator.tgt, whiskA_whiskA] using this
  | zero => rw [map_zero]; exact zero_mem _
  | add f g _ _ hf hg => rw [map_add]; exact add_mem hf hg
  | smul c f _ hf => rw [map_smul]; exact Submodule.smul_mem _ c hf

/-- The induced map on morphisms. -/
def homMap (h : φ.Respects P Q) (x y : List A) : HomQ P x y →ₗ[R] HomQ Q x y :=
  Submodule.mapQ _ _
    ((φ.ext.toLinearMap.comp (supp R σ x y).subtype).codRestrict _ fun f => φ.ext_mem f.2)
    fun _ hf => ext_rels h hf

/-- **The functor of an assignment**, the identity on words. -/
def functor (h : φ.Respects P Q) : PCat P ⥤ PCat Q where
  obj X := ⟨X.w⟩
  map {X Y} f := homMap h X.w Y.w f
  map_id X := mk_congr (map_one φ.ext) _ _
  map_comp {X Y Z} f g := by
    obtain ⟨f, hf, rfl⟩ := homMk_surjective f
    obtain ⟨g, hg, rfl⟩ := homMk_surjective g
    exact mk_congr (map_mul φ.ext f g) _ _

variable (h : φ.Respects P Q)

theorem functor_obj (X : PCat P) : (functor h).obj X = ⟨X.w⟩ := rfl

theorem functor_homMk {X Y : PCat P} {f : PA R σ} (hf : f ∈ supp R σ X.w Y.w) :
    (functor h).map (homMk f hf : X ⟶ Y) =
      homMk (P := Q) (X := (functor h).obj X) (Y := (functor h).obj Y) (φ.ext f)
        (show φ.ext f ∈ supp R τ X.w Y.w from φ.ext_mem hf) := rfl

instance : (functor h).Additive where
  map_add {X Y f g} := (homMap h X.w Y.w).map_add f g

instance : (functor h).Linear R where
  map_smul {X Y} f r := (homMap h X.w Y.w).map_smul r f

theorem functor_tensorObj (X Y : PCat P) :
    (functor h).obj (X ⊗ Y) = (functor h).obj X ⊗ (functor h).obj Y := rfl

theorem functor_unit : (functor h).obj (𝟙_ (PCat P)) = 𝟙_ (PCat Q) := rfl

/-- The functor is strictly monoidal: it commutes with adding strands on the left. -/
theorem functor_whiskerLeft (X : PCat P) {Y Z : PCat P} (f : Y ⟶ Z) :
    (functor h).map (X ◁ f) = (functor h).obj X ◁ (functor h).map f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact mk_congr (φ.ext_whiskA _ _ _) _ _

/-- The functor is strictly monoidal: it commutes with adding strands on the right. -/
theorem functor_whiskerRight {X Y : PCat P} (f : X ⟶ Y) (Z : PCat P) :
    (functor h).map (f ▷ Z) = (functor h).map f ▷ (functor h).obj Z := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact mk_congr (φ.ext_whiskA _ _ _) _ _

/-- The functor commutes with tensor products of morphisms. -/
theorem functor_tensorHom {X Y X' Y' : PCat P} (f : X ⟶ Y) (g : X' ⟶ Y') :
    (functor h).map (f ⊗ₘ g) = (functor h).map f ⊗ₘ (functor h).map g := by
  rw [tensorHom_def, tensorHom_def, Functor.map_comp, functor_whiskerRight, functor_whiskerLeft]

/-- A lone generator. -/
theorem lone_mem (g : σ.Gen) : (pth [⟨[], g, []⟩] : PA R σ) ∈ supp R σ (σ.src g) (σ.tgt g) :=
  pth_mem_supp ⟨by simp [Step.src], by simp [Step.tgt]⟩

/-- Two assignments that compose to the identity on the generators do so on all combinations. -/
theorem ext_ext_sub_mem {ψ : Assignment R τ σ}
    (hg : ∀ g, ψ.ext (φ.im g) - pth [⟨[], g, []⟩] ∈ rels P (σ.src g) (σ.tgt g))
    {x y : List A} {f : PA R σ} (hf : f ∈ supp R σ x y) : ψ.ext (φ.ext f) - f ∈ rels P x y := by
  refine supp_induction (P := fun f => ψ.ext (φ.ext f) - f ∈ rels P x y) (by simp)
    (fun f g hf hg => ?_) (fun c f hf => ?_) (fun π hπ => ?_) hf
  · beta_reduce at *
    rw [map_add, map_add, add_sub_add_comm]; exact add_mem hf hg
  · beta_reduce at *
    rw [map_smul, map_smul, ← smul_sub]; exact Submodule.smul_mem _ c hf
  · clear hf
    beta_reduce
    induction π generalizing x with
    | nil => rw [ext_nil, map_one, pth_nil, sub_self]; exact zero_mem _
    | cons s π ih =>
      obtain ⟨rfl, h2⟩ := hπ
      have e : ψ.ext (φ.step s) - pth [s] ∈ rels P s.src s.tgt := by
        have := whiskA_mem_rels s.l s.r (hg s.g)
        rwa [map_sub, whiskA_pth, ← ext_whiskA, List.map_cons, List.map_nil,
          show Step.whisk s.l s.r ⟨[], s.g, []⟩ = s from Step.ext (by simp) rfl (by simp)] at this
      have a1 := mul_mem_rels_left e (pth_mem_supp h2)
      have a2 := mul_mem_rels_right (ψ.ext_mem (φ.step_mem s)) (ih h2)
      have := add_mem a1 a2
      rw [ext_cons, map_mul, pth_cons s π]
      convert this using 1
      noncomm_ring

/-- The composite of two functors is the identity when it is so on the generators. -/
theorem functor_comp {ψ : Assignment R τ σ} (h' : ψ.Respects Q P)
    (hg : ∀ g, ψ.ext (φ.im g) - pth [⟨[], g, []⟩] ∈ rels P (σ.src g) (σ.tgt g)) :
    functor h ⋙ functor h' = 𝟭 (PCat P) := by
  refine CategoryTheory.Functor.ext (fun _ => rfl) fun X Y f => ?_
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  rw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]
  exact homMk_eq_homMk _ _ (ext_ext_sub_mem hg hf)

end Assignment

end

end MathlibExt.PresentedMonoidal
