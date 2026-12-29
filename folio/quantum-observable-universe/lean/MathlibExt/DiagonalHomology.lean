import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.CategoryTheory.Abelian.FunctorCategory
import MathlibExt.SimplicialHomotopyChain

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The homology of the diagonal of a bisimplicial module

A bisimplicial module `A` has columns `A_p`, which are simplicial modules, and a diagonal
`n ↦ A_{n,n}`.

* `Bisimplicial.eq_zero_of_eigen`: let `T` be an endomorphism of `A` that acts on the homology of
  degree `q` of each column as a scalar `c q`. If `x` is a homology class of degree `m` of the
  diagonal with `T x = l • x`, and `l - c q` is invertible for `q ≤ m`, then `x = 0`.
* `Bisimplicial.eq_zero_of_columns`: if the columns have no homology, neither has the diagonal.

The proof is by induction on `m`. Adding a vertex in the direction of `p` gives a bisimplicial module
`dec A` that maps onto `A`; its diagonal has the homology of the column `A_0`, and the columns of the
kernel are direct summands of columns of `A`.
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial MathlibExt.SimplicialHomotopyChain

universe v u

namespace SimplexCategory

/-- The functor `[n] ↦ [n + 1]` that adds an initial vertex. -/
def addVertex : SimplexCategory ⥤ SimplexCategory where
  obj n := ⦋n.len + 1⦌
  map f := Hom.mk ⟨Fin.cases 0 fun i => (f.toOrderHom i).succ, fun i j hij => by
    induction i using Fin.cases with
    | zero => exact Fin.zero_le _
    | succ i =>
      induction j using Fin.cases with
      | zero => exact absurd hij (not_le.2 (Fin.succ_pos i))
      | succ j => exact Fin.succ_le_succ_iff.2 (f.toOrderHom.monotone (Fin.succ_le_succ_iff.1 hij))⟩
  map_id _ := by
    ext i : 3
    induction i using Fin.cases <;> rfl
  map_comp f g := by
    ext i : 3
    induction i using Fin.cases <;> rfl

theorem addVertex_map_zero {m n : SimplexCategory} (f : m ⟶ n) :
    (addVertex.map f).toOrderHom 0 = 0 := rfl

theorem addVertex_map_succ {m n : SimplexCategory} (f : m ⟶ n) (i : Fin (m.len + 1)) :
    (addVertex.map f).toOrderHom i.succ = (f.toOrderHom i).succ := rfl

/-- The inclusion of the old vertices. -/
def toAddVertex : 𝟭 SimplexCategory ⟶ addVertex where
  app _ := Hom.mk ⟨Fin.succ, fun _ _ h => Fin.succ_le_succ_iff.2 h⟩
  naturality _ _ _ := rfl

/-- The new vertex. -/
def newVertex (n : SimplexCategory) : ⦋0⦌ ⟶ addVertex.obj n :=
  SimplexCategory.const ⦋0⦌ (addVertex.obj n) 0

/-- The endomorphism of `[n + 1]` that keeps the vertices over `1` and collapses the others to the
new vertex. -/
def collapse {n : SimplexCategory} (s : n ⟶ ⦋1⦌) : addVertex.obj n ⟶ addVertex.obj n :=
  Hom.mk ⟨Fin.cases 0 fun i => if s.toOrderHom i = 1 then i.succ else 0, fun i j hij => by
    induction i using Fin.cases with
    | zero => exact Fin.zero_le _
    | succ i =>
      induction j using Fin.cases with
      | zero => exact absurd hij (not_le.2 (Fin.succ_pos i))
      | succ j =>
        have h := s.toOrderHom.monotone (Fin.succ_le_succ_iff.1 hij)
        simp only [Fin.cases_succ]
        by_cases hi : s.toOrderHom i = 1
        · have hj : s.toOrderHom j = 1 := le_antisymm (Fin.le_last _) (hi ▸ h)
          rw [if_pos hi, if_pos hj]
          exact hij
        · rw [if_neg hi]
          exact Fin.zero_le _⟩

