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

/-- An element that solves `P` whenever `P` has a solution. -/
theorem exists_imp_solution {α : Type*} (P : α → Prop) (a₀ : α) : ∃ w, (∃ w', P w') → P w := by
  by_cases h : ∃ w', P w'
  · obtain ⟨w, hw⟩ := h
    exact ⟨w, fun _ => hw⟩
  · exact ⟨a₀, fun h' => absurd h' h⟩

/-- The values on the generators of the homotopy, chosen by induction on the degree. -/
noncomputable def htpyGen : ∀ n, (deg T (n + 1)).obj (M n)
  | 0 => (exists_imp_solution
      (fun w => (bd T 1 0).app (M 0) w = (comp φ 0).app (M 0) (F 0).gen) 0).choose
  | n + 1 => (exists_imp_solution (fun w => (bd T (n + 2) (n + 1)).app (M (n + 1)) w =
      (comp φ (n + 1) - bd S (n + 1) n ≫ (F n).desc (htpyGen n)).app (M (n + 1)) (F (n + 1)).gen)
      0).choose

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
    rw [FreeOn.desc_gen, htpyGen]
    exact (exists_imp_solution _ 0).choose_spec h0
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
    exact (exists_imp_solution _ 0).choose_spec e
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

/-! ## Families of models, and the existence half

Here each degree may be free on a family of models, and the choices are made from the exactness
hypotheses, with no decidability. -/

namespace AcyclicModels

universe w'

variable {𝒞 : Type u} [Category.{v} 𝒞] {k : Type w} [Ring k]

