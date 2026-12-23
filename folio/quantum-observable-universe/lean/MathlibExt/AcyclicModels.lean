import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.Homotopy
import Mathlib.LinearAlgebra.Basis.Defs

/-!
# The method of acyclic models

Let `S` and `T` be functors from a category to chain complexes of `k`-modules.

* `AcyclicModels.FreeOn`: a functor to `k`-modules is free on a model `M`; natural transformations
  out of it are given by one element (`FreeOn.desc`, `FreeOn.hom_ext`).
* `AcyclicModels.htpy_spec`: if the chains of `S` are free on models on which `T` is exact, a natural
  map `S ⟶ T` that is a boundary on the generator in degree `0` is null homotopic, naturally.
* `AcyclicModels.homologyMap_eq_zero`: such a map is zero on homology.

Reference: S. Eilenberg and S. Mac Lane, *Acyclic models*, Amer. J. Math. 75 (1953).
-/

open CategoryTheory

universe v u w

namespace AcyclicModels

variable {𝒞 : Type u} [Category.{v} 𝒞] {k : Type w} [Ring k]

/-- `S : 𝒞 ⥤ ModuleCat k` is free on the model `M`, with generator `m : S M`: for every object `X` the
elements `S f m`, for `f : M ⟶ X`, are a basis of `S X`. -/
structure FreeOn (S : 𝒞 ⥤ ModuleCat.{max v w} k) (M : 𝒞) where
  /-- The generator. -/
  gen : S.obj M
  /-- The basis. -/
  basis (X : 𝒞) : Module.Basis (M ⟶ X) k (S.obj X)
  basis_apply (X : 𝒞) (f : M ⟶ X) : basis X f = S.map f gen

namespace FreeOn

variable {S T : 𝒞 ⥤ ModuleCat.{max v w} k} {M : 𝒞} (F : FreeOn S M)

/-- The natural transformation that sends the generator to a given element. -/
noncomputable def desc (t : T.obj M) : S ⟶ T where
  app X := ModuleCat.ofHom ((F.basis X).constr ℕ fun f => T.map f t)
  naturality X Y g := ModuleCat.hom_ext <| (F.basis X).ext fun f => by
    have h : S.map g (F.basis X f) = F.basis Y (f ≫ g) := by
      rw [F.basis_apply, F.basis_apply, S.map_comp]; rfl
    change (F.basis Y).constr ℕ (fun f => T.map f t) (S.map g (F.basis X f)) =
      T.map g ((F.basis X).constr ℕ (fun f => T.map f t) (F.basis X f))
    rw [h, Module.Basis.constr_basis, Module.Basis.constr_basis, T.map_comp]; rfl

theorem desc_gen (t : T.obj M) : (F.desc t).app M F.gen = t := by
  have h : F.gen = F.basis M (𝟙 M) := by rw [F.basis_apply, S.map_id]; rfl
  change (F.basis M).constr ℕ (fun f => T.map f t) F.gen = t
  rw [h, Module.Basis.constr_basis, T.map_id]; rfl

include F in
/-- Natural transformations that agree on the generator are equal. -/
theorem hom_ext {a b : S ⟶ T} (h : a.app M F.gen = b.app M F.gen) : a = b := by
  ext X : 2
  refine ModuleCat.hom_ext ((F.basis X).ext fun f => ?_)
  rw [F.basis_apply]
  have e (c : S ⟶ T) : c.app X (S.map f F.gen) = T.map f (c.app M F.gen) :=
    ConcreteCategory.congr_hom (c.naturality f) F.gen
  exact (e a).trans ((congrArg _ h).trans (e b).symm)

end FreeOn

variable {S T : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ}

/-- The functor of `n`-chains. -/
abbrev deg (S : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ) (n : ℕ) : 𝒞 ⥤ ModuleCat.{max v w} k :=
  S ⋙ HomologicalComplex.eval _ _ n

/-- The boundary, as a natural transformation. -/
abbrev bd (S : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ) (i j : ℕ) : deg S i ⟶ deg S j :=
  { app := fun X => (S.obj X).d i j, naturality := fun _ _ f => (S.map f).comm i j }

/-- A map of chains, as a natural transformation. -/
abbrev comp (φ : S ⟶ T) (n : ℕ) : deg S n ⟶ deg T n :=
  Functor.whiskerRight φ (HomologicalComplex.eval _ _ n)

theorem bd_bd (S : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ) (i j l : ℕ) :
    bd S i j ≫ bd S j l = 0 := by exact NatTrans.ext (funext fun X => (S.obj X).d_comp_d i j l)

theorem comp_bd (φ : S ⟶ T) (i j : ℕ) : comp φ i ≫ bd T i j = bd S i j ≫ comp φ j := by
  exact NatTrans.ext (funext fun X => (φ.app X).comm i j)

variable (M : ℕ → 𝒞) (F : ∀ n, FreeOn (deg S n) (M n)) (φ : S ⟶ T)

open Classical in
/-- The values on the generators of the homotopy, chosen by induction on the degree. -/
noncomputable def htpyGen : ∀ n, (deg T (n + 1)).obj (M n)
  | 0 => if h : ∃ w, (bd T 1 0).app (M 0) w = (comp φ 0).app (M 0) (F 0).gen then h.choose else 0
  | n + 1 => if h : ∃ w, (bd T (n + 2) (n + 1)).app (M (n + 1)) w =
      (comp φ (n + 1) - bd S (n + 1) n ≫ (F n).desc (htpyGen n)).app (M (n + 1)) (F (n + 1)).gen
      then h.choose else 0