theorem collapse_succ {n : SimplexCategory} (s : n ⟶ ⦋1⦌) (i : Fin (n.len + 1)) :
    (collapse s).toOrderHom i.succ = if s.toOrderHom i = 1 then i.succ else 0 := rfl

theorem map_collapse {m n : SimplexCategory} (f : m ⟶ n) (s : n ⟶ ⦋1⦌) :
    addVertex.map f ≫ collapse s = collapse (f ≫ s) ≫ addVertex.map f := by
  ext i : 3
  induction i using Fin.cases with
  | zero => rfl
  | succ i =>
    change (collapse s).toOrderHom ((addVertex.map f).toOrderHom i.succ) =
      (addVertex.map f).toOrderHom ((collapse (f ≫ s)).toOrderHom i.succ)
    rw [addVertex_map_succ, collapse_succ, collapse_succ]
    change _ = (addVertex.map f).toOrderHom (if s.toOrderHom (f.toOrderHom i) = 1 then _ else _)
    split_ifs
    · rfl
    · rfl

theorem collapse_one (n : SimplexCategory) : collapse (SimplexCategory.const n ⦋1⦌ 1) = 𝟙 _ := by
  ext i : 3
  induction i using Fin.cases <;> rfl

theorem collapse_zero (n : SimplexCategory) : collapse (SimplexCategory.const n ⦋1⦌ 0) =
    SimplexCategory.const _ _ 0 := by
  ext i : 3
  induction i using Fin.cases <;> rfl

end SimplexCategory

namespace MathlibExt.SimplicialHomotopyChain

variable {C : Type u} [Category.{v} C] {X Y : SimplicialObject C}

/-- The map `[n + 1] ⟶ [1]` that sends `i` to `1` when `j < i`. -/
def step {n : ℕ} (j : Fin (n + 1)) : (⦋n + 1⦌ : SimplexCategory) ⟶ ⦋1⦌ :=
  SimplexCategory.Hom.mk ⟨fun i => if (j : ℕ) < i then 1 else 0, fun a b h => by
    have h' : (a : ℕ) ≤ b := h
    dsimp only
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact Fin.zero_le _
    · exact le_rfl⟩

theorem step_apply {n : ℕ} (j : Fin (n + 1)) (i : Fin (n + 2)) :
    (step j).toOrderHom i = if (j : ℕ) < i then 1 else 0 := rfl

