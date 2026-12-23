import MathlibExt.SingularChains
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Barycentric subdivision of singular chains

* `SSet.indiscrete D`: the simplicial set whose `m`-simplices are all `(m + 1)`-tuples in `D`.
* `SSet.indiscrete.sd`: for a choice of a centre of every tuple, the subdivision operator on chains,
  a chain map (`SSet.indiscrete.d_sd`) that is natural for maps that keep the centres
  (`SSet.indiscrete.sd_map`).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace SSet

/-- The simplicial set of all tuples in `D`. -/
def indiscrete (D : Type u) : SSet.{u} where
  obj m := Fin (m.unop.len + 1) → D
  map θ v := v ∘ θ.unop.toOrderHom

namespace indiscrete

variable {D D' : Type u} {k : Type u} [Ring k]

/-- Every point of `D` is the vertex of a contraction. -/
def cone (b : D) : Cone (indiscrete D) where
  pt := fun _ => b
  s n v := Fin.cons (α := fun _ => D) b v
  δ_zero n x := rfl
  δ_one x := by funext i; fin_cases i; rfl
  δ_succ n i x := by
    funext j
    induction j using Fin.cases with
    | zero =>
      change Fin.cons (α := fun _ => D) b x (i.succ.succAbove 0) = b
      rw [Fin.succ_succAbove_zero, Fin.cons_zero]
    | succ j =>
      change Fin.cons (α := fun _ => D) b x (i.succ.succAbove j.succ) = x (i.succAbove j)
      rw [Fin.succ_succAbove_succ, Fin.cons_succ]

/-- The map of tuples of a map of sets. -/
def map (f : D → D') : indiscrete D ⟶ indiscrete D' where
  app _ v := f ∘ v

variable (k) (b : ∀ m, (Fin (m + 1) → D) → D)

/-- The subdivision operator: the cone, from the centre, on the subdivision of the boundary. -/
noncomputable def sd : ∀ m, ((chains k).obj (indiscrete D)).X m →ₗ[k]
    ((chains k).obj (indiscrete D)).X m
  | 0 => LinearMap.id
  | m + 1 => (chainsBasis _ (m + 1)).constr ℕ fun v =>
      (cone (b (m + 1) v)).h k m (sd m (((chains k).obj (indiscrete D)).d (m + 1) m (single v)))

variable {k}

theorem sd_single (m : ℕ) (v : indiscrete D _⦋m + 1⦌) : sd k b (m + 1) (single v) =
    (cone (b (m + 1) v)).h k m
      (sd k b m (((chains k).obj (indiscrete D)).d (m + 1) m (single v))) := by
  rw [← chainsBasis_apply, sd, Module.Basis.constr_basis, chainsBasis_apply]

/-- Subdivision is a chain map. -/
theorem d_sd (m : ℕ) (z : ((chains k).obj (indiscrete D)).X (m + 1)) :
    ((chains k).obj (indiscrete D)).d (m + 1) m (sd k b (m + 1) z) =
      sd k b m (((chains k).obj (indiscrete D)).d (m + 1) m z) := by
  have dd (i j l : ℕ) (z) : ((chains k).obj (indiscrete D)).d j l
      (((chains k).obj (indiscrete D)).d i j z) = 0 :=
    ConcreteCategory.congr_hom (((chains k).obj (indiscrete D)).d_comp_d i j l) z
  have red (m : ℕ) (h : ∀ v, ((chains k).obj (indiscrete D)).d (m + 1) m (sd k b (m + 1) (single v)) =
      sd k b m (((chains k).obj (indiscrete D)).d (m + 1) m (single v))) (z) :
      ((chains k).obj (indiscrete D)).d (m + 1) m (sd k b (m + 1) z) =
        sd k b m (((chains k).obj (indiscrete D)).d (m + 1) m z) := by
    refine LinearMap.congr_fun (f := (((chains k).obj (indiscrete D)).d (m + 1) m).hom ∘ₗ
      sd k b (m + 1)) (g := sd k b m ∘ₗ (((chains k).obj (indiscrete D)).d (m + 1) m).hom)
      ((chainsBasis _ (m + 1)).ext fun v => ?_) z
    rw [chainsBasis_apply]
    exact h v
  refine red m ?_ z
  clear z
  induction m with
  | zero =>
    intro v
    rw [sd_single]
    change _ = ((chains k).obj (indiscrete D)).d 1 0 (single v)
    change ((chains k).obj (indiscrete D)).d 1 0 ((cone (b 1 v)).h k 0
      (((chains k).obj (indiscrete D)).d 1 0 (single v))) = _
    rw [chains_d_single, Fin.sum_univ_two]
    simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul, map_add, map_neg,
      Cone.d_h_single]
    abel
  | succ m ih =>
    intro v
    rw [sd_single]
    have := (cone (b (m + 2) v)).d_h m (sd k b (m + 1)
      (((chains k).obj (indiscrete D)).d (m + 2) (m + 1) (single v)))
    rwa [red m ih, dd, map_zero, map_zero, add_zero] at this

/-- Subdivision commutes with maps that keep the centres. -/
theorem sd_map (b' : ∀ m, (Fin (m + 1) → D') → D') (f : D → D')
    (hf : ∀ m v, b' m (f ∘ v) = f (b m v)) (m : ℕ) (z : ((chains k).obj (indiscrete D)).X m) :
    ((chains k).map (map f)).f m (sd k b m z) = sd k b' m (((chains k).map (map f)).f m z) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    refine LinearMap.congr_fun (f := (((chains k).map (map f)).f (m + 1)).hom ∘ₗ sd k b (m + 1))
      (g := sd k b' (m + 1) ∘ₗ (((chains k).map (map f)).f (m + 1)).hom)
      ((chainsBasis _ (m + 1)).ext fun v => ?_) z
    rw [chainsBasis_apply]
    change ((chains k).map (map f)).f (m + 1) (sd k b (m + 1) (single v)) =
      sd k b' (m + 1) (((chains k).map (map f)).f (m + 1) (single v))
    have hd : ((chains k).map (map f)).f m
        (((chains k).obj (indiscrete D)).d (m + 1) m (single v)) =
        ((chains k).obj (indiscrete D')).d (m + 1) m (((chains k).map (map f)).f (m + 1)
          (single v)) :=
      (ConcreteCategory.congr_hom (((chains k).map (map f)).comm (m + 1) m) (single v)).symm
    have hc (c : D) (z : ((chains k).obj (indiscrete D)).X m) :
        ((chains k).map (map f)).f (m + 1) ((cone c).h k m z) =
          (cone (f c)).h k m (((chains k).map (map f)).f m z) := by
      refine LinearMap.congr_fun (f := (((chains k).map (map f)).f (m + 1)).hom ∘ₗ (cone c).h k m)
        (g := (cone (f c)).h k m ∘ₗ (((chains k).map (map f)).f m).hom)
        ((chainsBasis _ m).ext fun w => ?_) z
      rw [chainsBasis_apply]
      refine (congrArg _ (Cone.h_single _ w)).trans ((chains_map_single _ _).trans ?_)
      refine Eq.trans ?_ (congrArg ((cone (f c)).h k m)
        (chains_map_single (map f) w)).symm
      refine Eq.trans ?_ (Cone.h_single _ _).symm
      refine congrArg single (funext fun i => ?_)
      induction i using Fin.cases <;> rfl
    rw [chains_map_single, sd_single, sd_single, hc, ih, hd, chains_map_single]
    exact congrArg (fun c => (cone c).h k m _) (hf (m + 1) v).symm

end indiscrete

end SSet

/-! ### Subdivision of singular simplices -/

namespace TopCat

/-- The topological simplex. -/
abbrev simplex (n : ℕ) : TopCat.{u} := SimplexCategory.toTop.{u}.obj ⦋n⦌

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem hom_ext_coord {x y : simplex.{u} n} (h : ∀ i, x.down.1 i = y.down.1 i) : x = y :=
  ULift.ext _ _ (Subtype.ext (funext h))

/-- The convex combination of `m + 1` points of a simplex with coefficients in a simplex. -/
def comb (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} n :=
  ⟨⟨fun i => ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i, by
    change ∑ i, ∑ j, _ = _
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    have h (j) : ∑ i, (v j).down.1 i = 1 := (v j).down.2
    simp_rw [h, mul_one]
    exact t.down.2⟩⟩

theorem comb_apply (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    (comb t v).down.1 i = ∑ j : Fin (m + 1), t.down.1 j * (v j).down.1 i := rfl

theorem comb_comb (s : simplex.{u} l) (w : Fin (l + 1) → simplex.{u} m)
    (v : Fin (m + 1) → simplex.{u} n) : comb (comb s w) v = comb s fun i => comb (w i) v := by
  refine hom_ext_coord fun i => ?_
  simp only [comb_apply, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

theorem continuous_comb (v : Fin (m + 1) → simplex.{u} n) : Continuous fun t => comb t v := by
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  refine continuous_finset_sum _ fun j _ => Continuous.mul ?_ continuous_const
  exact (continuous_apply j).comp (continuous_subtype_val.comp continuous_uliftDown)

/-- The vertices of the simplex. -/
def vertices (n : ℕ) (j : Fin (n + 1)) : simplex.{u} n :=
  ⟨⟨Pi.single j 1, show ∑ _, _ = _ by simp⟩⟩

theorem comb_vertices (t : simplex.{u} n) : comb t (vertices n) = t := by
  refine hom_ext_coord fun i => ?_
  rw [comb_apply]
  simp [vertices, Pi.single_apply]

theorem comb_toTopMap (θ : ⦋l⦌ ⟶ ⦋m⦌) (t : simplex.{u} l) (v : Fin (m + 1) → simplex.{u} n) :
    comb ⟨SimplexCategory.toTopMap θ t.down⟩ v = comb t (v ∘ θ.toOrderHom) := by
  classical
  refine hom_ext_coord fun i => ?_
  rw [comb_apply, comb_apply]
  simp only [SimplexCategory.coe_toTopMap, Finset.sum_mul]
  refine Eq.trans ?_ (Finset.sum_fiberwise (Finset.univ : Finset (Fin (l + 1)))
    (fun j => θ.toOrderHom j) _)
  refine Finset.sum_congr rfl fun j _ => ?_
  refine Finset.sum_congr (Finset.filter_congr fun a _ => Iff.rfl) fun a ha => ?_
  have : θ.toOrderHom a = j := (Finset.mem_filter.mp ha).2
  subst this
  rfl

/-- The affine simplex with given vertices. -/
def affineMap (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} m ⟶ simplex.{u} n :=
  ofHom ⟨fun t => comb t v, continuous_comb v⟩

/-- Tuples of points of the simplex, as affine singular simplices. -/
def affine (n : ℕ) : SSet.indiscrete (simplex.{u} n) ⟶ toSSet.obj (simplex.{u} n) where
  app m v := (⟨affineMap v⟩ : ULift (simplex.{u} m.unop.len ⟶ simplex.{u} n))
  naturality m m' θ := by
    funext v
    refine ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t => ?_))
    exact (comb_toTopMap (l := m'.unop.len) (m := m.unop.len) θ.unop t v).symm

/-- The centre of a tuple. -/
noncomputable def centre (n m : ℕ) (v : Fin (m + 1) → simplex.{u} n) : simplex.{u} n :=
  comb ⟨⟨fun _ => ((m : NNReal) + 1)⁻¹, show ∑ _ : Fin (m + 1), _ = _ by simp⟩⟩ v

/-- A singular simplex, as a simplex of the singular simplicial set. -/
abbrev toSing (f : simplex.{u} n ⟶ X) : (toSSet.obj X) _⦋n⦌ := (⟨f⟩ : ULift (simplex.{u} n ⟶ X))

theorem toSSet_map_toSing (f : simplex.{u} n ⟶ X) (g : X ⟶ Y) :
    (toSSet.map g).app _ (toSing f) = toSing (f ≫ g) := rfl

theorem chains_map_toSing (f : simplex.{u} n ⟶ X) (g : X ⟶ Y) :
    ((chains k).map g).f n (SSet.single (K := toSSet.obj X) (toSing f)) =
      SSet.single (K := toSSet.obj Y) (toSing (f ≫ g)) :=
  SSet.chains_map_single (toSSet.map g) _

variable (k) in
/-- Singular chains of degree `n` are free on the topological simplex. -/
noncomputable def chainsFree (n : ℕ) :
    AcyclicModels.FreeOn (AcyclicModels.deg (chains k) n) (simplex.{u} n) where
  gen := SSet.single (K := toSSet.obj _) (toSing (𝟙 _))
  basis X := (SSet.chainsBasis (toSSet.obj X) n).reindex Equiv.ulift
  basis_apply X f := by
    refine (Module.Basis.reindex_apply _ _ _).trans ((SSet.chainsBasis_apply (k := k) _).trans ?_)
    refine Eq.trans ?_ (chains_map_toSing (k := k) (𝟙 _) f).symm
    rw [Category.id_comp]
    rfl

theorem chains_map_gen (f : simplex.{u} n ⟶ X) :
    ((chains k).map f).f n (chainsFree k n).gen = SSet.single (K := toSSet.obj X) (toSing f) :=
  (chains_map_toSing (𝟙 _) f).trans (by rw [Category.id_comp])

variable (k) in
/-- Barycentric subdivision in degree `n`. -/
noncomputable def sdDeg (n : ℕ) :
    AcyclicModels.deg (chains.{u} k) n ⟶ AcyclicModels.deg (chains k) n :=
  (chainsFree k n).desc (((SSet.chains k).map (affine n)).f n
    (SSet.indiscrete.sd k (centre n) n (SSet.single (vertices n))))

theorem sdDeg_gen (n : ℕ) : (sdDeg k n).app _ (chainsFree k n).gen =
    ((SSet.chains k).map (affine n)).f n
      (SSet.indiscrete.sd k (centre n) n (SSet.single (vertices n))) :=
  AcyclicModels.FreeOn.desc_gen _ _

theorem sdDeg_map (f : X ⟶ Y) (z : ((chains k).obj X).X n) :
    (sdDeg k n).app Y (((chains k).map f).f n z) =
      ((chains k).map f).f n ((sdDeg k n).app X z) :=
  ConcreteCategory.congr_hom ((sdDeg k n).naturality f) z

theorem affineMap_vertices (n : ℕ) : affineMap (vertices.{u} n) = 𝟙 _ :=
  TopCat.hom_ext (ContinuousMap.ext comb_vertices)

theorem comb_vertices_left (j : Fin (m + 1)) (v : Fin (m + 1) → simplex.{u} n) :
    comb (vertices m j) v = v j := by
  refine hom_ext_coord fun i => ?_
  rw [comb_apply]
  simp [vertices, Pi.single_apply]

/-- An affine map on affine simplices. -/
theorem affine_map (v : Fin (m + 1) → simplex.{u} n) (z : ((SSet.chains k).obj _).X l) :
    ((chains k).map (affineMap v)).f l (((SSet.chains k).map (affine m)).f l z) =
      ((SSet.chains k).map (affine n)).f l
        (((SSet.chains k).map (SSet.indiscrete.map fun t => comb t v)).f l z) := by
  have h : affine m ≫ toSSet.map (affineMap v) =
      SSet.indiscrete.map (fun t => comb t v) ≫ affine n := by
    ext a w
    exact ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t => comb_comb _ _ _))
  have := ConcreteCategory.congr_hom (congrArg (fun a => ((SSet.chains k).map a).f l) h) z
  simp only [Functor.map_comp, HomologicalComplex.comp_f] at this
  exact this

/-- Subdivision of an affine simplex. -/
theorem sdDeg_affine_single (v : Fin (m + 1) → simplex.{u} n) :
    (sdDeg k m).app _ (((SSet.chains k).map (affine n)).f m (SSet.single v)) =
      ((SSet.chains k).map (affine n)).f m
        (SSet.indiscrete.sd k (centre n) m (SSet.single v)) := by
  have h1 : ((SSet.chains k).map (affine n)).f m (SSet.single v) =
      ((chains k).map (affineMap v)).f m (chainsFree k m).gen :=
    (SSet.chains_map_single (affine n) v).trans (chains_map_gen (affineMap v)).symm
  rw [h1, sdDeg_map, sdDeg_gen, affine_map,
    SSet.indiscrete.sd_map (centre m) (centre n) (fun t => comb t v)
      fun l w => (comb_comb _ _ _).symm,
    SSet.chains_map_single]
  refine congrArg _ (congrArg _ (congrArg SSet.single ?_))
  exact funext fun j => comb_vertices_left j v

/-- Subdivision of affine chains. -/
theorem sdDeg_affine (z : ((SSet.chains k).obj (SSet.indiscrete (simplex.{u} n))).X m) :
    (sdDeg k m).app _ (((SSet.chains k).map (affine n)).f m z) =
      ((SSet.chains k).map (affine n)).f m (SSet.indiscrete.sd k (centre n) m z) := by
  refine LinearMap.congr_fun (f := ((sdDeg k m).app _).hom ∘ₗ
      (((SSet.chains k).map (affine n)).f m).hom)
    (g := (((SSet.chains k).map (affine n)).f m).hom ∘ₗ SSet.indiscrete.sd k (centre n) m)
    ((SSet.chainsBasis _ m).ext fun v => ?_) z
  rw [SSet.chainsBasis_apply]
  exact sdDeg_affine_single v

theorem gen_eq (n : ℕ) : (chainsFree.{u} k n).gen =
    ((SSet.chains k).map (affine n)).f n (SSet.single (vertices n)) := by
  refine Eq.trans ?_ (SSet.chains_map_single (affine n) _).symm
  exact congrArg (SSet.single (K := toSSet.obj _)) (congrArg toSing (affineMap_vertices n).symm)

/-- Barycentric subdivision commutes with the boundary. -/
theorem sdDeg_bd (n : ℕ) : sdDeg.{u} k (n + 1) ≫ AcyclicModels.bd _ (n + 1) n =
    AcyclicModels.bd _ (n + 1) n ≫ sdDeg k n := by
  refine (chainsFree k (n + 1)).hom_ext ?_
  change ((chains k).obj _).d (n + 1) n ((sdDeg k (n + 1)).app _ (chainsFree k (n + 1)).gen) =
    (sdDeg k n).app _ (((chains k).obj _).d (n + 1) n (chainsFree k (n + 1)).gen)
  have c (z) : ((chains k).obj _).d (n + 1) n (((SSet.chains k).map (affine.{u} (n + 1))).f _ z) =
      ((SSet.chains k).map (affine (n + 1))).f n (((SSet.chains k).obj _).d (n + 1) n z) :=
    ConcreteCategory.congr_hom (((SSet.chains k).map (affine (n + 1))).comm (n + 1) n) z
  rw [sdDeg_gen, gen_eq, c, c, sdDeg_affine, SSet.indiscrete.d_sd]

variable (k) in
/-- Barycentric subdivision, a natural chain map. -/
noncomputable def sd : chains.{u} k ⟶ chains k where
  app X :=
    { f := fun n => (sdDeg k n).app X
      comm' := fun i j h => by
        obtain rfl : j + 1 = i := h
        exact NatTrans.congr_app (sdDeg_bd j) X }
  naturality X Y f := HomologicalComplex.hom_ext _ _ fun n => (sdDeg k n).naturality f

end TopCat
