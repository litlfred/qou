import MathlibExt.SimplicialChains

/-!
# Subdivision of chains of tuples

* `SSet.indiscrete D`: the simplicial set whose `m`-simplices are all `(m + 1)`-tuples in `D`.
* `SSet.indiscrete.sd`: for a choice of a centre of every tuple, the subdivision operator on chains,
  a chain map (`SSet.indiscrete.d_sd`) that is natural for maps that keep the centres
  (`SSet.indiscrete.sd_map`).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace SSet

/-- The simplicial set of all tuples in `D`. -/
abbrev indiscrete (D : Type u) : SSet.{u} where
  obj m := Fin (m.unop.len + 1) → D
  map θ := TypeCat.ofHom fun v => v ∘ θ.unop.toOrderHom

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
  app _ := TypeCat.ofHom fun v => f ∘ v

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