/-- A simplicial homotopy, from maps `X_n ⟶ Y_n` indexed by the simplices of the interval. -/
def SimplicialHomotopy.ofInterval
    (H : ∀ (n : SimplexCategory) (_ : n ⟶ ⦋1⦌), X.obj (op n) ⟶ Y.obj (op n))
    (hH : ∀ {m n : SimplexCategory} (f : m ⟶ n) (s : n ⟶ ⦋1⦌),
      H n s ≫ Y.map f.op = X.map f.op ≫ H m (f ≫ s)) (f g : X ⟶ Y)
    (hf : ∀ n, H n (SimplexCategory.const n ⦋1⦌ 1) = f.app (op n))
    (hg : ∀ n, H n (SimplexCategory.const n ⦋1⦌ 0) = g.app (op n)) : SimplicialHomotopy f g := by
  have key : ∀ (n : ℕ) (j : Fin (n + 1)) (i : Fin (n + 2)),
      (X.map (SimplexCategory.σ j).op ≫ H ⦋n + 1⦌ (step j)) ≫ Y.δ i =
        X.map (SimplexCategory.δ i ≫ SimplexCategory.σ j).op ≫
          H ⦋n⦌ (SimplexCategory.δ i ≫ step j) := by
    intro n j i
    rw [Category.assoc, SimplicialObject.δ, hH, ← Category.assoc, ← X.map_comp, ← op_comp]
  refine
    { h := fun n j => X.map (SimplexCategory.σ j).op ≫ H ⦋n + 1⦌ (step j)
      face_zero := fun n => ?_
      face_last := fun n => ?_
      face_succ := fun n j => ?_
      face_lt := fun n i j hij => ?_
      face_gt := fun n i j hij => ?_ }
  · have e : SimplexCategory.δ 0 ≫ step (0 : Fin (n + 1)) = SimplexCategory.const _ _ 1 := by
      ext i : 3
      change (if (0 : ℕ) < (Fin.succAbove 0 i : Fin (n + 2)) then (1 : Fin 2) else 0) = 1
      rw [if_pos (by simp)]
    rw [key, e, hf, ← Fin.castSucc_zero, SimplexCategory.δ_comp_σ_self, op_id, X.map_id,
      Category.id_comp]
  · have e : SimplexCategory.δ (Fin.last (n + 1)) ≫ step (Fin.last n) =
        SimplexCategory.const _ _ 0 := by
      ext i : 3
      change (if (n : ℕ) < (Fin.succAbove (Fin.last (n + 1)) i : Fin (n + 2)) then
        (1 : Fin 2) else 0) = 0
      rw [Fin.succAbove_last]
      exact if_neg (Nat.not_lt.2 (Nat.lt_succ_iff.1 i.2))
    rw [key, e, hg, ← Fin.succ_last, SimplexCategory.δ_comp_σ_succ, op_id, X.map_id,
      Category.id_comp]
  · have e : SimplexCategory.δ j.succ.castSucc ≫ step j.succ =
        SimplexCategory.δ j.succ.castSucc ≫ step j.castSucc := by
      ext i : 3
      have h : Fin.succAbove j.succ.castSucc i ≠ j.succ.castSucc := Fin.succAbove_ne _ _
      have h' : ((Fin.succAbove j.succ.castSucc i : Fin (n + 2)) : ℕ) ≠ j + 1 :=
        fun e => h (Fin.ext e)
      change (if (j : ℕ) + 1 < (Fin.succAbove j.succ.castSucc i : Fin (n + 2)) then
        (1 : Fin 2) else 0) =
          if (j : ℕ) < (Fin.succAbove j.succ.castSucc i : Fin (n + 2)) then 1 else 0
      exact if_congr (by omega) rfl rfl
    rw [key, key, e, SimplexCategory.δ_comp_σ_self, ← Fin.succ_castSucc,
      SimplexCategory.δ_comp_σ_succ]
  · have e : SimplexCategory.δ i.castSucc ≫ step j.succ = step j := by
      ext l : 3
      change (if (j : ℕ) + 1 < (Fin.succAbove i.castSucc l : Fin (n + 3)) then (1 : Fin 2) else 0) =
        if (j : ℕ) < l then 1 else 0
      refine if_congr ?_ rfl rfl
      simp only [Fin.succAbove, Fin.lt_def]
      split_ifs with h
      all_goals (simp at h ⊢; try omega)
    rw [key, e, SimplexCategory.δ_comp_σ_of_le (Fin.le_def.2 hij), op_comp, X.map_comp,
      Category.assoc]
    rfl
  · have e : SimplexCategory.δ i.succ ≫ step j.castSucc = step j := by
      ext l : 3
      change (if (j : ℕ) < (Fin.succAbove i.succ l : Fin (n + 3)) then (1 : Fin 2) else 0) =
        if (j : ℕ) < l then 1 else 0
      refine if_congr ?_ rfl rfl
      simp only [Fin.succAbove, Fin.lt_def]
      split_ifs with h
      all_goals (simp at h ⊢; try omega)
    rw [key, e, SimplexCategory.δ_comp_σ_of_gt (Fin.lt_def.2 hij), op_comp, X.map_comp,
      Category.assoc]
    rfl

end MathlibExt.SimplicialHomotopyChain

namespace Bisimplicial

section General

variable {C : Type u} [Category.{v} C]

