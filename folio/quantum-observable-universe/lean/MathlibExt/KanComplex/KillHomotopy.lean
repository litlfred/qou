import MathlibExt.KanComplex.EilenbergMacLaneHomology
import MathlibExt.KanComplex.HurewiczReduced

/-!
# Killing the lowest homotopy group

Let `X` be a Kan complex with one simplex in dimension `n + 1`, so that every simplex `z` of dimension
`n + 2` is a sphere, and let `π = π_(n+2)(X, x)`. By the homotopy addition theorem `z ↦ [z]` is a cocycle
on `X` with values in `π`. It is a map `SSet.classifying x n : X ⟶ K(π, n + 2)`. The pullback of the path
fibration is `SSet.killed x n ⟶ X`, a principal fibration with group `K(π, n + 1)`.

* `SSet.killed.subsingleton_pi`: the total space has trivial homotopy groups in degrees up to `n + 2`.
* `SSet.killed.bijective_pi`: the homotopy groups in higher degrees are those of `X`.
* `SSet.killed.isConnectedAt_base`: the total space is connected.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial Finset

universe u

namespace SSet

/-- The total space of a Kan fibration over a Kan complex is a Kan complex. -/
theorem HornLifting.hornFilling {X Y : SSet.{u}} (p : X ⟶ Y) [HornLifting p] [HornFilling Y] :
    HornFilling X where
  fill_zero k v := by
    obtain ⟨w, hw⟩ := HornFilling.fill_zero k (p.app _ v)
    obtain ⟨z, -, h⟩ := HornLifting.lift_zero (p := p) k k.2 v w fun i hi hi' =>
      (face_eq hi w).trans (hw ⟨i, hi⟩ fun h => hi' (congrArg Fin.val h))
    exact ⟨z, fun i hi => (face_eq i.2 z).symm.trans (h i i.2 fun h => hi (Fin.ext h))⟩
  fill n k v h := by
    have hv : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k →
        face i (v ⟨min (j + 1) (n + 2), by omega⟩) = face j (v ⟨min i (n + 2), by omega⟩) :=
      fun i j hij hj hi hj' => by
        have h₁ := h ⟨i, by omega⟩ ⟨j, hj⟩ hij
          (fun h => hi (congrArg Fin.val h)) fun h => hj' (congrArg Fin.val h)
        simp only [min_eq_left (show i ≤ n + 2 by omega), min_eq_left (show j + 1 ≤ n + 2 by omega)]
        rw [face_eq (by omega), face_eq hj]
        exact h₁
    obtain ⟨w, hw⟩ := HornFilling.fill_face k.2 (fun i => p.app _ (v ⟨min i (n + 2), by omega⟩))
      fun i j hij hj hi hj' => by rw [← app_face, ← app_face, hv i j hij hj hi hj']
    obtain ⟨z, -, hz⟩ := HornLifting.lift (p := p) n k k.2
      (fun i => v ⟨min i (n + 2), by omega⟩) hv w hw
    refine ⟨z, fun i hi => (face_eq i.2 z).symm.trans ((hz i i.2 fun h => hi (Fin.ext h)).trans ?_)⟩
    exact congrArg v (Fin.ext (min_eq_left (Nat.le_of_lt_succ i.2)))

/-- A simplicial set with one simplex in dimension `n` has one in every dimension below `n`. -/
theorem subsingleton_of_le {X : SSet.{u}} {j n : ℕ} (hj : j ≤ n) [Subsingleton (X _⦋n⦌)] :
    Subsingleton (X _⦋j⦌) := by
  let f : ⦋n⦌ ⟶ ⦋j⦌ := SimplexCategory.mkHom
    ⟨fun i => ⟨min i j, by omega⟩, fun i i' h => by
      have : (i : ℕ) ≤ i' := h
      exact Fin.mk_le_mk.mpr (by omega)⟩
  let g : ⦋j⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨fun i => ⟨i, by omega⟩, fun i i' h => h⟩
  have hfg : g ≫ f = 𝟙 _ := SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun i =>
    Fin.ext (min_eq_left (Nat.le_of_lt_succ i.2))))
  have h (z : X _⦋j⦌) : X.map g.op (X.map f.op z) = z := by
    change (X.map _ ≫ X.map _) z = _
    rw [← X.map_comp, ← op_comp, hfg, op_id, X.map_id]
    rfl
  exact ⟨fun a b => by rw [← h a, ← h b, Subsingleton.elim (X.map f.op a) (X.map f.op b)]⟩