/-- The homotopy. -/
noncomputable def htpy (n : ℕ) : deg S n ⟶ deg T (n + 1) := (F n).desc (htpyGen M F φ n)

/-- **Acyclic models.** Let the chains of `S` be free on models `M n`, and let the complex of `T` be
exact at degree `n + 1` on the model `M (n + 1)`. A natural map `φ : S ⟶ T` that sends the generator
in degree `0` to a boundary is null homotopic, by a natural homotopy. -/
theorem htpy_spec
    (h0 : ∃ w, (bd T 1 0).app (M 0) w = (comp φ 0).app (M 0) (F 0).gen)
    (ex : ∀ n (z : (deg T (n + 1)).obj (M (n + 1))), (bd T (n + 1) n).app _ z = 0 →
      ∃ w, (bd T (n + 2) (n + 1)).app _ w = z) :
    htpy M F φ 0 ≫ bd T 1 0 = comp φ 0 ∧ ∀ n, htpy M F φ (n + 1) ≫ bd T (n + 2) (n + 1) +
      bd S (n + 1) n ≫ htpy M F φ n = comp φ (n + 1) := by
  have z : htpy M F φ 0 ≫ bd T 1 0 = comp φ 0 := by
    refine (F 0).hom_ext ?_
    change (bd T 1 0).app (M 0) (((F 0).desc _).app (M 0) (F 0).gen) = _
    rw [FreeOn.desc_gen, htpyGen, dif_pos h0]
    exact h0.choose_spec
  have step (n : ℕ) (hn : (bd S (n + 1) n ≫ htpy M F φ n) ≫ bd T (n + 1) n =
      bd S (n + 1) n ≫ comp φ n) : htpy M F φ (n + 1) ≫ bd T (n + 2) (n + 1) +
      bd S (n + 1) n ≫ htpy M F φ n = comp φ (n + 1) := by
    rw [← eq_sub_iff_add_eq]
    refine (F (n + 1)).hom_ext ?_
    change (bd T _ _).app _ (((F (n + 1)).desc _).app _ (F (n + 1)).gen) = _
    have e := ex n ((comp φ (n + 1) - bd S (n + 1) n ≫ htpy M F φ n).app _ (F (n + 1)).gen) (by
      have : (comp φ (n + 1) - bd S (n + 1) n ≫ htpy M F φ n) ≫ bd T (n + 1) n = 0 := by
        rw [Preadditive.sub_comp, hn, comp_bd, sub_self]
      exact ConcreteCategory.congr_hom (congrArg (fun a => a.app (M (n + 1))) this) (F (n + 1)).gen)
    rw [FreeOn.desc_gen, htpyGen]
    exact (congrArg _ (dif_pos e)).trans e.choose_spec
  refine ⟨z, fun n => step n ?_⟩
  induction n with
  | zero => rw [Category.assoc, z]
  | succ n ih =>
    rw [Category.assoc, eq_sub_iff_add_eq.mpr (step n ih), Preadditive.comp_sub,
      ← Category.assoc (bd S _ _) (bd S _ _), bd_bd, Limits.zero_comp, sub_zero]

include F in
/-- Under the hypotheses of `htpy_spec`, a natural map is zero on homology. -/
theorem homologyMap_eq_zero
    (h0 : ∃ w, (bd T 1 0).app (M 0) w = (comp φ 0).app (M 0) (F 0).gen)
    (ex : ∀ n (z : (deg T (n + 1)).obj (M (n + 1))), (bd T (n + 1) n).app _ z = 0 →
      ∃ w, (bd T (n + 2) (n + 1)).app _ w = z) (X : 𝒞) (n : ℕ) :
    HomologicalComplex.homologyMap (φ.app X) n = 0 := by
  obtain ⟨a, b⟩ := htpy_spec M F φ h0 ex
  let h (i j : ℕ) (hij : (ComplexShape.down ℕ).Rel j i) : (S.obj X).X i ⟶ (T.obj X).X j :=
    (htpy M F φ i).app X ≫ eqToHom (congrArg (T.obj X).X hij)
  have e : φ.app X = Homotopy.nullHomotopicMap' h := by
    ext1 n
    cases n with
    | zero =>
      rw [Homotopy.nullHomotopicMap'_f_of_not_rel_left (k₁ := 1) (k₀ := 0) rfl (by simp)]
      exact ((congrArg (· ≫ _) (Category.comp_id _)).trans (congrArg (fun t => t.app X) a)).symm
    | succ n =>
      refine Eq.symm ((Homotopy.nullHomotopicMap'_f (k₂ := n + 2) (k₁ := n + 1) (k₀ := n) rfl rfl
        h).trans (Eq.trans ?_ (congrArg (fun t => t.app X) (b n))))
      refine (add_comm _ _).trans ?_
      exact congrArg₂ (· + ·) (congrArg (· ≫ _) (Category.comp_id _))
        (congrArg (_ ≫ ·) (Category.comp_id _))
  have H : Homotopy (φ.app X) 0 := (Homotopy.ofEq e).trans (Homotopy.nullHomotopy' h)
  rw [H.homologyMap_eq, HomologicalComplex.homologyMap_zero]

end AcyclicModels