/-- The diagonal `n ↦ A_{n,n}` of a bisimplicial object. -/
def diag : SimplicialObject (SimplicialObject C) ⥤ SimplicialObject C where
  obj A :=
    { obj := fun n => (A.obj n).obj n
      map := fun f => (A.map f).app _ ≫ (A.obj _).map f
      map_id := fun n => by rw [A.map_id, (A.obj n).map_id]; exact Category.comp_id _
      map_comp := fun f g => by
        rw [A.map_comp, NatTrans.comp_app, (A.obj _).map_comp, Category.assoc, Category.assoc,
          NatTrans.naturality_assoc] }
  map φ :=
    { app := fun n => (φ.app n).app n
      naturality := fun m n f => by
        change ((_ ≫ _) ≫ _ : _ ⟶ _) = _ ≫ _ ≫ _
        rw [Category.assoc, NatTrans.naturality, ← Category.assoc, ← Category.assoc,
          ← NatTrans.comp_app, ← NatTrans.comp_app, φ.naturality] }

/-- The bisimplicial object `(p, q) ↦ A_{p + 1, q}`. -/
def dec : SimplicialObject (SimplicialObject C) ⥤ SimplicialObject (SimplicialObject C) :=
  (Functor.whiskeringLeft _ _ _).obj SimplexCategory.addVertex.op

/-- The map `dec A ⟶ A` that forgets the new vertex. -/
def decTo (A : SimplicialObject (SimplicialObject C)) : dec.obj A ⟶ A :=
  Functor.whiskerRight (NatTrans.op SimplexCategory.toAddVertex) A

theorem decTo_naturality {A B : SimplicialObject (SimplicialObject C)} (φ : A ⟶ B) :
    dec.map φ ≫ decTo B = decTo A ≫ φ := by
  refine NatTrans.ext (funext fun n => ?_)
  exact (φ.naturality _).symm

/-- The map from the diagonal of `dec A` to the column `A_0`. -/
def toColumn (A : SimplicialObject (SimplicialObject C)) : diag.obj (dec.obj A) ⟶ A.obj (op ⦋0⦌) where
  app n := (A.map (SimplexCategory.newVertex n.unop).op).app n
  naturality m n f := by
    change ((A.map _).app _ ≫ (A.obj _).map f) ≫ _ = _
    rw [Category.assoc, NatTrans.naturality, ← Category.assoc, ← NatTrans.comp_app, ← A.map_comp]
    rfl

/-- The map from the column `A_0` to the diagonal of `dec A`. -/
def ofColumn (A : SimplicialObject (SimplicialObject C)) : A.obj (op ⦋0⦌) ⟶ diag.obj (dec.obj A) where
  app n := (A.map (SimplexCategory.const (SimplexCategory.addVertex.obj n.unop) ⦋0⦌ 0).op).app n
  naturality m n f := by
    change _ = _ ≫ (A.map _).app _ ≫ (A.obj _).map f
    rw [← Category.assoc, ← NatTrans.comp_app, ← A.map_comp, NatTrans.naturality]
    rfl

theorem ofColumn_toColumn (A : SimplicialObject (SimplicialObject C)) :
    ofColumn A ≫ toColumn A = 𝟙 _ := by
  refine NatTrans.ext (funext fun n => ?_)
  change (A.map _).app n ≫ (A.map _).app n = _
  rw [← NatTrans.comp_app, ← A.map_comp, ← op_comp]
  have : SimplexCategory.newVertex n.unop ≫
      SimplexCategory.const (SimplexCategory.addVertex.obj n.unop) ⦋0⦌ 0 = 𝟙 _ := by
    ext i : 3
    exact Subsingleton.elim (α := Fin 1) _ _
  rw [this, op_id, A.map_id]

