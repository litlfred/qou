import MathlibExt.VectorChains

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Primitive classes of a simplicial vector space

Let `k` be a quotient of `ℚ`, let `G` be a simplicial module over `k` and `Y = bar G`.

* `SimplicialModule.eq_zero_of_scal`: a class `x` of `H_m(U Y; k)` that is multiplied by `2` under
  the multiplication by `2` of `Y`, and whose image in `H_m(Y)` is zero, is zero.

The kernel `K` of the map from the chains of `U (nerve G_p)` to `nerve G_p` is a bisimplicial module.
Multiplication by `2` acts on the homology of degree `q` of its columns as `2 ^ q`, and this homology
is zero for `q = 1`. So `2` is not an eigenvalue on the homology of the diagonal of `K`.
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Bisimplicial AlgebraicTopology

universe u

namespace SimplicialModule

section Sequence

variable {k : Type u} [Ring k]

theorem shortExact_map {S : ShortComplex (SimplicialObject (ModuleCat.{u} k))} (hS : S.ShortExact) :
    (S.map (alternatingFaceMapComplex _)).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  exact hS.map_of_exact (ev _ (op ⦋n⦌))

/-- In the homology sequence, a class that maps to zero comes from the first term. -/
theorem exists_of_map_eq_zero {S : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ)}
    (hS : S.ShortExact) (n : ℕ) (x : S.X₂.homology n)
    (hx : HomologicalComplex.homologyMap S.g n x = 0) :
    ∃ y, HomologicalComplex.homologyMap S.f n y = x :=
  (ShortComplex.moduleCat_exact_iff _).1 (hS.homology_exact₂ n) x hx

/-- In the homology sequence, a class of the first term that maps to zero comes from the third. -/
theorem exists_δ_of_map_eq_zero {S : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ)}
    (hS : S.ShortExact) (n : ℕ) (x : S.X₁.homology n)
    (hx : HomologicalComplex.homologyMap S.f n x = 0) : ∃ y, hS.δ (n + 1) n rfl y = x :=
  (ShortComplex.moduleCat_exact_iff _).1 (hS.homology_exact₁ (n + 1) n rfl) x hx

/-- An endomorphism that is the identity in degree `0` is the identity on `H_0`. -/
theorem hom_zero_eq {Y : SimplicialObject (ModuleCat.{u} k)} (f : Y ⟶ Y)
    (hf : ∀ y, f.app (op ⦋0⦌) y = y) (x : (hom 0).obj Y) : (hom 0).map f x = x := by
  obtain ⟨y, rfl⟩ := ChainComplex.homologyπ_surjective
    (C := (alternatingFaceMapComplex _).obj Y) 0 x
  refine (ChainComplex.map_homologyπ _ 0 y).trans (congrArg _ ?_)
  refine (ModuleCat.mono_iff_injective (HomologicalComplex.iCycles _ 0)).1 inferInstance ?_
  exact (ChainComplex.iCycles_map _ 0 y).trans (hf _)

end Sequence

variable {k : Type u} [CommRing k] (A : SimplicialObject (SimplicialObject (ModuleCat.{u} k)))

/-- The map from the chains to a bisimplicial module. -/
noncomputable def biEval : A ⋙ free ⟶ A where
  app p := eval (A.obj p)
  naturality _ _ f := eval_naturality (A.map f)

/-- Multiplication by `t` on a bisimplicial module. -/
def biScal (t : k) : A ⟶ A where
  app p := scal t (A.obj p)
  naturality _ _ f := (scal_naturality t (A.map f)).symm

/-- The map of chains induced by the multiplication by `t` on a bisimplicial module. -/
noncomputable def biFreeScal (t : k) : A ⋙ free ⟶ A ⋙ free where
  app p := free.map (scal t (A.obj p))
  naturality _ _ f := by
    change free.map _ ≫ free.map _ = free.map _ ≫ free.map _
    rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, scal_naturality]

theorem biFreeScal_eval (t : k) : biFreeScal A t ≫ biEval A = biEval A ≫ biScal A t :=
  NatTrans.ext (funext fun p => eval_naturality (scal t (A.obj p)))

