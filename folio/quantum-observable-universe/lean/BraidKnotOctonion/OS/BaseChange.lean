/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Datum
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Change of the coefficient ring for the oriented skein category

Let `ψ : P →+* R` be a homomorphism of commutative rings. The objects of the oriented skein category do not
depend on the ring, and `ψ` acts on the coefficients of a combination of diagrams. This gives `bc ψ`, from
the category over `P` with parameters `q, qi, t, δ` to the category over `R` with the images of the parameters.
It respects composition and the monoidal structure.

The morphisms over `R` are the base change of the morphisms over `P`: every map from the morphisms over `P` to
an `R`-module that is linear through `ψ` factors through `bc ψ` (`fac`, `fac_bc`). Nothing is assumed on `ψ`.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, §1
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory

noncomputable section

variable {P R : Type*} [CommRing P] [CommRing R] (ψ : P →+* R) {q qi t δ : P}

/-- `ψ` on the coefficients of the path algebra -/
def paMap : PA P →+* PA R := MonoidAlgebra.mapRingHom (M := FreeMonoid Step) ψ

theorem paMap_single (m : FreeMonoid Step) (r : P) :
    paMap ψ (MonoidAlgebra.single m r) = MonoidAlgebra.single m (ψ r) :=
  MonoidAlgebra.mapRingHom_single _ _ _

theorem paMap_pth (π : List Step) : paMap ψ (pth π) = pth π := by
  rw [pth, paMap_single, map_one]; rfl

theorem paMap_smul (r : P) (f : PA P) : paMap ψ (r • f) = ψ r • paMap ψ f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [smul_add, map_add, map_add, smul_add, hf, hg]
  | single m a =>
    rw [MonoidAlgebra.smul_single, paMap_single, paMap_single, MonoidAlgebra.smul_single, smul_eq_mul, smul_eq_mul, map_mul]

theorem paMap_mem {x y : Word} {f : PA P} (hf : f ∈ supp P x y) : paMap ψ f ∈ supp R x y := by
  refine supp_induction (P := fun f => paMap ψ f ∈ supp R x y) (by simp) (fun f g h h' => ?_)
    (fun c f h => ?_) (fun π h => ?_) hf
  · beta_reduce at *; rw [map_add]; exact Submodule.add_mem _ h h'
  · beta_reduce at *; rw [paMap_smul]; exact Submodule.smul_mem _ _ h
  · beta_reduce; rw [paMap_pth]; exact pth_mem_supp h

theorem paMap_whiskA (a b : Word) (f : PA P) : paMap ψ (whiskA a b f) = whiskA a b (paMap ψ f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, map_add, map_add, hf, hg]
  | single m a => rw [whiskA_single, paMap_single, paMap_single, whiskA_single]

theorem paMap_rel (ρ : Rel) : paMap ψ (ρ.rel q qi t δ) = ρ.rel (ψ q) (ψ qi) (ψ t) (ψ δ) := by
  rw [Rel.rel, Rel.rel, map_sub]
  cases ρ <;> simp only [Rel.lhs, Rel.rhs, paMap_smul, paMap_pth, map_add, map_sub, map_mul]

theorem paMap_rels {x y : Word} {f : PA P} (hf : f ∈ rels q qi t δ x y) :
    paMap ψ f ∈ rels (ψ q) (ψ qi) (ψ t) (ψ δ) x y := by
  induction hf using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨ρ, a, b, π, π', h, h', rfl⟩ := hf
    refine Submodule.subset_span ⟨ρ, a, b, π, π', h, h', ?_⟩
    rw [map_mul, map_mul, paMap_pth, paMap_pth, paMap_whiskA, paMap_rel]
  | zero => simp
  | add f g _ _ h h' => rw [map_add]; exact Submodule.add_mem _ h h'
  | smul c f _ h => rw [paMap_smul]; exact Submodule.smul_mem _ _ h

/-- the object over the new ring -/
abbrev OSCat.bcObj (X : OSCat q qi t δ) : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ) := ⟨X.w⟩

/-- `ψ` on the valid linear combinations of strings, followed by the class map -/
def bcAux (X Y : OSCat q qi t δ) : supp P X.w Y.w →ₛₗ[ψ] (X.bcObj ψ ⟶ Y.bcObj ψ) where
  toFun f := homMk (paMap ψ f.1) (paMap_mem ψ f.2)
  map_add' f g := mk_congr (map_add (paMap ψ) f.1 g.1) _ _
  map_smul' c f := mk_congr (paMap_smul ψ c f.1) _ _