/-- The identity of the diagonal of `dec A` is homotopic to the collapse onto the column `A_0`. -/
def decHomotopy (A : SimplicialObject (SimplicialObject C)) :
    SimplicialHomotopy (𝟙 (diag.obj (dec.obj A))) (toColumn A ≫ ofColumn A) :=
  SimplicialHomotopy.ofInterval
    (fun n s => (A.map (SimplexCategory.collapse s).op).app (op n))
    (fun {m n} f s => by
      change (A.map _).app _ ≫ (A.map _).app _ ≫ (A.obj _).map _ =
        ((A.map _).app _ ≫ (A.obj _).map _) ≫ (A.map _).app _
      rw [Category.assoc, NatTrans.naturality, ← Category.assoc, ← Category.assoc,
        ← NatTrans.comp_app, ← NatTrans.comp_app, ← A.map_comp, ← A.map_comp]
      change (A.map ((SimplexCategory.addVertex.map f ≫ SimplexCategory.collapse s).op)).app _ ≫ _ =
        _
      rw [SimplexCategory.map_collapse]
      rfl) _ _
    (fun n => by
      change (A.map (SimplexCategory.collapse _).op).app _ = _
      rw [SimplexCategory.collapse_one, op_id, A.map_id]
      rfl)
    (fun n => by
      change (A.map (SimplexCategory.collapse _).op).app _ = _
      rw [SimplexCategory.collapse_zero]
      change _ = (A.map _).app _ ≫ (A.map _).app _
      rw [← NatTrans.comp_app, ← A.map_comp, ← op_comp]
      rfl)

end General

section Homology

open AlgebraicTopology

variable {k : Type u} [Ring k]

/-- The homology of a simplicial module. -/
noncomputable abbrev hom (n : ℕ) : SimplicialObject (ModuleCat.{v} k) ⥤ ModuleCat.{v} k :=
  alternatingFaceMapComplex _ ⋙ HomologicalComplex.homologyFunctor _ _ n

theorem hom_map_eq {X Y : SimplicialObject (ModuleCat.{v} k)} {f g : X ⟶ Y}
    (H : SimplicialHomotopy f g) (n : ℕ) : (hom n).map f = (hom n).map g :=
  H.homotopy.homologyMap_eq n

theorem toColumn_injective (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) (n : ℕ) :
    Function.Injective ((hom n).map (toColumn A)) := by
  refine Function.LeftInverse.injective (g := (hom n).map (ofColumn A)) fun x => ?_
  have := hom_map_eq (decHomotopy A) n
  rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_comp] at this
  exact (ConcreteCategory.congr_hom this x).symm

noncomputable instance {C : Type*} [Category C] [Abelian C] : Abelian (SimplicialObject C) :=
  inferInstanceAs (Abelian (SimplexCategoryᵒᵖ ⥤ C))

section Evaluation

variable (C : Type*) [Category C] [Abelian C] (n : SimplexCategoryᵒᵖ)

/-- Evaluation of simplicial objects. -/
abbrev ev : SimplicialObject C ⥤ C := (evaluation _ _).obj n

instance : (ev C n).PreservesZeroMorphisms := ⟨fun _ _ => rfl⟩

noncomputable instance : PreservesFiniteLimits (ev C n) :=
  ⟨fun J _ _ => inferInstanceAs (PreservesLimitsOfShape J ((evaluation SimplexCategoryᵒᵖ C).obj n))⟩

noncomputable instance : PreservesFiniteColimits (ev C n) :=
  ⟨fun J _ _ => inferInstanceAs (PreservesColimitsOfShape J ((evaluation SimplexCategoryᵒᵖ C).obj n))⟩

end Evaluation

instance (n : SimplexCategoryᵒᵖ) (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) :
    IsSplitEpi ((decTo A).app n) :=
  ⟨⟨{ section_ := A.map (SimplexCategory.σ (n := n.unop.len) 0).op
      id := by
        change A.map _ ≫ A.map _ = _
        rw [← A.map_comp, ← A.map_id]
        exact congrArg A.map (congrArg Quiver.Hom.op
          (SimplexCategory.δ_comp_σ_self (n := n.unop.len) (i := 0))) }⟩⟩