instance : Epi (biEval A) := by
  have : ∀ p, Epi ((biEval A).app p) := fun p => by
    have : ∀ q, Epi (((biEval A).app p).app q) := fun q =>
      (ModuleCat.epi_iff_surjective _).2 fun y => ⟨Finsupp.single y 1, eval_single _ q y⟩
    exact NatTrans.epi_of_epi_app _
  exact NatTrans.epi_of_epi_app _

/-- The exact sequence of the kernel of the map from the chains. -/
noncomputable def evalSeq : ShortComplex (SimplicialObject (SimplicialObject (ModuleCat.{u} k))) :=
  ShortComplex.mk (kernel.ι (biEval A)) (biEval A) (kernel.condition _)

theorem evalSeq_shortExact : (evalSeq A).ShortExact where
  exact := ShortComplex.exact_of_f_is_kernel _ (kernelIsKernel (biEval A))
  mono_f := inferInstanceAs (Mono (kernel.ι _))
  epi_g := inferInstanceAs (Epi (biEval A))

/-- Multiplication by `t` on the kernel. -/
noncomputable def kernelScal (t : k) : kernel (biEval A) ⟶ kernel (biEval A) :=
  kernel.map _ _ (biFreeScal A t) (biScal A t) (biFreeScal_eval A t).symm

theorem kernelScal_ι (t : k) :
    kernelScal A t ≫ kernel.ι (biEval A) = kernel.ι (biEval A) ≫ biFreeScal A t :=
  kernel.lift_ι _ _ _

/-- Multiplication by `t` on the exact sequence. -/
noncomputable def evalSeqScal (t : k) : evalSeq A ⟶ evalSeq A where
  τ₁ := kernelScal A t
  τ₂ := biFreeScal A t
  τ₃ := biScal A t
  comm₁₂ := kernelScal_ι A t
  comm₂₃ := biFreeScal_eval A t

variable (G : SimplicialObject (ModuleCat.{u} k))

/-- The eigenvalue of the multiplication by `2` in degree `q`. In degree `1` the homology is zero, and
any value would do. -/
def eigenvalue (k : Type u) [CommRing k] (q : ℕ) : k := if q = 1 then 1 else 2 ^ q

