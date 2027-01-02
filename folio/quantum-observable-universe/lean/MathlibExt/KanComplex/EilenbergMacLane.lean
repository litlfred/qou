import MathlibExt.KanComplex.SimplicialGroup
import MathlibExt.SimplicialChains

set_option backward.isDefEq.respectTransparency false

/-!
# Eilenberg–MacLane complexes by cocycles

Let `A` be a commutative group, written multiplicatively. The cochains of degree `m` on the standard
simplices, with coefficients `A`, form a simplicial group `SSet.Coch A m`, and the cocycles form a
simplicial subgroup `SSet.EM A m`: the Eilenberg–MacLane complex `K(A, m)`. All simplices are used, not
only the nondegenerate ones.

* `SSet.Coch.cone`: the cochains are contractible.
* `SSet.EM.isPrincipal_coboundary`: the coboundary `SSet.Coch A m ⟶ SSet.EM A (m + 1)` is the
  quotient by the free action of `SSet.EM A m`. It is the path fibration of `K(A, m + 1)`.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial Finset

universe u

namespace SSet

variable (A : Type u) [CommGroup A] (m : ℕ)

/-- The simplicial group of cochains of degree `m` on the standard simplices. -/
def Coch : SSet.{u} where
  obj Δ := (⦋m⦌ ⟶ Δ.unop) → A
  map f := TypeCat.ofHom fun c t => c (t ≫ f.unop)
  map_id _ := ConcreteCategory.hom_ext _ _ fun c => funext fun t => congrArg c (Category.comp_id t)
  map_comp f g := ConcreteCategory.hom_ext _ _ fun c => funext fun t => congrArg c (Category.assoc t g.unop f.unop).symm

instance (Δ : SimplexCategoryᵒᵖ) : CommGroup ((Coch A m).obj Δ) :=
  inferInstanceAs (CommGroup ((⦋m⦌ ⟶ Δ.unop) → A))

instance : IsSimplicialGroup (Coch A m) where
  map_mul _ _ _ := rfl

variable {A m}

/-- The coboundary of a cochain. -/
def cod {a : SimplexCategory} (c : (⦋m⦌ ⟶ a) → A) (s : ⦋m + 1⦌ ⟶ a) : A :=
  ∏ i : Fin (m + 2), c (SimplexCategory.δ i ≫ s) ^ ((-1 : ℤ) ^ (i : ℕ))