instance (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) : Epi (decTo A) :=
  NatTrans.epi_of_epi_app _

/-- The exact sequence of the kernel of `dec A ⟶ A`. -/
noncomputable def decSeq (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) :
    ShortComplex (SimplicialObject (SimplicialObject (ModuleCat.{v} k))) :=
  ShortComplex.mk (kernel.ι (decTo A)) (decTo A) (kernel.condition _)

theorem decSeq_shortExact (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) :
    (decSeq A).ShortExact where
  exact := ShortComplex.exact_of_f_is_kernel _ (kernelIsKernel (decTo A))
  mono_f := inferInstanceAs (Mono (kernel.ι _))
  epi_g := inferInstanceAs (Epi (decTo A))

/-- The chains of the diagonal. -/
noncomputable abbrev diagChains :
    SimplicialObject (SimplicialObject (ModuleCat.{v} k)) ⥤ ChainComplex (ModuleCat.{v} k) ℕ :=
  diag ⋙ alternatingFaceMapComplex _

instance : (diagChains (k := k)).PreservesZeroMorphisms := ⟨fun _ _ => by ext; rfl⟩

theorem shortExact_diagChains {S : ShortComplex (SimplicialObject (SimplicialObject
    (ModuleCat.{v} k)))} (hS : S.ShortExact) : (S.map diagChains).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  exact (hS.map_of_exact (ev _ (op ⦋n⦌))).map_of_exact (ev _ (op ⦋n⦌))

/-- The columns of the kernel of `dec A ⟶ A` are direct summands of columns of `A`. -/
theorem kernel_injective (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k)))
    (p : SimplexCategoryᵒᵖ) (n : ℕ) :
    Function.Injective ((hom n).map ((kernel.ι (decTo A)).app p)) := by
  have h : ((decSeq A).map (ev _ p)).ShortExact :=
    (decSeq_shortExact A).map_of_exact _
  have := h.mono_f
  let s := ShortComplex.Splitting.ofExactOfSection _ h.exact (section_ ((decTo A).app p))
    (IsSplitEpi.id _) h.mono_f
  refine Function.LeftInverse.injective (g := (hom n).map s.r) fun x => ?_
  have e : (kernel.ι (decTo A)).app p ≫ s.r = 𝟙 _ := s.f_r
  have e' := congrArg (hom n).map e
  rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_id] at e'
  exact ConcreteCategory.congr_hom e' x

/-- The endomorphism of the kernel of `dec A ⟶ A` induced by an endomorphism of `A`. -/
noncomputable def kernelEnd {A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))}
    (T : A ⟶ A) : kernel (decTo A) ⟶ kernel (decTo A) :=
  kernel.map _ _ (dec.map T) T (decTo_naturality T).symm

theorem kernelEnd_ι {A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))} (T : A ⟶ A) :
    kernelEnd T ≫ kernel.ι _ = kernel.ι _ ≫ dec.map T := kernel.lift_ι _ _ _

/-- The endomorphism of the exact sequence of the kernel. -/
noncomputable def decSeqEnd {A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))}
    (T : A ⟶ A) : decSeq A ⟶ decSeq A where
  τ₁ := kernelEnd T
  τ₂ := dec.map T
  τ₃ := T
  comm₁₂ := kernelEnd_ι T
  comm₂₃ := decTo_naturality T