/-- Multiplication by `2` on the columns of the kernel. -/
theorem kernelScal_column [Algebra ℚ k] (hk : Function.Surjective (algebraMap ℚ k))
    [IsSemisimpleRing k] (p : SimplexCategoryᵒᵖ) (q : ℕ)
    (y : (hom q).obj ((kernel (biEval (G ⋙ nerve))).obj p)) :
    (hom q).map ((kernelScal (G ⋙ nerve) 2).app p) y = eigenvalue k q • y := by
  let A := G ⋙ nerve
  let ι := (kernel.ι (biEval A)).app p
  have h0 : ((evalSeq A).map (ev _ p)).ShortExact := (evalSeq_shortExact A).map_of_exact _
  have h := shortExact_map h0
  have hc : (kernelScal A 2).app p ≫ ι = ι ≫ free.map (scal 2 (A.obj p)) :=
    congrArg (fun f => f.app p) (kernelScal_ι A 2)
  match q, y with
  | 0, y =>
    rw [eigenvalue, if_neg (by decide), pow_zero, one_smul]
    refine hom_zero_eq _ (fun a => ?_) y
    have := h0.mono_f
    have hi : Function.Injective (ι.app (op ⦋0⦌)) :=
      (ModuleCat.mono_iff_injective _).1 (inferInstanceAs (Mono ((ev _ (op ⦋0⦌)).map ι)))
    refine hi ?_
    refine (ConcreteCategory.congr_hom (congrArg (fun f => f.app (op ⦋0⦌)) hc) a).trans ?_
    have hs : (scal 2 (A.obj p)).app (op ⦋0⦌) = 𝟙 _ := by
      refine ModuleCat.hom_ext (LinearMap.ext fun c => ?_)
      have hz : ∀ c : cocycles (k := k) (G.obj p) 0, c = 0 := fun c =>
        Subtype.ext (funext fun i => funext fun j => by
          rw [Subsingleton.elim (α := Fin 1) i 0, Subsingleton.elim (α := Fin 1) j 0]
          exact add_eq_left.1 (c.2 0 0 0))
      exact (hz _).trans (hz _).symm
    have ht : (free.map (scal 2 (A.obj p))).app (op ⦋0⦌) = 𝟙 _ :=
      (congrArg (forget _ ⋙ ModuleCat.free k).map hs).trans (CategoryTheory.Functor.map_id _ _)
    exact ConcreteCategory.congr_hom ht (ι.app (op ⦋0⦌) a)
  | 1, y =>
    have h1 : (hom 1).map ι y = 0 := by
      refine eq_zero_of_eval_one hk (G.obj p) _ ?_
      have hz : ι ≫ (biEval A).app p = 0 := congrArg (fun f => f.app p) (kernel.condition (biEval A))
      have := ConcreteCategory.congr_hom (congrArg (hom 1).map hz) y
      rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_zero] at this
      exact this
    obtain ⟨w, rfl⟩ := exists_δ_of_map_eq_zero h 1 y h1
    have hw : w = 0 := nerve_eq_zero (G.obj p) 0 w
    rw [hw, map_zero, map_zero, smul_zero]
  | q + 2, y =>
    have inj : ∀ a : (hom (q + 2)).obj ((kernel (biEval A)).obj p),
        (hom (q + 2)).map ι a = 0 → a = 0 := fun a ha => by
      obtain ⟨w, rfl⟩ := exists_δ_of_map_eq_zero h (q + 2) a ha
      have hw : w = 0 := nerve_eq_zero (G.obj p) (q + 1) w
      rw [hw, map_zero]
    rw [eigenvalue, if_neg (by omega), ← sub_eq_zero]
    refine inj _ ?_
    rw [map_sub, map_smul, sub_eq_zero]
    have h1 := congrArg (hom (q + 2)).map hc
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp] at h1
    have h2 := free_nerve_scal (G.obj p) 2 (q + 2) ((hom (q + 2)).map ι y)
    rw [Nat.cast_ofNat] at h2
    exact (ConcreteCategory.congr_hom h1 y).trans h2

theorem isUnit_two_sub_eigenvalue [Algebra ℚ k] (q : ℕ) : IsUnit (2 - eigenvalue k q) := by
  have h : (2 : k) - eigenvalue k q = algebraMap ℚ k (2 - eigenvalue ℚ q) := by
    rw [eigenvalue, eigenvalue, map_sub, map_ofNat]
    split_ifs
    · rw [map_one]
    · rw [map_pow, map_ofNat]
  rw [h]
  refine (IsUnit.mk0 _ ?_).map _
  rw [eigenvalue]
  split_ifs with hq
  · norm_num
  · rw [sub_ne_zero]
    intro e
    refine hq (Nat.pow_right_injective (le_refl 2) ?_)
    have : (2 : ℚ) ^ q = 2 ^ 1 := by rw [pow_one, ← e]
    exact_mod_cast this

/-- The chains of the diagonal are the diagonal of the chains. -/
noncomputable def diagFree : free.obj (diag.obj A) ⟶ diag.obj (A ⋙ free) where
  app _ := 𝟙 _
  naturality p q f := by
    refine (Category.comp_id _).trans (Eq.trans ?_ (Category.id_comp _).symm)
    exact (forget _ ⋙ ModuleCat.free k).map_comp ((A.map f).app p) ((A.obj q).map f)

/-- The inverse of `diagFree`. -/
noncomputable def freeDiag : diag.obj (A ⋙ free) ⟶ free.obj (diag.obj A) where
  app _ := 𝟙 _
  naturality p q f := by
    refine (Category.comp_id _).trans (Eq.trans ?_ (Category.id_comp _).symm)
    exact ((forget _ ⋙ ModuleCat.free k).map_comp ((A.map f).app p) ((A.obj q).map f)).symm

theorem diagFree_injective (m : ℕ) : Function.Injective ((hom m).map (diagFree A)) := by
  refine Function.LeftInverse.injective (g := (hom m).map (freeDiag A)) fun x => ?_
  have h : diagFree A ≫ freeDiag A = 𝟙 _ := NatTrans.ext (funext fun _ => Category.comp_id _)
  have e := congrArg (hom m).map h
  rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_id] at e
  exact ConcreteCategory.congr_hom e x