section Pullback

variable {G X Y W : SSet.{u}} (g : X ⟶ Y) (p : W ⟶ Y)

/-- The pullback of `p` along `g`. -/
def pull : SSet.{u} where
  obj Δ := {z : X.obj Δ × W.obj Δ // g.app Δ z.1 = p.app Δ z.2}
  map f := TypeCat.ofHom fun z => ⟨(X.map f z.1.1, W.map f z.1.2), by
    rw [show g.app _ (X.map f z.1.1) = Y.map f (g.app _ z.1.1) from ConcreteCategory.congr_hom (g.naturality f) _, z.2]
    exact (ConcreteCategory.congr_hom (p.naturality f) _).symm⟩
  map_id Δ := ConcreteCategory.hom_ext _ _ fun z => Subtype.ext
    (Prod.ext (ConcreteCategory.congr_hom (X.map_id Δ) z.1.1) (ConcreteCategory.congr_hom (W.map_id Δ) z.1.2))
  map_comp f f' := ConcreteCategory.hom_ext _ _ fun z => Subtype.ext
    (Prod.ext (ConcreteCategory.congr_hom (X.map_comp f f') z.1.1) (ConcreteCategory.congr_hom (W.map_comp f f') z.1.2))

/-- The projection of the pullback to the base. -/
def pullFst : pull g p ⟶ X where
  app _ := TypeCat.ofHom fun z => z.1.1

variable [∀ Δ, Group (G.obj Δ)] [∀ Δ, MulAction (G.obj Δ) (W.obj Δ)] {p} (hp : IsPrincipal G p)

/-- The action of the group on the pullback of a principal fibration. -/
@[reducible]
def pullAction (Δ : SimplexCategoryᵒᵖ) : MulAction (G.obj Δ) ((pull g p).obj Δ) where
  smul a z := ⟨(z.1.1, a • z.1.2), z.2.trans ((hp.app_eq_iff _ _).mpr ⟨a, rfl⟩)⟩
  one_smul z := Subtype.ext (Prod.ext rfl (one_smul _ z.1.2))
  mul_smul a b z := Subtype.ext (Prod.ext rfl (mul_smul a b z.1.2))

theorem isSimplicialAction_pull [IsSimplicialAction G W] :
    letI := pullAction g hp
    IsSimplicialAction G (pull g p) :=
  letI := pullAction g hp
  { map_smul := fun f a z => Subtype.ext (Prod.ext rfl (IsSimplicialAction.map_smul f a z.1.2)) }

theorem isPrincipal_pullFst :
    letI := pullAction g hp
    IsPrincipal G (pullFst g p) :=
  letI := pullAction g hp
  { surjective := fun Δ x => by
      obtain ⟨w, hw⟩ := hp.surjective Δ (g.app Δ x)
      exact ⟨⟨(x, w), hw.symm⟩, rfl⟩
    app_eq_iff := fun z z' => by
      constructor
      · intro h
        have h : z.1.1 = z'.1.1 := h
        obtain ⟨a, ha⟩ := (hp.app_eq_iff z.1.2 z'.1.2).mp (by rw [← z.2, ← z'.2, h])
        exact ⟨a, Subtype.ext (Prod.ext h ha)⟩
      · rintro ⟨a, rfl⟩
        rfl
    free := fun a a' z h => hp.free a a' z.1.2 (congrArg (fun z => z.1.2) h) }

end Pullback

section Classifying

variable {X : SSet.{u}} [HornFilling X] (x : X _⦋0⦌) (n : ℕ) [Subsingleton (X _⦋n + 1⦌)]

/-- The class of a simplex of dimension `n + 2`. -/
def simplexClass (z : X _⦋n + 2⦌) : KanPi x (n + 1) := KanPi.mk (Hurewicz.toSphere x z)