/-- `S : 𝒞 ⥤ ModuleCat k` is free on the family of models `M i`, with generators `gen i`: for every
object `X` the elements `S f (gen i)`, for `i` and `f : M i ⟶ X`, are a basis of `S X`. -/
structure FreeOnFamily (S : 𝒞 ⥤ ModuleCat.{max v w} k) {ι : Type w'} (M : ι → 𝒞) where
  /-- The generators. -/
  gen (i : ι) : S.obj (M i)
  /-- The basis. -/
  basis (X : 𝒞) : Module.Basis (Σ i, M i ⟶ X) k (S.obj X)
  basis_apply (X : 𝒞) (i : ι) (f : M i ⟶ X) : basis X ⟨i, f⟩ = S.map f (gen i)

namespace FreeOnFamily

variable {S T : 𝒞 ⥤ ModuleCat.{max v w} k} {ι : Type w'} {M : ι → 𝒞} (F : FreeOnFamily S M)

/-- The natural transformation that sends each generator to a given element. -/
noncomputable def desc (t : ∀ i, T.obj (M i)) : S ⟶ T where
  app X := ModuleCat.ofHom ((F.basis X).constr ℕ fun f => T.map f.2 (t f.1))
  naturality X Y g := ModuleCat.hom_ext <| (F.basis X).ext fun f => by
    have h : S.map g (F.basis X f) = F.basis Y ⟨f.1, f.2 ≫ g⟩ := by
      rw [F.basis_apply, F.basis_apply, S.map_comp]; rfl
    change (F.basis Y).constr ℕ (fun f => T.map f.2 (t f.1)) (S.map g (F.basis X f)) =
      T.map g ((F.basis X).constr ℕ (fun f => T.map f.2 (t f.1)) (F.basis X f))
    rw [h, Module.Basis.constr_basis, Module.Basis.constr_basis, T.map_comp]; rfl

theorem gen_eq (i : ι) : F.gen i = F.basis (M i) ⟨i, 𝟙 _⟩ := by
  rw [F.basis_apply, S.map_id]; rfl

theorem desc_gen (t : ∀ i, T.obj (M i)) (i : ι) : (F.desc t).app (M i) (F.gen i) = t i := by
  change (F.basis (M i)).constr ℕ (fun f => T.map f.2 (t f.1)) (F.gen i) = t i
  rw [F.gen_eq, Module.Basis.constr_basis, T.map_id]; rfl

include F in
/-- Natural transformations that agree on the generators are equal. -/
theorem hom_ext {a b : S ⟶ T} (h : ∀ i, a.app (M i) (F.gen i) = b.app (M i) (F.gen i)) :
    a = b := by
  ext X : 2
  refine ModuleCat.hom_ext ((F.basis X).ext fun f => ?_)
  rw [F.basis_apply]
  have e (c : S ⟶ T) : c.app X (S.map f.2 (F.gen f.1)) = T.map f.2 (c.app _ (F.gen f.1)) :=
    ConcreteCategory.congr_hom (c.naturality f.2) (F.gen f.1)
  exact (e a).trans ((congrArg _ (h f.1)).trans (e b).symm)

theorem desc_comp {U : 𝒞 ⥤ ModuleCat.{max v w} k} (t : ∀ i, T.obj (M i)) (g : T ⟶ U) (r : S ⟶ U)
    (h : ∀ i, g.app (M i) (t i) = r.app (M i) (F.gen i)) : F.desc t ≫ g = r := by
  refine F.hom_ext fun i => ?_
  have e : (F.desc t ≫ g).app (M i) (F.gen i) = g.app (M i) ((F.desc t).app (M i) (F.gen i)) :=
    rfl
  rw [e, F.desc_gen]
  exact h i

end FreeOnFamily

/-- A module free on one model is free on a family with one member. -/
noncomputable def FreeOn.toFamily {S : 𝒞 ⥤ ModuleCat.{max v w} k} {M : 𝒞} (F : FreeOn S M) :
    FreeOnFamily S (fun _ : PUnit.{w' + 1} => M) where
  gen _ := F.gen
  basis X := (F.basis X).reindex (Equiv.uniqueSigma (fun _ : PUnit.{w' + 1} => M ⟶ X)).symm
  basis_apply X i f := by
    rw [Module.Basis.reindex_apply, Equiv.symm_symm]
    exact F.basis_apply X f

variable {S T : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ}

/-- A natural chain map, from natural maps in each degree that commute with the boundary. -/
noncomputable def ofDeg (c : ∀ n, deg S n ⟶ deg T n)
    (hc : ∀ n, c (n + 1) ≫ bd T (n + 1) n = bd S (n + 1) n ≫ c n) : S ⟶ T where
  app X :=
    { f := fun n => (c n).app X
      comm' := fun i j (hij : j + 1 = i) => by
        subst hij
        exact congrArg (fun t => t.app X) (hc j) }
  naturality X Y g := by
    ext n : 1
    exact (c n).naturality g

theorem ofDeg_comp (c : ∀ n, deg S n ⟶ deg T n)
    (hc : ∀ n, c (n + 1) ≫ bd T (n + 1) n = bd S (n + 1) n ≫ c n) (n : ℕ) :
    comp (ofDeg c hc) n = c n := rfl

variable {ι : ℕ → Type w'} (M : ∀ n, ι n → 𝒞) (F : ∀ n, FreeOnFamily (deg S n) (M n))

/-- Exactness of `T` in positive degrees on all the models. -/
def ExactOnModels (T : 𝒞 ⥤ ChainComplex (ModuleCat.{max v w} k) ℕ) : Prop :=
  ∀ (m : ℕ) (i : ι m) (n : ℕ) (z : (deg T (n + 1)).obj (M m i)),
    (bd T (n + 1) n).app _ z = 0 → ∃ w, (bd T (n + 2) (n + 1)).app _ w = z

section Existence

variable (c₀ : deg S 0 ⟶ deg T 0)
  (h₁ : ∀ i, ∃ w, (bd T 1 0).app (M 1 i) w = (bd S 1 0 ≫ c₀).app (M 1 i) ((F 1).gen i))
  (ex : ExactOnModels M T)

include ex in
theorem extend_cycle {n : ℕ} (p : (deg S (n + 1) ⟶ deg T (n + 1)) × (deg S (n + 2) ⟶ deg T (n + 2)))
    (hp : p.2 ≫ bd T (n + 2) (n + 1) = bd S (n + 2) (n + 1) ≫ p.1) (i : ι (n + 3)) :
    ∃ w, (bd T (n + 3) (n + 2)).app _ w =
      (bd S (n + 3) (n + 2) ≫ p.2).app (M (n + 3) i) ((F (n + 3)).gen i) := by
  refine ex (n + 3) i (n + 1) _ ?_
  have : (bd S (n + 3) (n + 2) ≫ p.2) ≫ bd T (n + 2) (n + 1) = 0 := by
    rw [Category.assoc, hp, ← Category.assoc, bd_bd, Limits.zero_comp]
  exact ConcreteCategory.congr_hom (congrArg (fun a => a.app (M (n + 3) i)) this) _

/-- The pairs of maps in degrees `n` and `n + 1` that commute with the boundary. -/
abbrev ExtPair (n : ℕ) := {p : (deg S n ⟶ deg T n) × (deg S (n + 1) ⟶ deg T (n + 1)) //
    p.2 ≫ bd T (n + 1) n = bd S (n + 1) n ≫ p.1}

/-- The first pair. -/
noncomputable def extendZero : ExtPair (S := S) (T := T) 0 :=
  ⟨(c₀, (F 1).desc fun i => (h₁ i).choose),
    (F 1).desc_comp (fun i => (h₁ i).choose) (bd T 1 0) (bd S 1 0 ≫ c₀)
      fun i => (h₁ i).choose_spec⟩

include ex in
theorem extend_cycle' {n : ℕ} (P : ExtPair (S := S) (T := T) n) (i : ι (n + 2)) :
    ∃ w, (bd T (n + 2) (n + 1)).app _ w =
      (bd S (n + 2) (n + 1) ≫ P.1.2).app (M (n + 2) i) ((F (n + 2)).gen i) := by
  cases n with
  | zero =>
    refine ex 2 i 0 _ ?_
    have : (bd S 2 1 ≫ P.1.2) ≫ bd T 1 0 = 0 := by
      rw [Category.assoc, P.2, ← Category.assoc, bd_bd, Limits.zero_comp]
    exact ConcreteCategory.congr_hom (congrArg (fun a => a.app (M 2 i)) this) _
  | succ m => exact extend_cycle M F ex P.1 P.2 i

/-- The next pair. -/
noncomputable def extendStep {n : ℕ} (P : ExtPair (S := S) (T := T) n) :
    ExtPair (S := S) (T := T) (n + 1) :=
  ⟨(P.1.2, (F (n + 2)).desc fun i => (extend_cycle' M F ex P i).choose),
    (F (n + 2)).desc_comp (fun i => (extend_cycle' M F ex P i).choose) (bd T (n + 2) (n + 1))
      (bd S (n + 2) (n + 1) ≫ P.1.2) fun i => (extend_cycle' M F ex P i).choose_spec⟩

/-- The pairs, by induction. -/
noncomputable def extendSeq : ∀ n, ExtPair (S := S) (T := T) n
  | 0 => extendZero M F c₀ h₁
  | n + 1 => extendStep M F ex (extendSeq n)

/-- **Acyclic models, existence.** If the chains of `S` are free on models, `T` is exact in positive
degrees on the models, and `c₀` is a natural map in degree `0` that sends the boundaries of the
generators of degree `1` to boundaries, then `c₀` extends to a natural chain map `S ⟶ T`. -/
noncomputable def extend : S ⟶ T :=
  ofDeg (fun n => (extendSeq M F c₀ h₁ ex n).1.1) fun n => (extendSeq M F c₀ h₁ ex n).2

theorem comp_extend_zero : comp (extend M F c₀ h₁ ex) 0 = c₀ := rfl

end Existence

section Uniqueness

variable (φ : S ⟶ T)
  (h₀ : ∀ i, ∃ w, (bd T 1 0).app (M 0 i) w = (comp φ 0).app (M 0 i) ((F 0).gen i))
  (ex : ExactOnModels M T)

/-- The homotopy in degree `0`. -/
noncomputable def nullH₀ : deg S 0 ⟶ deg T 1 := (F 0).desc fun i => (h₀ i).choose

theorem nullH₀_spec : nullH₀ M F φ h₀ ≫ bd T 1 0 = comp φ 0 :=
  (F 0).desc_comp _ _ _ fun i => (h₀ i).choose_spec

include ex in
theorem null_cycle {n : ℕ} (p : (deg S n ⟶ deg T (n + 1)) × (deg S (n + 1) ⟶ deg T (n + 2)))
    (hp : p.2 ≫ bd T (n + 2) (n + 1) + bd S (n + 1) n ≫ p.1 = comp φ (n + 1)) (i : ι (n + 2)) :
    ∃ w, (bd T (n + 3) (n + 2)).app _ w =
      (comp φ (n + 2) - bd S (n + 2) (n + 1) ≫ p.2).app (M (n + 2) i) ((F (n + 2)).gen i) := by
  refine ex (n + 2) i (n + 1) _ ?_
  have : (comp φ (n + 2) - bd S (n + 2) (n + 1) ≫ p.2) ≫ bd T (n + 2) (n + 1) = 0 := by
    have hp' : p.2 ≫ bd T (n + 2) (n + 1) = comp φ (n + 1) - bd S (n + 1) n ≫ p.1 :=
      eq_sub_of_add_eq hp
    rw [Preadditive.sub_comp, comp_bd, Category.assoc, hp', Preadditive.comp_sub,
      ← Category.assoc, bd_bd, Limits.zero_comp, sub_zero, sub_self]
  exact ConcreteCategory.congr_hom (congrArg (fun a => a.app (M (n + 2) i)) this) _

/-- The pairs of homotopies in degrees `n` and `n + 1` satisfying the homotopy relation in
degree `n + 1`. -/
abbrev NullPair (n : ℕ) := {p : (deg S n ⟶ deg T (n + 1)) × (deg S (n + 1) ⟶ deg T (n + 2)) //
    p.2 ≫ bd T (n + 2) (n + 1) + bd S (n + 1) n ≫ p.1 = comp φ (n + 1)}

include ex in
theorem null_cycle_zero (i : ι 1) : ∃ w, (bd T 2 1).app _ w =
    (comp φ 1 - bd S 1 0 ≫ nullH₀ M F φ h₀).app (M 1 i) ((F 1).gen i) := by
  refine ex 1 i 0 _ ?_
  have : (comp φ 1 - bd S 1 0 ≫ nullH₀ M F φ h₀) ≫ bd T 1 0 = 0 := by
    rw [Preadditive.sub_comp, comp_bd, Category.assoc, nullH₀_spec, sub_self]
  exact ConcreteCategory.congr_hom (congrArg (fun a => a.app (M 1 i)) this) _

/-- The first pair. -/
noncomputable def nullZero : NullPair φ 0 :=
  ⟨(nullH₀ M F φ h₀, (F 1).desc fun i => (null_cycle_zero M F φ h₀ ex i).choose),
    eq_sub_iff_add_eq.1 ((F 1).desc_comp (fun i => (null_cycle_zero M F φ h₀ ex i).choose)
      (bd T 2 1) (comp φ 1 - bd S 1 0 ≫ nullH₀ M F φ h₀)
      fun i => (null_cycle_zero M F φ h₀ ex i).choose_spec)⟩

/-- The next pair. -/
noncomputable def nullStep {n : ℕ} (P : NullPair φ n) : NullPair φ (n + 1) :=
  ⟨(P.1.2, (F (n + 2)).desc fun i => (null_cycle M F φ ex P.1 P.2 i).choose),
    eq_sub_iff_add_eq.1 ((F (n + 2)).desc_comp (fun i => (null_cycle M F φ ex P.1 P.2 i).choose)
      (bd T (n + 3) (n + 2)) (comp φ (n + 2) - bd S (n + 2) (n + 1) ≫ P.1.2) fun i =>
      (null_cycle M F φ ex P.1 P.2 i).choose_spec)⟩

/-- The pairs, by induction. -/
noncomputable def nullSeq : ∀ n, NullPair φ n
  | 0 => nullZero M F φ h₀ ex
  | n + 1 => nullStep M F φ ex (nullSeq n)

include h₀ ex in
/-- **Acyclic models, uniqueness.** Under the hypotheses above, `φ` is zero on homology. -/
theorem homologyMap_eq_zero_family (X : 𝒞) (n : ℕ) :
    HomologicalComplex.homologyMap (φ.app X) n = 0 := by
  let H : ∀ n, deg S n ⟶ deg T (n + 1) := fun n => (nullSeq M F φ h₀ ex n).1.1
  have a : H 0 ≫ bd T 1 0 = comp φ 0 := nullH₀_spec M F φ h₀
  have b : ∀ n, H (n + 1) ≫ bd T (n + 2) (n + 1) + bd S (n + 1) n ≫ H n = comp φ (n + 1) :=
    fun n => (nullSeq M F φ h₀ ex n).2
  let h (i j : ℕ) (hij : (ComplexShape.down ℕ).Rel j i) : (S.obj X).X i ⟶ (T.obj X).X j :=
    (H i).app X ≫ eqToHom (congrArg (T.obj X).X hij)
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
  have H' : Homotopy (φ.app X) 0 := (Homotopy.ofEq e).trans (Homotopy.nullHomotopy' h)
  rw [H'.homologyMap_eq, HomologicalComplex.homologyMap_zero]

end Uniqueness

/-- Two natural chain maps that agree in degree `0` up to boundaries on the generators agree on
homology, when the source is free on models on which the target is exact. -/
theorem homologyMap_eq_of_family (ex : ExactOnModels M T) (a b : S ⟶ T)
    (h₀ : ∀ i, ∃ w, (bd T 1 0).app (M 0 i) w =
      (comp a 0).app (M 0 i) ((F 0).gen i) - (comp b 0).app (M 0 i) ((F 0).gen i))
    (X : 𝒞) (n : ℕ) :
    HomologicalComplex.homologyMap (a.app X) n = HomologicalComplex.homologyMap (b.app X) n := by
  have := homologyMap_eq_zero_family M F (a - b) h₀ ex X n
  rw [NatTrans.app_sub, HomologicalComplex.homologyMap_sub, sub_eq_zero] at this
  exact this

end AcyclicModels
