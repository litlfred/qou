import MathlibExt.ConeAcyclic
import MathlibExt.DiagonalHomology

/-!
# The nerve of a module, as a simplicial module

For a module `W`, the simplices of degree `q` of the nerve of the group `W` are the families
`c i j`, for vertices `i, j` of `[q]`, with `c i j + c j l = c i l`. They form a simplicial module
`SimplicialModule.nerve W`, a quotient of the simplicial module `SimplicialModule.total W` of all
functions from the vertices to `W`.

For a simplicial module `G`, the diagonal `SimplicialModule.bar G` of the bisimplicial module
`(p, q) ↦ nerve (G_p) _q` satisfies `H_{n+1}(bar G) ≅ H_n(G)` (`SimplicialModule.barHomologyEquiv`).
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Bisimplicial AlgebraicTopology
  MathlibExt.SimplicialHomotopyChain

universe u

namespace SimplicialModule

variable {k : Type u} [Ring k]

/-- The families `c i j` with `c i j + c j l = c i l`. -/
def cocycles (W : Type u) [AddCommGroup W] [Module k W] (q : ℕ) :
    Submodule k (Fin (q + 1) → Fin (q + 1) → W) where
  carrier := {c | ∀ i j l, c i j + c j l = c i l}
  add_mem' {c c'} hc hc' i j l := by
    change c i j + c' i j + (c j l + c' j l) = c i l + c' i l
    rw [← hc i j l, ← hc' i j l]; abel
  zero_mem' _ _ _ := add_zero _
  smul_mem' a c hc i j l := by
    change a • c i j + a • c j l = a • c i l
    rw [← smul_add, hc]

/-- The nerve of a module. -/
def nerve : ModuleCat.{u} k ⥤ SimplicialObject (ModuleCat.{u} k) where
  obj W :=
    { obj := fun n => ModuleCat.of k (cocycles (k := k) W n.unop.len)
      map := fun f => ModuleCat.ofHom
        { toFun := fun c => ⟨fun i j => c.1 (f.unop.toOrderHom i) (f.unop.toOrderHom j),
            fun _ _ _ => c.2 _ _ _⟩
          map_add' := fun _ _ => rfl
          map_smul' := fun _ _ => rfl } }
  map φ :=
    { app := fun n => ModuleCat.ofHom
        { toFun := fun c => ⟨fun i j => φ (c.1 i j), fun i j l => by rw [← map_add, c.2]⟩
          map_add' := fun _ _ => Subtype.ext (funext fun _ => funext fun _ => map_add _ _ _)
          map_smul' := fun _ _ => Subtype.ext (funext fun _ => funext fun _ => map_smul _ _ _) } }

/-- The functions from the vertices to a module. -/
def total : ModuleCat.{u} k ⥤ SimplicialObject (ModuleCat.{u} k) where
  obj W :=
    { obj := fun n => ModuleCat.of k (Fin (n.unop.len + 1) → W)
      map := fun f => ModuleCat.ofHom
        { toFun := fun w i => w (f.unop.toOrderHom i)
          map_add' := fun _ _ => rfl
          map_smul' := fun _ _ => rfl } }
  map φ :=
    { app := fun n => ModuleCat.ofHom
        { toFun := fun w i => φ (w i)
          map_add' := fun _ _ => funext fun _ => map_add _ _ _
          map_smul' := fun _ _ => funext fun _ => map_smul _ _ _ } }

/-- The diagonal of the nerves of the modules `G_p`. -/
abbrev bar (G : SimplicialObject (ModuleCat.{u} k)) : SimplicialObject (ModuleCat.{u} k) :=
  diag.obj (G ⋙ nerve)

/-- The diagonal of the modules of functions on the vertices with values in `G_p`. -/
abbrev barTotal (G : SimplicialObject (ModuleCat.{u} k)) : SimplicialObject (ModuleCat.{u} k) :=
  diag.obj (G ⋙ total)

variable (G : SimplicialObject (ModuleCat.{u} k))

/-- The constant functions. -/
def toTotal : G ⟶ barTotal G where
  app n := ModuleCat.ofHom
    { toFun := fun g _ => g
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }

/-- The differences of a function on the vertices. -/
def ofTotal : barTotal G ⟶ bar G where
  app n := ModuleCat.ofHom
    { toFun := fun w => ⟨fun i j => w j - w i, fun _ _ _ => sub_add_sub_cancel' _ _ _⟩
      map_add' := fun w w' => Subtype.ext (funext fun i => funext fun j => by
        change w j + w' j - (w i + w' i) = w j - w i + (w' j - w' i); abel)
      map_smul' := fun a w => Subtype.ext (funext fun i => funext fun j =>
        (smul_sub a (w j) (w i)).symm) }
  naturality m n f := by
    refine ModuleCat.hom_ext (LinearMap.ext fun w => Subtype.ext (funext fun i => funext fun j => ?_))
    exact (map_sub (G.map f).hom _ _).symm

/-- The exact sequence `G ⟶ barTotal G ⟶ bar G`. -/
def barSeq : ShortComplex (SimplicialObject (ModuleCat.{u} k)) :=
  ShortComplex.mk (toTotal G) (ofTotal G) (by
    refine NatTrans.ext (funext fun n => ModuleCat.hom_ext (LinearMap.ext fun w =>
      Subtype.ext (funext fun i => funext fun j => ?_)))
    exact sub_self _)

instance : (alternatingFaceMapComplex (ModuleCat.{u} k)).PreservesZeroMorphisms :=
  ⟨fun _ _ => by ext; rfl⟩

/-- A sequence of simplicial modules that is exact in each degree gives an exact sequence of
complexes. -/
theorem shortExact_chains {S : ShortComplex (SimplicialObject (ModuleCat.{u} k))}
    (hf : ∀ n, Function.Injective (S.f.app n))
    (hS : ∀ n, ∀ y, S.g.app n y = 0 → ∃ x, S.f.app n x = y)
    (hg : ∀ n, Function.Surjective (S.g.app n)) :
    (S.map (alternatingFaceMapComplex _)).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  exact
    { exact := (ShortComplex.moduleCat_exact_iff _).2 (hS (op ⦋n⦌))
      mono_f := (ModuleCat.mono_iff_injective _).2 (hf (op ⦋n⦌))
      epi_g := (ModuleCat.epi_iff_surjective _).2 (hg (op ⦋n⦌)) }

theorem barSeq_shortExact : ((barSeq G).map (alternatingFaceMapComplex _)).ShortExact := by
  refine shortExact_chains (fun n x y h => ?_) (fun n w hw => ?_) (fun n c => ?_)
  · exact congrFun h (0 : Fin (n.unop.len + 1))
  · refine ⟨w (0 : Fin (n.unop.len + 1)), funext fun j => ?_⟩
    have h := congrFun (congrFun (congrArg Subtype.val hw) (0 : Fin (n.unop.len + 1))) j
    exact (sub_eq_zero.1 h).symm
  · refine ⟨fun j => c.1 0 j, Subtype.ext (funext fun i => funext fun j => ?_)⟩
    exact sub_eq_iff_eq_add'.2 (c.2 0 i j).symm

/-- The function `w`, replaced by zero outside `S`. -/
def restrictTo {ι : Type*} (W : Type u) [AddCommGroup W] [Module k W] (S : ι → Prop)
    [DecidablePred S] : (ι → W) →ₗ[k] ι → W where
  toFun w i := if S i then w i else 0
  map_add' w w' := funext fun i => by
    change (if S i then w i + w' i else 0) = (if S i then w i else 0) + if S i then w' i else 0
    split_ifs
    · rfl
    · exact (add_zero _).symm
  map_smul' a w := funext fun i => by
    change (if S i then a • w i else 0) = a • if S i then w i else 0
    split_ifs
    · rfl
    · exact (smul_zero _).symm

/-- The identity of `barTotal G` is homotopic to zero. -/
def totalHomotopy : SimplicialHomotopy (𝟙 (barTotal G)) 0 :=
  SimplicialHomotopy.ofInterval
    (fun n s => ModuleCat.ofHom (restrictTo (k := k) (G.obj (op n))
      fun i : Fin (n.len + 1) => s.toOrderHom i = 1))
    (fun {m n} f s => by
      refine ModuleCat.hom_ext (LinearMap.ext fun w => funext fun i => ?_)
      change (G.map f.op).hom (if s.toOrderHom (f.toOrderHom i) = 1 then w (f.toOrderHom i) else 0) =
        if s.toOrderHom (f.toOrderHom i) = 1 then (G.map f.op).hom (w (f.toOrderHom i)) else 0
      split_ifs
      · rfl
      · exact map_zero _) _ _
    (fun n => rfl) (fun n => rfl)

theorem barTotal_eq_zero (n : ℕ) (x : (hom n).obj (barTotal G)) : x = 0 := by
  have := hom_map_eq (totalHomotopy G) n
  rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_zero] at this
  exact ConcreteCategory.congr_hom this x

theorem isZero_barTotal (n : ℕ) : IsZero ((hom n).obj (barTotal G)) := by
  have : Subsingleton ((hom n).obj (barTotal G)) :=
    ⟨fun x y => (barTotal_eq_zero G n x).trans (barTotal_eq_zero G n y).symm⟩
  exact ModuleCat.isZero_of_subsingleton _

/-- The homology of `bar G` vanishes in degree `0`. -/
theorem bar_zero (x : (hom 0).obj (bar G)) : x = 0 := by
  have : Epi ((barSeq G).map (alternatingFaceMapComplex _)).g := (barSeq_shortExact G).epi_g
  have := HomologicalComplex.epi_homologyMap_of_epi_of_not_rel
    ((barSeq G).map (alternatingFaceMapComplex _)).g 0 (by simp)
  obtain ⟨y, rfl⟩ := (ModuleCat.epi_iff_surjective _).1 this x
  exact (congrArg _ (barTotal_eq_zero G 0 y)).trans (map_zero _)

/-- The connecting homomorphism `H_{n+1}(bar G) ⟶ H_n(G)`. -/
noncomputable def barδ (n : ℕ) : (hom (n + 1)).obj (bar G) ⟶ (hom n).obj G :=
  (barSeq_shortExact G).δ (n + 1) n rfl

/-- **The homology of `bar G` is that of `G`, shifted by one.** -/
theorem isIso_barδ (n : ℕ) : IsIso (barδ G n) :=
  (barSeq_shortExact G).isIso_δ (n + 1) n rfl (isZero_barTotal G (n + 1)) (isZero_barTotal G n)

/-- `H_{n+1}(bar G) ≅ H_n(G)`. -/
noncomputable def barHomologyEquiv (n : ℕ) : (hom (n + 1)).obj (bar G) ≃ₗ[k] (hom n).obj G :=
  have := isIso_barδ G n
  (asIso (barδ G n)).toLinearEquiv

/-! ### A constant simplicial module -/

/-- The boundary of a constant simplicial module. -/
theorem const_d (W : ModuleCat.{u} k) (n : ℕ) :
    ((alternatingFaceMapComplex _).obj ((Functor.const _).obj W)).d (n + 1) n =
      if Even n then (0 : W ⟶ W) else 𝟙 W := by
  refine (AlternatingFaceMapComplex.obj_d_eq _ n).trans ?_
  have h : ∀ i, SimplicialObject.δ ((Functor.const SimplexCategoryᵒᵖ).obj W) (n := n) i = 𝟙 W :=
    fun _ => rfl
  simp only [h]
  rw [← Finset.sum_smul, Fin.sum_univ_eq_sum_range (fun i => (-1 : ℤ) ^ i), neg_one_geom_sum]
  by_cases hn : Even n
  · rw [if_pos hn, if_pos (hn.add even_two), zero_smul]
  · rw [if_neg hn, if_neg (by simpa [Nat.even_add] using hn), one_smul]

theorem const_eq_zero (W : ModuleCat.{u} k) (n : ℕ)
    (x : (hom (n + 1)).obj ((Functor.const _).obj W)) : x = 0 := by
  let C := (alternatingFaceMapComplex (ModuleCat.{u} k)).obj ((Functor.const _).obj W)
  obtain ⟨y, rfl⟩ := ChainComplex.homologyπ_surjective (C := C) (n + 1) x
  refine (ChainComplex.homologyπ_eq_zero_iff (C := C) (n + 1) y).2 ?_
  by_cases hn : Even n
  · refine ⟨C.iCycles (n + 1) y, ?_⟩
    have h : C.d (n + 2) (n + 1) = 𝟙 W :=
      (const_d W (n + 1)).trans (if_neg (by simpa [Nat.even_add_one] using hn))
    exact congrArg (fun a : W ⟶ W => a.hom (C.iCycles (n + 1) y)) h
  · refine ⟨0, (map_zero _).trans ?_⟩
    have h : C.d (n + 1) n = 𝟙 W := (const_d W n).trans (if_neg hn)
    have h' := ChainComplex.d_iCycles (C := C) (n + 1) n y
    exact h'.symm.trans (congrArg (fun a : W ⟶ W => a.hom (C.iCycles (n + 1) y)) h)

/-- The nerve of `W` is `bar` of the constant simplicial module. -/
def nerveToBar (W : ModuleCat.{u} k) : nerve.obj W ⟶ bar ((Functor.const _).obj W) where
  app _ := 𝟙 _

/-- The inverse of `nerveToBar`. -/
def barToNerve (W : ModuleCat.{u} k) : bar ((Functor.const _).obj W) ⟶ nerve.obj W where
  app _ := 𝟙 _

/-- The nerve of a module, as a simplicial module, has no homology in degrees `≥ 2`. -/
theorem nerve_eq_zero (W : ModuleCat.{u} k) (n : ℕ) (x : (hom (n + 2)).obj (nerve.obj W)) :
    x = 0 := by
  have h : nerveToBar W ≫ barToNerve W = 𝟙 _ := rfl
  have e := ConcreteCategory.congr_hom (congrArg (hom (n + 2)).map h) x
  rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_id] at e
  have hz : (hom (n + 2)).map (nerveToBar W) x = 0 :=
    (barHomologyEquiv _ (n + 1)).injective ((const_eq_zero W n _).trans (map_zero _).symm)
  exact e.symm.trans ((congrArg ((hom (n + 2)).map (barToNerve W)).hom hz).trans
    (map_zero ((hom (n + 2)).map (barToNerve W)).hom))

end SimplicialModule