theorem cod_mul {a : SimplexCategory} (c c' : (⦋m⦌ ⟶ a) → A) (s : ⦋m + 1⦌ ⟶ a) :
    cod (fun t => c t * c' t) s = cod c s * cod c' s := by
  simp only [cod, mul_zpow, prod_mul_distrib]

theorem cod_comp {a b : SimplexCategory} (f : a ⟶ b) (c : (⦋m⦌ ⟶ b) → A) (s : ⦋m + 1⦌ ⟶ a) :
    cod (fun t => c (t ≫ f)) s = cod c (s ≫ f) := by
  simp only [cod, Category.assoc]

/-- A coboundary is a cocycle. -/
theorem cod_cod {a : SimplexCategory} (c : (⦋m⦌ ⟶ a) → A) (s : ⦋m + 2⦌ ⟶ a) : cod (cod c) s = 1 := by
  let e (x : Fin (m + 3) × Fin (m + 2)) : A :=
    c (SimplexCategory.δ x.2 ≫ SimplexCategory.δ x.1 ≫ s) ^ ((-1 : ℤ) ^ (x.2 : ℕ) * (-1) ^ (x.1 : ℕ))
  have key (p q : Fin (m + 2)) (h : p ≤ q) : e (q.succ, p) * e (p.castSucc, q) = 1 := by
    simp only [e, Fin.val_succ, Fin.val_castSucc]
    rw [← Category.assoc, ← Category.assoc, SimplexCategory.δ_comp_δ h, ← zpow_add,
      pow_succ, mul_neg_one, mul_neg, mul_comm ((-1 : ℤ) ^ (q : ℕ)), neg_add_cancel, zpow_zero]
  have h₀ : cod (cod c) s = ∏ x, e x := by
    simp only [cod, ← prod_zpow, ← zpow_mul, ← prod_product', univ_product_univ, e]
  rw [h₀]
  have split (x : Fin (m + 3) × Fin (m + 2)) :
      (∃ p q, p ≤ q ∧ x = (q.succ, p)) ∨ ∃ p q, p ≤ q ∧ x = (p.castSucc, q) := by
    obtain ⟨i, j⟩ := x
    rcases lt_or_ge j.castSucc i with h | h
    · obtain ⟨i, rfl⟩ := Fin.exists_succ_eq.mpr (Fin.ne_zero_of_lt h)
      exact Or.inl ⟨j, i, Fin.castSucc_lt_succ_iff.mp h, rfl⟩
    · obtain ⟨i, rfl⟩ := Fin.exists_castSucc_eq.mpr (Fin.ne_last_of_lt (h.trans_lt j.castSucc_lt_last))
      exact Or.inr ⟨i, j, h, rfl⟩
  let f (x : Fin (m + 3) × Fin (m + 2)) : Fin (m + 3) × Fin (m + 2) :=
    if x.2.castSucc < x.1 then (x.2.castSucc, ⟨x.1 - 1, by omega⟩)
    else (x.2.succ, ⟨min x.1 (m + 1), by omega⟩)
  have f₁ (p q : Fin (m + 2)) (h : p ≤ q) : f (q.succ, p) = (p.castSucc, q) :=
    (if_pos (Fin.castSucc_lt_succ_iff.mpr h)).trans (Prod.ext rfl (Fin.ext (Nat.add_sub_cancel _ _)))
  have f₂ (p q : Fin (m + 2)) (h : p ≤ q) : f (p.castSucc, q) = (q.succ, p) :=
    (if_neg (not_lt.mpr (Fin.castSucc_le_castSucc_iff.mpr h))).trans
      (Prod.ext rfl (Fin.ext (min_eq_left (Nat.le_of_lt_succ p.2))))
  refine prod_involution (fun x _ => f x) (fun x _ => (?_ : e x * e (f x) = 1))
    (fun x _ _ => (?_ : f x ≠ x)) (fun _ _ => mem_univ _) (fun x _ => (?_ : f (f x) = x))
  · obtain ⟨p, q, h, rfl⟩ | ⟨p, q, h, rfl⟩ := split x
    · rw [f₁ p q h, key p q h]
    · rw [f₂ p q h, mul_comm, key p q h]
  · obtain ⟨p, q, h, rfl⟩ | ⟨p, q, h, rfl⟩ := split x
    · rw [f₁ p q h]
      exact fun h' => (Fin.castSucc_lt_succ_iff.mpr h).ne (congrArg Prod.fst h')
    · rw [f₂ p q h]
      exact fun h' => (Fin.castSucc_lt_succ_iff.mpr h).ne' (congrArg Prod.fst h')
  · obtain ⟨p, q, h, rfl⟩ | ⟨p, q, h, rfl⟩ := split x
    · rw [f₁ p q h, f₂ p q h]
    · rw [f₂ p q h, f₁ p q h]

/-- The cone over a simplex of a standard simplex. -/
def coneOf {a : SimplexCategory} (t : ⦋m⦌ ⟶ a) : ⦋m + 1⦌ ⟶ a :=
  SimplexCategory.Hom.mk ⟨Fin.cons 0 t.toOrderHom, by
    intro x y hxy
    induction x using Fin.cases with
    | zero => exact Fin.zero_le _
    | succ x =>
      induction y using Fin.cases with
      | zero => exact absurd hxy (by simp)
      | succ y => exact t.toOrderHom.monotone (Fin.succ_le_succ_iff.mp hxy)⟩

theorem δ_zero_coneOf {a : SimplexCategory} (t : ⦋m⦌ ⟶ a) : SimplexCategory.δ 0 ≫ coneOf t = t :=
  SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun _ => rfl))

theorem δ_succ_coneOf {a : SimplexCategory} (i : Fin (m + 2)) (t : ⦋m + 1⦌ ⟶ a) :
    SimplexCategory.δ i.succ ≫ coneOf t = coneOf (SimplexCategory.δ i ≫ t) := by
  refine SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun j => ?_))
  induction j using Fin.cases with
  | zero =>
    change Fin.cons (α := fun _ => Fin (a.len + 1)) 0 t.toOrderHom (i.succ.succAbove 0) = 0
    rw [Fin.succ_succAbove_zero, Fin.cons_zero]
  | succ j =>
    change Fin.cons (α := fun _ => Fin (a.len + 1)) 0 t.toOrderHom (i.succ.succAbove j.succ) =
      t.toOrderHom (i.succAbove j)
    rw [Fin.succ_succAbove_succ, Fin.cons_succ]