/-- **Change of rings** on morphisms -/
def bc {X Y : OSCat q qi t δ} : (X ⟶ Y) →ₛₗ[ψ] (X.bcObj ψ ⟶ Y.bcObj ψ) :=
  (relsIn q qi t δ X.w Y.w).liftQ (bcAux ψ X Y)
    (fun _ hf => (Submodule.Quotient.mk_eq_zero _).2 (paMap_rels ψ hf))

variable {X Y Z : OSCat q qi t δ}

theorem bc_homMk {f : PA P} (hf : f ∈ supp P X.w Y.w) :
    bc ψ (homMk f hf : X ⟶ Y) =
      (homMk (paMap ψ f) (paMap_mem ψ hf) : X.bcObj ψ ⟶ Y.bcObj ψ) := 
  Submodule.liftQ_apply (relsIn q qi t δ X.w Y.w) (bcAux ψ X Y) ⟨f, hf⟩

theorem bc_comp (f : X ⟶ Y) (g : Y ⟶ Z) : bc ψ (f ≫ g) = bc ψ f ≫ bc ψ g := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  obtain ⟨g, hg, rfl⟩ := homMk_surjective g
  exact mk_congr (map_mul (paMap ψ) f g) _ _

theorem bc_canon (h : X.w = Y.w) :
    bc ψ (canon h : X ⟶ Y) = (canon h : X.bcObj ψ ⟶ Y.bcObj ψ) := mk_congr (map_one (paMap ψ)) _ _

theorem bc_id (X : OSCat q qi t δ) : bc ψ (𝟙 X) = 𝟙 (X.bcObj ψ) := bc_canon ψ rfl

theorem bc_whiskerLeft (Z : OSCat q qi t δ) (f : X ⟶ Y) : bc ψ (Z ◁ f) = Z.bcObj ψ ◁ bc ψ f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact mk_congr (paMap_whiskA ψ _ _ f) _ _

theorem bc_whiskerRight (f : X ⟶ Y) (Z : OSCat q qi t δ) : bc ψ (f ▷ Z) = bc ψ f ▷ Z.bcObj ψ := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact mk_congr (paMap_whiskA ψ _ _ f) _ _

theorem bc_gen (g : Gen) : bc ψ (OSCat.gen g : (⟨g.src⟩ : OSCat q qi t δ) ⟶ ⟨g.tgt⟩) =
    (OSCat.gen g : (⟨g.src⟩ : OSCat (ψ q) (ψ qi) (ψ t) (ψ δ)) ⟶ ⟨g.tgt⟩) :=
  mk_congr (paMap_pth ψ _) _ _

/-! ### The universal property -/

variable {M : Type*} [AddCommGroup M] [Module R M]

private instance decValid : (x : Word) → (π : List Step) → (y : Word) → Decidable (Valid x π y)
  | x, [], y => inferInstanceAs (Decidable (x = y))
  | x, s :: π, y =>
      @instDecidableAnd _ _ (inferInstanceAs (Decidable (x = s.src))) (decValid s.tgt π y)

/-- the values on the paths -/
def facAux (l : (X ⟶ Y) →+ M) : PA R →ₗ[R] M :=
  (Finsupp.linearCombination R fun m : FreeMonoid Step =>
    if h : Valid X.w m.toList Y.w then l (homMk (pth m.toList) (pth_mem_supp h)) else 0) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

variable {ψ}