theorem prod_simplexClass (w : X _⦋n + 3⦌) :
    ∏ i : Fin (n + 4), simplexClass x n (X.δ i w) ^ ((-1 : ℤ) ^ (i : ℕ)) = 1 := by
  let f : ℕ → Sphere x (n + 1) := fun j => if h : j < n + 4 then Hurewicz.toSphere x (X.δ ⟨j, h⟩ w) else 1
  have hf : Sphere.Bounds f := ⟨w, fun j => by simp only [f, dif_pos j.2]; rfl⟩
  rw [← KanPi.prod_faces f hf, prod_range]
  refine prod_congr rfl fun j _ => ?_
  simp only [f, dif_pos j.2]
  rfl

/-- **The classifying map of the lowest homotopy group.** -/
def classifying : X ⟶ EM (KanPi x (n + 1)) (n + 2) where
  app Δ := TypeCat.ofHom fun z => ⟨fun t => simplexClass x n (X.map t.op z), fun s => by
    refine Eq.trans ?_ (prod_simplexClass x n (X.map s.op z))
    refine prod_congr rfl fun i _ => congrArg (simplexClass x n · ^ _) ?_
    exact ConcreteCategory.congr_hom (X.map_comp s.op (SimplexCategory.δ i).op) z⟩
  naturality Δ Δ' f := ConcreteCategory.hom_ext _ _ fun z => Subtype.ext (funext fun t =>
    congrArg (simplexClass x n) (ConcreteCategory.congr_hom (X.map_comp f t.op) z).symm)

/-- The pullback of the path fibration along the classifying map. -/
noncomputable def killed : SSet.{u} := pull (classifying x n) (EM.coboundary (KanPi x (n + 1)) (n + 1))

namespace killed

/-- The projection. -/
noncomputable def proj : killed x n ⟶ X := pullFst _ _

noncomputable instance (Δ : SimplexCategoryᵒᵖ) :
    MulAction ((EM (KanPi x (n + 1)) (n + 1)).obj Δ) ((killed x n).obj Δ) :=
  pullAction _ EM.isPrincipal_coboundary Δ

instance : IsSimplicialAction (EM (KanPi x (n + 1)) (n + 1)) (killed x n) :=
  isSimplicialAction_pull _ EM.isPrincipal_coboundary

theorem isPrincipal_proj : IsPrincipal (EM (KanPi x (n + 1)) (n + 1)) (proj x n) :=
  isPrincipal_pullFst _ EM.isPrincipal_coboundary

instance : HornLifting (proj x n) := (isPrincipal_proj x n).hornLifting

instance : HornFilling (killed x n) := HornLifting.hornFilling (proj x n)

theorem classifying_vertex : (classifying x n).app _ x = 1 := by
  refine Subtype.ext (funext fun t => ?_)
  have h : X.map t.op x = pt x (n + 2) := congrArg (fun f : ⦋n + 2⦌ ⟶ ⦋0⦌ => X.map f.op x)
    (SimplexCategory.isTerminalZero.hom_ext _ _)
  change KanPi.mk (Hurewicz.toSphere x (X.map t.op x)) = 1
  rw [h]
  rfl

/-- The base point. -/
noncomputable def base : (killed x n) _⦋0⦌ := ⟨(x, 1), (classifying_vertex x n).trans EM.coboundary_one.symm⟩

variable {x n}

theorem pt_base (m : ℕ) : (pt (base x n) m).1 = (pt x m, 1) :=
  Prod.ext rfl (pt_one (G := Coch (KanPi x (n + 1)) (n + 1)) m)

theorem face_snd {m : ℕ} (z : (killed x n) _⦋m + 1⦌) (i : Fin (m + 2)) (t : ⦋n + 1⦌ ⟶ ⦋m⦌) :
    ((killed x n).δ i z).1.2 t = z.1.2 (t ≫ SimplexCategory.δ i) := rfl

theorem snd_eq_one {m : ℕ} {z : (killed x n) _⦋m + 1⦌} {i : Fin (m + 2)}
    (h : (killed x n).δ i z = pt (base x n) m) (t : ⦋n + 1⦌ ⟶ ⦋m⦌) :
    z.1.2 (t ≫ SimplexCategory.δ i) = 1 := by
  rw [← face_snd, h, pt_base]
  rfl