/-- The simplices are acyclic: a cocycle of positive degree is a coboundary. -/
theorem cod_coneOf {a : SimplexCategory} (c : (⦋m + 1⦌ ⟶ a) → A) (hc : ∀ s, cod c s = 1) :
    cod (fun t => c (coneOf t)) = c := funext fun t => by
  have h := hc (coneOf t)
  rw [cod, Fin.prod_univ_succ, δ_zero_coneOf, Fin.val_zero, pow_zero, zpow_one,
    mul_eq_one_iff_eq_inv, ← prod_inv_distrib] at h
  rw [h, cod]
  refine prod_congr rfl fun i _ => ?_
  rw [δ_succ_coneOf, Fin.val_succ, pow_succ, mul_neg_one, zpow_neg, inv_inv]

section Cone

/-- The extension of a cochain by one to the cone. -/
noncomputable def extend {n : ℕ} (c : (⦋m⦌ ⟶ ⦋n⦌) → A) (t : ⦋m⦌ ⟶ ⦋n + 1⦌) : A :=
  if h : ∀ i, t.toOrderHom i ≠ 0 then c (SimplexCategory.Hom.mk
    ⟨fun i => (t.toOrderHom i).pred (h i), fun _ _ hij => Fin.pred_le_pred_iff.mpr (t.toOrderHom.monotone hij)⟩)
  else 1