/-- **Eigenvalues on the diagonal.** Let `T` act on the homology of degree `q` of each column as the
scalar `c q`. A class of degree `m` of the diagonal on which `T` acts as a scalar `l`, with `l - c q`
invertible for `q ≤ m`, is zero. -/
theorem eq_zero_of_eigen {k : Type u} [CommRing k] (c : ℕ → k) (l : k) (m : ℕ)
    (hl : ∀ q ≤ m, IsUnit (l - c q))
    (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k))) (T : A ⟶ A)
    (hT : ∀ p, ∀ q ≤ m, ∀ y : (hom q).obj (A.obj p), (hom q).map (T.app p) y = c q • y)
    (x : (hom m).obj (diag.obj A)) (hx : (hom m).map (diag.map T) x = l • x) : x = 0 := by
  induction m using Nat.strong_induction_on generalizing A with
  | _ m ih =>
  let S := (decSeq A).map diagChains
  have hS : S.ShortExact := shortExact_diagChains (decSeq_shortExact A)
  let φ : S ⟶ S := diagChains.mapShortComplex.map (decSeqEnd T)
  -- a class that comes from `dec A` is a class of the column `A_0`, up to isomorphism
  have lift : ∀ y : (hom m).obj (diag.obj (dec.obj A)),
      (hom m).map (diag.map (decTo A)) y = x → x = 0 := by
    intro y hy
    have h1 : (hom m).map (diag.map (dec.map T)) y = c m • y := by
      refine toColumn_injective A m ?_
      rw [map_smul, ← hT _ m le_rfl, ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
        ← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp]
      congr 3
      refine NatTrans.ext (funext fun n => ?_)
      exact (congrArg (fun a => a.app n) (T.naturality _)).symm
    have h2 : (l - c m) • x = 0 := by
      rw [sub_smul, ← hx, ← hy, ← map_smul, ← h1, ← ConcreteCategory.comp_apply,
        ← ConcreteCategory.comp_apply, ← CategoryTheory.Functor.map_comp,
        ← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp,
        ← CategoryTheory.Functor.map_comp, decTo_naturality, sub_self]
    exact (hl m le_rfl).smul_eq_zero.1 h2
  cases m with
  | zero =>
    have : Epi S.g := hS.epi_g
    have := HomologicalComplex.epi_homologyMap_of_epi_of_not_rel S.g 0 (by simp)
    obtain ⟨y, hy⟩ := (ModuleCat.epi_iff_surjective _).1 this x
    exact lift y hy
  | succ m =>
    have hd : hS.δ (m + 1) m rfl x = 0 := by
      refine ih m (Nat.lt_succ_self m) (fun q hq => hl q (hq.trans (Nat.le_succ m))) (kernel (decTo A)) (kernelEnd T)
        (fun p q hq y => ?_) _ ?_
      · refine kernel_injective A p q ?_
        rw [map_smul, ← ConcreteCategory.comp_apply, ← CategoryTheory.Functor.map_comp,
          ← NatTrans.comp_app, kernelEnd_ι, NatTrans.comp_app, CategoryTheory.Functor.map_comp,
          ConcreteCategory.comp_apply]
        exact hT _ q (hq.trans (Nat.le_succ m)) _
      · have := HomologicalComplex.HomologySequence.δ_naturality φ hS hS (m + 1) m rfl
        refine (ConcreteCategory.congr_hom this x).trans ?_
        refine (congrArg (hS.δ (m + 1) m rfl) hx).trans ?_
        exact map_smul (hS.δ (m + 1) m rfl).hom _ _
    obtain ⟨y, hy⟩ := (ShortComplex.moduleCat_exact_iff _).1
      (hS.homology_exact₃ (m + 1) m rfl) x hd
    exact lift y hy

/-- If the columns have no homology in degrees `≤ m`, the diagonal has none in degree `m`. -/
theorem eq_zero_of_columns {k : Type u} [CommRing k] (m : ℕ)
    (A : SimplicialObject (SimplicialObject (ModuleCat.{v} k)))
    (hA : ∀ p, ∀ q ≤ m, ∀ y : (hom q).obj (A.obj p), y = 0) (x : (hom m).obj (diag.obj A)) :
    x = 0 :=
  eq_zero_of_eigen 0 1 m (fun _ _ => by simp) A (𝟙 A) (fun p q hq y => by
    rw [hA p q hq y, map_zero, smul_zero]) x (by
    rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id, one_smul]; rfl)

end Homology

end Bisimplicial