/-- The class of the simplex of `X` is the product of the values of the cochain on its faces. -/
theorem class_fst (z : (killed x n) _⦋n + 2⦌) : simplexClass x n z.1.1 =
    ∏ i : Fin (n + 3), z.1.2 (SimplexCategory.δ i) ^ ((-1 : ℤ) ^ (i : ℕ)) := by
  have h : _ = cod z.1.2 (𝟙 _) := congrFun (congrArg Subtype.val z.2) (𝟙 _)
  refine Eq.trans ?_ (h.trans (prod_congr rfl fun i _ => ?_))
  · exact congrArg (simplexClass x n)
      (by rw [op_id, X.map_id]; rfl : z.1.1 = X.map (𝟙 ⦋n + 2⦌).op z.1.1)
  · exact congrArg (z.1.2 · ^ _) (Category.comp_id _)

/-- The homotopy group that is killed goes to zero in `X`. -/
theorem map_proj_eq_one (a : KanPi (base x n) (n + 1)) : KanPi.map (proj x n) (base x n) (n + 1) a = 1 := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  change simplexClass x n a.1.1.1 = 1
  refine (class_fst a.1).trans (prod_eq_one fun i _ => ?_)
  have h := snd_eq_one (a.2 i) (𝟙 _)
  rw [Category.id_comp] at h
  rw [h, one_zpow]

/-- The value of a sphere of the fibre. -/
def value (b : Sphere (fibreVertex (proj x n) (base x n)) n) : KanPi x (n + 1) := b.1.1.1.2 (𝟙 _)

theorem ext_sphere {a b : Sphere (fibreVertex (proj x n) (base x n)) n} (h : value a = value b) :
    a = b := by
  refine Subtype.ext (Subtype.ext (Subtype.ext (Prod.ext (a.1.2.trans b.1.2.symm)
    (funext fun t => ?_))))
  by_cases ht : Function.Surjective t.toOrderHom
  · have : Epi t := SimplexCategory.epi_iff_surjective.mpr ht
    rw [SimplexCategory.eq_id_of_epi t]
    exact h
  · obtain ⟨i, t, rfl⟩ := SimplexCategory.eq_comp_δ_of_not_surjective t ht
    exact (snd_eq_one (congrArg Subtype.val (a.2 i)) t).trans
      (snd_eq_one (congrArg Subtype.val (b.2 i)) t).symm

theorem mk_eq_of_isBoundary {s : Sphere ((proj x n).app _ (base x n)) (n + 1)}
    {b : Sphere (fibreVertex (proj x n) (base x n)) n} (h : IsBoundary s b) :
    KanPi.mk (x := x) s = value b ^ ((-1 : ℤ) ^ (n + 2)) := by
  obtain ⟨z, hz, h₁, h₂⟩ := h
  have h₃ : KanPi.mk (x := x) s = simplexClass x n z.1.1 :=
    congrArg KanPi.mk (Subtype.ext hz.symm)
  rw [h₃, class_fst, Fin.prod_univ_castSucc, prod_eq_one, one_mul]
  · refine congrArg (· ^ _) ?_
    have h₄ := (face_eq (by omega) z).symm.trans h₂
    refine Eq.trans ?_ (congrArg (fun z : (killed x n) _⦋n + 1⦌ => z.1.2 (𝟙 _)) h₄)
    exact congrArg z.1.2 (Category.id_comp _).symm
  · intro i _
    have h₄ := snd_eq_one (i := i.castSucc) ((face_eq (by omega) z).symm.trans (h₁ i i.2)) (𝟙 _)
    rw [Category.id_comp] at h₄
    exact (congrArg (· ^ _) h₄).trans (one_zpow _)