/-- A class of `H_m(U (bar G); k)` that is multiplied by `2` under the multiplication by `2` of
`bar G`, and whose image in `H_m(bar G)` is zero, is zero. -/
theorem eq_zero_of_scal [Algebra ℚ k] (hk : Function.Surjective (algebraMap ℚ k))
    [IsSemisimpleRing k] (m : ℕ) (x : (hom m).obj (free.obj (bar G)))
    (h2 : (hom m).map (free.map (scal 2 (bar G))) x = (2 : k) • x)
    (hx : (hom m).map (eval (bar G)) x = 0) : x = 0 := by
  let A := G ⋙ nerve
  have h := shortExact_diagChains (evalSeq_shortExact A)
  refine diagFree_injective A m ((Eq.trans ?_ (map_zero _).symm))
  have hx' : (hom m).map (diag.map (biEval A)) ((hom m).map (diagFree A) x) = 0 := by
    have e : diagFree A ≫ diag.map (biEval A) = eval (diag.obj A) :=
      NatTrans.ext (funext fun _ => Category.id_comp _)
    have e' := congrArg (hom m).map e
    rw [CategoryTheory.Functor.map_comp] at e'
    exact (ConcreteCategory.congr_hom e' x).trans hx
  have h2' : (hom m).map (diag.map (biFreeScal A 2)) ((hom m).map (diagFree A) x) =
      (2 : k) • (hom m).map (diagFree A) x := by
    have e : diagFree A ≫ diag.map (biFreeScal A 2) = free.map (scal 2 (diag.obj A)) ≫ diagFree A :=
      NatTrans.ext (funext fun _ => (Category.id_comp _).trans (Category.comp_id _).symm)
    have e' := congrArg (hom m).map e
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp] at e'
    refine (ConcreteCategory.congr_hom e' x).trans ?_
    exact (congrArg ((hom m).map (diagFree A)).hom h2).trans
      (map_smul ((hom m).map (diagFree A)).hom _ _)
  generalize (hom m).map (diagFree A) x = x' at hx' h2'
  obtain ⟨z, rfl⟩ : ∃ z : (hom m).obj (diag.obj (kernel (biEval A))),
      (hom m).map (diag.map (kernel.ι (biEval A))) z = x' := exists_of_map_eq_zero h m x' hx'
  let T := (hom m).map (diag.map (kernelScal A 2))
  let ι := (hom m).map (diag.map (kernel.ι (biEval A)))
  have eigen : ∀ w, T w = (2 : k) • w → w = 0 := fun w hw =>
    eq_zero_of_eigen (eigenvalue k) 2 m (fun q _ => isUnit_two_sub_eigenvalue q) _
      (kernelScal A 2) (fun p q _ => kernelScal_column G hk p q) w hw
  have hι : ι (T z - (2 : k) • z) = 0 := by
    rw [map_sub, map_smul, sub_eq_zero]
    have e := congrArg (fun f => (hom m).map (diag.map f)) (kernelScal_ι A 2)
    simp only [CategoryTheory.Functor.map_comp] at e
    exact (ConcreteCategory.congr_hom e z).trans h2'
  obtain ⟨v, hv⟩ := exists_δ_of_map_eq_zero h m _ hι
  have hz : T z - (2 : k) • z = 0 := by
    refine eigen _ ?_
    rw [← hv]
    have n := HomologicalComplex.HomologySequence.δ_naturality
      (diagChains.mapShortComplex.map (evalSeqScal A 2)) h h (m + 1) m rfl
    refine (ConcreteCategory.congr_hom n v).trans ?_
    refine (congrArg (h.δ (m + 1) m rfl).hom (hom_scal 2 (diag.obj A) (m + 1) v)).trans ?_
    exact map_smul (h.δ (m + 1) m rfl).hom _ _
  have : z = 0 := eigen z (sub_eq_zero.1 hz)
  rw [this, map_zero]

end SimplicialModule
