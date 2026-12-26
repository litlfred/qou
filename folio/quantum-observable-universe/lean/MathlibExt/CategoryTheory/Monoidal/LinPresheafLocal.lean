import MathlibExt.CategoryTheory.Monoidal.LinPresheafModule
import MathlibExt.Ribbon

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Local modules over an algebra that represents a presheaf

In a balanced category a module `N` over an algebra `A` is *local* when the double braiding of `A`
with `N` does not change the action.

* `isLocal_iff`: when the twist of `A` is trivial, `N` is local exactly when the twist of `N` is a
  morphism of modules;
* `isLocal_of_twist`: a module on which the twist is a scalar is local;
* `IsModuleList`: a list of the modules over an algebra, with the local ones among them;
* `local_dominated`: a local module is a direct summand of a sum of those modules `modOf c` whose
  twist is, up to annihilators, a scalar.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §1 and §4
-/

set_option autoImplicit false

universe w

namespace CategoryTheory.SeparableAlgebra

open MonoidalCategory _root_.MathlibExt _root_.MathlibExt.BalancedCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] {A : C} [MonObj A]

/-- A module is *local* when the double braiding with the algebra does not change the action. -/
def IsLocal (N : Mod C A) : Prop := (β_ A N.X).hom ≫ (β_ N.X A).hom ≫ act N = act N

variable [BalancedCategory C]

/-- **Locality through the twist.** When the twist of `A` is trivial, a module is local exactly
when its twist is a morphism of modules. -/
theorem isLocal_iff (hA : twist A = 𝟙 A) (N : Mod C A) :
    IsLocal N ↔ act N ≫ twist N.X = A ◁ twist N.X ≫ act N := by
  have h1 : act N ≫ twist N.X = A ◁ twist N.X ≫ (β_ A N.X).hom ≫ (β_ N.X A).hom ≫ act N := by
    rw [← twist_naturality, twist_tensor, hA, id_tensorHom]
    simp only [Category.assoc]
    rw [BraidedCategory.braiding_naturality_right_assoc,
      BraidedCategory.braiding_naturality_left_assoc]
  constructor
  · intro h
    unfold IsLocal at h
    rw [h1, h]
  · intro h
    unfold IsLocal
    rw [h1] at h
    exact (cancel_epi (A ◁ twist N.X)).1 h

/-- A module on which the twist is a scalar is local. -/
theorem isLocal_of_twist {K : Type*} [CommRing K] [Preadditive C] [Linear K C]
    [MonoidalPreadditive C] [MonoidalLinear K C] (hA : twist A = 𝟙 A) (N : Mod C A) {z : K}
    (h : twist N.X = z • 𝟙 N.X) : IsLocal N := by
  rw [isLocal_iff hA, h, Linear.comp_smul, Category.comp_id, MonoidalLinear.whiskerLeft_smul,
    Linear.smul_comp, MonoidalCategory.whiskerLeft_id,
    Category.id_comp]

omit [BalancedCategory C] in
/-- **A list of the modules over `A`.** The modules `M c` have only scalar endomorphisms and there
are no morphisms between different ones, every module is a direct summand of a sum of them, the
module `M c` is local exactly when `c` is in `L`, and every local module is a direct summand of a
sum of the local ones. -/
structure IsModuleList (K : Type*) [CommRing K] [Preadditive C] [Linear K C]
    [MonoidalPreadditive C] [MonoidalLinear K C] {V : Type*} (M : V → Mod C A) (L : V → Prop) :
    Prop where
  hom_eq_zero : ∀ c d, c ≠ d → ∀ f : M c ⟶ M d, f = 0
  end_scalar : ∀ c, Function.Bijective fun x : K => x • 𝟙 (M c)
  dominated : ∀ N : Mod C A, ∃ (J : Type) (_ : Fintype J) (c : J → V) (f : ∀ j, N ⟶ M (c j))
    (g : ∀ j, M (c j) ⟶ N), ∑ j, f j ≫ g j = 𝟙 N
  isLocal : ∀ c, L c → IsLocal (M c)
  of_isLocal : Nontrivial K → ∀ c, IsLocal (M c) → L c
  local_dominated : ∀ N : Mod C A, IsLocal N → ∃ (J : Type) (_ : Fintype J) (c : J → V)
    (_ : ∀ j, L (c j)) (f : ∀ j, N ⟶ M (c j)) (g : ∀ j, M (c j) ⟶ N), ∑ j, f j ≫ g j = 𝟙 N