/-- The boundary map onto the homotopy group of the fibre is surjective. -/
theorem boundary_surjective : Function.Surjective (KanPi.boundary (proj x n) (base x n) n) := fun b => by
  obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
  obtain ⟨s, hs⟩ := KanPi.mk_surjective (x := x) (value b ^ ((-1 : ℤ) ^ (n + 2)))
  obtain ⟨b', hb'⟩ := IsBoundary.exists (p := proj x n) (x := base x n) s
  refine ⟨KanPi.mk s, (KanPi.boundary_mk hb').trans (congrArg _ (ext_sphere ?_))⟩
  have h := hs.symm.trans (mk_eq_of_isBoundary hb')
  rcases neg_one_pow_eq_or ℤ (n + 2) with e | e
  · rw [e, zpow_one, zpow_one] at h
    exact h.symm
  · rw [e, zpow_neg_one, zpow_neg_one] at h
    exact (inv_injective h).symm

theorem subsingleton_fibre {j : ℕ} (h : j ≠ n) :
    Subsingleton (KanPi (fibreVertex (proj x n) (base x n)) j) :=
  (isPrincipal_proj x n).subsingleton_fibre_pi _ (EM.subsingleton_pi (by omega))

theorem eq_one_of_map_eq_one {j : ℕ} (h : j ≠ n) (a : KanPi (base x n) j)
    (ha : KanPi.map (proj x n) (base x n) j a = 1) : a = 1 := by
  have h₁ : a ∈ (KanPi.map (proj x n) (base x n) j).ker := ha
  rw [exact_fibre] at h₁
  obtain ⟨b, rfl⟩ := h₁
  rw [(subsingleton_fibre h).elim b 1, map_one]

/-- **The homotopy groups up to degree `n + 2` are trivial.** -/
theorem subsingleton_pi {j : ℕ} (hj : j ≤ n + 1) : Subsingleton (KanPi (base x n) j) := by
  suffices h : ∀ a : KanPi (base x n) j, a = 1 from ⟨fun a b => (h a).trans (h b).symm⟩
  intro a
  rcases hj.eq_or_lt with rfl | hj
  · exact eq_one_of_map_eq_one (by omega) a (map_proj_eq_one a)
  have h₁ : Subsingleton (X _⦋j + 1⦌) := subsingleton_of_le (n := n + 1) (by omega)
  have h₂ : KanPi.map (proj x n) (base x n) j a = 1 := by
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    exact congrArg KanPi.mk (Subtype.ext (h₁.elim _ _))
  rcases (Nat.lt_succ_iff.mp hj).eq_or_lt with rfl | hj
  · have h₃ : a ∈ (KanPi.map (proj x j) (base x j) j).ker := h₂
    rw [exact_fibre] at h₃
    obtain ⟨b, rfl⟩ := h₃
    have h₄ : b ∈ (KanPi.boundary (proj x j) (base x j) j).range := boundary_surjective b
    rw [← exact_boundary_right] at h₄
    exact h₄
  · exact eq_one_of_map_eq_one hj.ne a h₂

/-- **The homotopy groups in degrees above `n + 2` do not change.** -/
theorem bijective_pi {j : ℕ} (hj : n + 2 ≤ j) :
    Function.Bijective (KanPi.map (proj x n) (base x n) j) := by
  refine ⟨(injective_iff_map_eq_one _).mpr (eq_one_of_map_eq_one (by omega)), fun s => ?_⟩
  obtain ⟨j, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
  have h : s ∈ (KanPi.boundary (proj x n) (base x n) j).ker :=
    (subsingleton_fibre (by omega)).elim _ _
  rw [exact_boundary_left] at h
  exact h

/-- The total space is connected. -/
theorem isConnectedAt_base : IsConnectedAt (base x n) := fun v => by
  have h₀ : Subsingleton (X _⦋0⦌) := subsingleton_of_le (n := n + 1) (by omega)
  obtain ⟨g, rfl⟩ := ((isPrincipal_proj x n).app_eq_iff (base x n) v).mp (h₀.elim _ _)
  obtain ⟨e, he, he'⟩ := EM.isConnectedAt_one g
  refine ⟨e • pt (base x n) 1, ?_, ?_⟩
  · refine (IsSimplicialAction.map_smul _ e _).trans ?_
    exact congrArg₂ (· • ·) he ((δ_pt _ 0 0).trans (pt_zero _))
  · refine (IsSimplicialAction.map_smul _ e _).trans ?_
    exact (congrArg₂ (· • ·) he' ((δ_pt _ 0 1).trans (pt_zero _))).trans (one_smul _ _)

end killed

end Classifying

end SSet