variable (A m) in
/-- **The cochains are contractible.** -/
noncomputable def Coch.cone : Cone (Coch A m) where
  pt := 1
  s n c := extend c
  δ_zero n c := funext fun t => by
    refine (dif_pos fun i => ?_).trans (congrArg c ?_)
    · exact Fin.succ_ne_zero _
    · exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun _ => rfl))
  δ_one c := funext fun t => by
    refine dif_neg fun h => h 0 ?_
    change (1 : Fin 2).succAbove (t.toOrderHom 0) = 0
    rw [Fin.fin_one_eq_zero (t.toOrderHom 0)]
    rfl
  δ_succ n i c := funext fun t => by
    have h (j) : i.succ.succAbove (t.toOrderHom j) ≠ 0 ↔ t.toOrderHom j ≠ 0 := by
      refine not_congr ⟨fun h => ?_, fun h => by rw [h, Fin.succ_succAbove_zero]⟩
      exact Fin.succAbove_right_injective (h.trans (Fin.succ_succAbove_zero i).symm)
    by_cases h' : ∀ j, t.toOrderHom j ≠ 0
    · refine (dif_pos fun j => (h j).mpr (h' j)).trans (Eq.symm ?_)
      refine (dif_pos h').trans (congrArg c (Eq.symm ?_))
      refine SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun j => Fin.succ_injective _ ?_))
      change Fin.succ (Fin.pred (i.succ.succAbove (t.toOrderHom j)) ((h j).mpr (h' j))) =
        Fin.succ (i.succAbove ((t.toOrderHom j).pred (h' j)))
      rw [Fin.succ_pred, ← Fin.succ_succAbove_succ, Fin.succ_pred]
    · exact (dif_neg fun h'' => h' fun j => (h j).mp (h'' j)).trans (Eq.symm (dif_neg h'))

end Cone

variable (A m) in
/-- The cocycles, as a simplicial subset. -/
def cocycles : (Coch A m).Subcomplex where
  obj _ := {c | ∀ s, cod c s = 1}
  map f c hc := fun s => (cod_comp f.unop c s).trans (hc _)

variable (A m) in
/-- **The Eilenberg–MacLane complex `K(A, m)`.** -/
abbrev EM : SSet.{u} := cocycles A m

namespace EM

variable (A m) in
/-- The cocycles on a simplex, as a subgroup of the cochains. -/
def cocycleSubgroup (Δ : SimplexCategoryᵒᵖ) : Subgroup ((Coch A m).obj Δ) where
  carrier := {c | ∀ s, cod c s = 1}
  one_mem' s := prod_eq_one fun _ _ => one_zpow _
  mul_mem' {a b} ha hb s := (cod_mul a b s).trans (by rw [ha, hb, one_mul])
  inv_mem' {a} ha s := by
    refine Eq.trans ?_ (inv_eq_one.mpr (ha s))
    simp only [cod, ← prod_inv_distrib]
    exact prod_congr rfl fun i _ => inv_zpow _ _

instance (Δ : SimplexCategoryᵒᵖ) : CommGroup ((EM A m).obj Δ) :=
  inferInstanceAs (CommGroup (cocycleSubgroup A m Δ))

instance : IsSimplicialGroup (EM A m) where
  map_mul _ _ _ := rfl

instance (Δ : SimplexCategoryᵒᵖ) : MulAction ((EM A m).obj Δ) ((Coch A m).obj Δ) :=
  inferInstanceAs (MulAction (cocycleSubgroup A m Δ) ((Coch A m).obj Δ))

instance : IsSimplicialAction (EM A m) (Coch A m) where
  map_smul _ _ _ := rfl

variable (A m) in
/-- The coboundary. -/
def coboundary : Coch A m ⟶ EM A (m + 1) where
  app _ := TypeCat.ofHom fun c => ⟨cod c, cod_cod c⟩
  naturality _ _ f := ConcreteCategory.hom_ext _ _ fun c => Subtype.ext (funext fun s => cod_comp f.unop c s)

theorem smul_eq {Δ : SimplexCategoryᵒᵖ} (g : (EM A m).obj Δ) (c : (Coch A m).obj Δ) : g • c = g.1 * c := rfl

/-- **The path fibration.** The coboundary is the quotient by the free action of the cocycles. -/
theorem isPrincipal_coboundary : IsPrincipal (EM A m) (coboundary A m) where
  surjective Δ := fun z => ⟨fun t => z.1 (coneOf t), Subtype.ext (cod_coneOf z.1 z.2)⟩
  app_eq_iff {Δ} z z' := by
    refine Subtype.ext_iff.trans ⟨fun h => ⟨⟨z' * z⁻¹, fun s => ?_⟩, inv_mul_cancel_right _ _⟩, ?_⟩
    · have h₁ := cod_mul (z' * z⁻¹) z s
      have h₂ : (fun t => (z' * z⁻¹) t * z t) = z' := inv_mul_cancel_right z' z
      rw [h₂] at h₁
      exact mul_eq_right.mp (h₁.symm.trans (congrFun h s).symm)
    · rintro ⟨g, rfl⟩
      exact funext fun s => ((cod_mul g.1 z s).trans ((congrArg (· * cod z s) (g.2 s)).trans (one_mul _))).symm
  free g g' z h := Subtype.ext (mul_right_cancel h)

end EM

end SSet