end CategoryTheory.SeparableAlgebra

namespace CategoryTheory.LinPresheafCat

open MonoidalCategory _root_.MathlibExt _root_.MathlibExt.BalancedCategory SeparableAlgebra

variable {K : Type*} [CommRing K] {C : Type*} [Category C] [Preadditive C]
  [Linear K C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] {V : Type*} {F : LinPresheafCat.{w} K C V}
  {v : V} {A : C} (R : (F.alg v).toAlg.Rep A) {M : V → C} (S : ∀ c, F.Rep v c (M c))

omit [MonoidalLinear K C] in
/-- **Local modules.** Suppose that the twist of `A` is trivial, that the only morphisms over the
unit object are the multiples of the identities, and that for an object `c` outside `L` only the
zero multiple of the twist of `M c` is a scalar. Then every local module that is a direct summand
of a sum of the modules `modOf c` is a direct summand of a sum of those with `c` in `L`. -/
theorem local_dominated (hA : twist A = 𝟙 A) (hc : ∀ c, F.Conn v c)
    (hcd : ∀ c d, c ≠ d → ∀ t : (F.hom c d).obj (𝟙_ C), t = 0)
    (hcc : ∀ c, ∀ t : (F.hom c c).obj (𝟙_ C), ∃ a : K, t = a • F.one c)
    (L : V → Prop) [DecidablePred L]
    (hL : ∀ c, ¬ L c → ∀ x y : K, x • twist (M c) = y • 𝟙 (M c) → x = 0) :
    letI := R.monObj
    ∀ (N : Mod C A), IsLocal N →
    ∀ (J : Type) (_ : Fintype J) (c : J → V) (f : ∀ j, N ⟶ modOf R (S (c j)))
      (g : ∀ j, modOf R (S (c j)) ⟶ N), ∑ j, f j ≫ g j = 𝟙 N →
      ∑ j : {j // L (c j)}, f j ≫ g j = 𝟙 N := by
  letI := R.monObj
  intro N hN J _ c f g hfg
  let Θ : N ⟶ N := homMk (twist N.X) ((isLocal_iff hA N).1 hN)
  have key : ∀ (c d : V), ¬ L c → ∀ (g : modOf R (S c) ⟶ N) (f : N ⟶ modOf R (S d)),
      g ≫ f = 0 := fun c d hLc g f => by
    by_cases h : c = d
    · subst h
      obtain ⟨x, hx⟩ := exists_smul_id R (hc c) (hcc c) (S c) (g ≫ f)
      obtain ⟨y, hy⟩ := exists_smul_id R (hc c) (hcc c) (S c) (g ≫ Θ ≫ f)
      have h1 : (g ≫ Θ ≫ f).hom = twist (M c) ≫ (g ≫ f).hom := by
        show g.hom ≫ twist N.X ≫ f.hom = twist (M c) ≫ g.hom ≫ f.hom
        rw [← Category.assoc, ← Category.assoc]
        exact congrArg (· ≫ f.hom) (twist_naturality g.hom).symm
      have h2 : x • twist (M c) = y • 𝟙 (M c) := by
        rw [← hy, h1, hx]
        exact ((Linear.comp_smul _ _ _ _ _ _).trans (congrArg _ (Category.comp_id _))).symm
      refine Mod.hom_ext _ _ (hx.trans ?_)
      rw [hL c hLc x y h2, zero_smul]; rfl
    · exact Mod.hom_ext _ _ (hom_eq_zero R (hc c) (hcd c d h) (S c) (S d) (g ≫ f))
  have hg : ∀ j, ¬ L (c j) → g j = 0 := fun j hj => by
    rw [← Category.comp_id (g j), ← hfg, Preadditive.comp_sum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [← Category.assoc, key (c j) (c k) hj, Limits.zero_comp]
  have h := Fintype.sum_subtype_add_sum_subtype (fun j => L (c j)) fun j => f j ≫ g j
  rw [hfg] at h
  rw [← h, left_eq_add]
  exact Finset.sum_eq_zero fun j _ => by rw [hg j.1 j.2, Limits.comp_zero]

end CategoryTheory.LinPresheafCat