theorem facAux_paMap (l : (X ⟶ Y) →+ M) (hl : ∀ (c : P) f, l (c • f) = ψ c • l f) {f : PA P}
    (hf : f ∈ supp P X.w Y.w) : facAux l (paMap ψ f) = l (homMk f hf) := by
  have key : ∃ hf : f ∈ supp P X.w Y.w, facAux l (paMap ψ f) = l (homMk f hf) := by
    refine supp_induction (P := fun f => ∃ hf : f ∈ supp P X.w Y.w, facAux l (paMap ψ f) = l (homMk f hf))
      ⟨Submodule.zero_mem _, ?_⟩ (fun f g h h' => ?_) (fun c f h => ?_) (fun π h => ⟨pth_mem_supp h, ?_⟩) hf
    · rw [map_zero, map_zero]; exact (map_zero l).symm
    · obtain ⟨h1, h2⟩ := h
      obtain ⟨h3, h4⟩ := h'
      exact ⟨Submodule.add_mem _ h1 h3, by rw [map_add, map_add, h2, h4, homMk_add h1 h3, map_add]⟩
    · obtain ⟨h1, h2⟩ := h
      exact ⟨Submodule.smul_mem _ c h1, by rw [paMap_smul, map_smul, h2, homMk_smul c h1, hl]⟩
    · rw [paMap_pth]
      exact (Finsupp.linearCombination_single R _ _).trans ((one_smul R _).trans (dif_pos h))
  exact key.2

/-- a map that is linear through `ψ` factors through the change of rings -/
def fac (l : (X ⟶ Y) →+ M) (hl : ∀ (c : P) f, l (c • f) = ψ c • l f) :
    (X.bcObj ψ ⟶ Y.bcObj ψ) →ₗ[R] M :=
  (relsIn (ψ q) (ψ qi) (ψ t) (ψ δ) X.w Y.w).liftQ ((facAux l).comp (supp R X.w Y.w).subtype) (by
    rintro ⟨f, hf⟩ h
    change facAux l f = 0
    change f ∈ rels _ _ _ _ _ _ at h
    clear hf
    induction h using Submodule.span_induction with
    | mem f h =>
      obtain ⟨ρ, a, b, π, π', h, h', rfl⟩ := h
      have hm := mul_mem_supp (mul_mem_supp (pth_mem_supp (R := P) h)
        (whiskA_mem_supp a b (ρ.rel_mem q qi t δ))) (pth_mem_supp h')
      have h0 : (homMk _ hm : X ⟶ Y) = 0 :=
        (Submodule.Quotient.mk_eq_zero _).2 (Submodule.subset_span ⟨ρ, a, b, π, π', h, h', rfl⟩)
      have := facAux_paMap l hl hm
      rw [h0, map_zero, map_mul (paMap ψ), map_mul (paMap ψ), paMap_pth, paMap_pth, paMap_whiskA,
        paMap_rel] at this
      exact this
    | zero => exact map_zero _
    | add f g _ _ h h' => rw [map_add, h, h', add_zero]
    | smul c f _ h => rw [map_smul, h, smul_zero])

theorem fac_bc (l : (X ⟶ Y) →+ M) (hl : ∀ (c : P) f, l (c • f) = ψ c • l f) (f : X ⟶ Y) :
    fac l hl (bc ψ f) = l f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact facAux_paMap l hl hf

/-- the images of the morphisms over `P` span the morphisms over `R` -/
theorem bc_induction {p : (X.bcObj ψ ⟶ Y.bcObj ψ) → Prop} (h0 : p 0) (hadd : ∀ f g, p f → p g → p (f + g))
    (h : ∀ (c : R) (f : X ⟶ Y), p (c • bc ψ f)) (f : X.bcObj ψ ⟶ Y.bcObj ψ) : p f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  rw [supp, MonoidAlgebra.mem_supported] at hf
  have key : ∀ S : Finset (FreeMonoid Step), (∀ m ∈ S, Valid X.w m.toList Y.w) → ∀ g : PA R,
      ∃ hg : ∑ m ∈ S, (MonoidAlgebra.single m (g.coeff m) : PA R) ∈ supp R X.w Y.w,
        p (homMk (∑ m ∈ S, MonoidAlgebra.single m (g.coeff m)) hg) := by
    intro S hS g
    induction S using Finset.cons_induction with
    | empty => exact ⟨Submodule.zero_mem _, h0⟩
    | cons m S hm ih =>
      obtain ⟨h1, h2⟩ := ih fun m hm => hS m (Finset.mem_cons_of_mem hm)
      have h3 := hS m (Finset.mem_cons_self m S)
      have h4 := h (g.coeff m) (homMk (pth m.toList) (pth_mem_supp h3))
      have e : (MonoidAlgebra.single m (g.coeff m) : PA R) = g.coeff m • paMap ψ (pth m.toList) := by
        rw [paMap_pth, single_eq_smul_pth]
      rw [Finset.sum_cons, e]
      exact ⟨_, hadd _ _ h4 h2⟩
  obtain ⟨h1, h2⟩ := key f.coeff.support (fun m hm => hf hm) f
  have e : ∑ m ∈ f.coeff.support, (MonoidAlgebra.single m (f.coeff m) : PA R) = f :=
    MonoidAlgebra.sum_coeff_single f
  simp only [e] at h2
  exact h2

end

end QOU.OrientedSkein.OS
