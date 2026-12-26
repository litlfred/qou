import MathlibExt.KanComplex.FaceRelation
import MathlibExt.KanComplex.ChainRetraction
import Mathlib.Data.Fintype.Card

/-!
# The Eilenberg subcomplex of a Kan complex

`SSet.eilenberg x M` is the subcomplex of the simplices whose faces of dimension `M` are all equal to
the degenerate simplex on the vertex `x`. It has one simplex in each dimension up to `M`. For a Kan
complex `X`:

* it is a Kan complex again (`SSet.eilenberg.hornFilling`);
* the simplices of dimension above `M` with faces in it belong to it (`SSet.eilenberg.mem_of_faces`), so
  it has the same homotopy groups at `x` above degree `M` (`SSet.eilenberg.piEquiv`);
* if `X` is connected and `π₁, …, π_M` vanish, then all simplices of `X` can be moved to it
  (`SSet.eilenberg.deformation`), so it has the same chains up to homotopy.

This is the reduction of the Hurewicz theorem to complexes with one simplex in low dimensions
(May, *Simplicial objects in algebraic topology*, §§8 and 13).
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {X Y : SSet.{u}}

theorem map_pt (x : X _⦋0⦌) {m n : ℕ} (f : ⦋m⦌ ⟶ ⦋n⦌) : X.map f.op (pt x n) = pt x m := by
  change (X.map _ ≫ X.map _) x = _
  rw [← X.map_comp]
  rfl

theorem app_pt (g : X ⟶ Y) (x : X _⦋0⦌) (n : ℕ) : g.app _ (pt x n) = pt (g.app _ x) n :=
  ConcreteCategory.congr_hom (g.naturality _) x

theorem app_δ (g : X ⟶ Y) {n : ℕ} (i : Fin (n + 2)) (z : X _⦋n + 1⦌) :
    g.app _ (X.δ i z) = Y.δ i (g.app _ z) := ConcreteCategory.congr_hom (g.naturality _) z

namespace Sphere

variable {x : X _⦋0⦌} {n : ℕ}

/-- The image of a sphere. -/
def map (g : X ⟶ Y) (a : Sphere x n) : Sphere (g.app _ x) n :=
  ⟨g.app _ a.1, fun i => by rw [← app_δ, a.2, app_pt]⟩

theorem map_one (g : X ⟶ Y) : map g (1 : Sphere x n) = 1 := Subtype.ext (app_pt g x _)

theorem Bounds.map {f : ℕ → Sphere x n} (h : Bounds f) (g : X ⟶ Y) :
    Bounds fun j => Sphere.map g (f j) := by
  obtain ⟨z, hz⟩ := h
  exact ⟨g.app _ z, fun j => by rw [← app_δ, hz]; rfl⟩

theorem map_four (g : X ⟶ Y) (a b c : Sphere x n) (j : ℕ) :
    map g (four a b c 1 j) = four (map g a) (map g b) (map g c) 1 j := by
  rcases j with _ | _ | _ | _ | j
  · rfl
  · rfl
  · rfl
  · exact map_one g
  · exact map_one g

theorem IsProd.map {a b c : Sphere x n} (h : IsProd a b c) (g : X ⟶ Y) :
    IsProd (Sphere.map g a) (Sphere.map g b) (Sphere.map g c) :=
  (Bounds.map h g).congr fun j _ => map_four g _ _ _ j

/-- A sphere whose class is trivial is the last face of a simplex whose other faces are constant. -/
theorem bounds_last [HornFilling X] {r : Sphere x n} (h : KanPi.mk r = 1) :
    Bounds fun j => if j = n + 2 then r else 1 := by
  rcases n with _ | n
  · refine Bounds.congr (KanPi.mk_eq.mp h : Bounds (four 1 1 r 1)) fun j hj => ?_
    rcases j with _ | _ | _ | j
    · rfl
    · rfl
    · rfl
    · omega
  · refine ((KanPi.bounds_shift_iff (n + 1) (by omega) (a := 1) (b := 1) (c := r)).mpr
      (by rw [h, _root_.mul_one])).congr fun j hj => ?_
    by_cases h₁ : j < n + 1
    · rw [shift, if_pos h₁, if_neg (by omega)]
    · obtain ⟨l, rfl⟩ : ∃ l, j = l + (n + 1) := ⟨j - (n + 1), by omega⟩
      rw [shift, if_neg h₁, Nat.add_sub_cancel]
      rcases l with _ | _ | _ | l
      · rw [if_neg (by omega)]; rfl
      · rw [if_neg (by omega)]; rfl
      · rw [if_pos (by omega)]; rfl
      · omega

end Sphere

/-- The map of homotopy groups of a map of Kan complexes. -/
noncomputable def KanPi.map [HornFilling X] [HornFilling Y] (g : X ⟶ Y) (x : X _⦋0⦌) (n : ℕ) :
    KanPi x n →* KanPi (g.app _ x) n :=
  MonoidHom.mk' (Quotient.map (Sphere.map g) fun a b (h : Sphere.IsProd a 1 b) => by
    have := h.map g
    rwa [Sphere.map_one] at this) fun a b => by
    obtain ⟨a, rfl⟩ := mk_surjective a
    obtain ⟨b, rfl⟩ := mk_surjective b
    obtain ⟨c, hc⟩ := Sphere.IsProd.exists_mul a b
    rw [isProd_iff.mp hc]
    exact (isProd_iff.mp (hc.map g)).symm

theorem KanPi.map_mk [HornFilling X] [HornFilling Y] (g : X ⟶ Y) {x : X _⦋0⦌} {n : ℕ}
    (a : Sphere x n) : KanPi.map g x n (mk a) = mk (Sphere.map g a) := rfl

/-- The simplices whose faces of dimension `M` are all degenerate on `x`. -/
def eilenberg (x : X _⦋0⦌) (M : ℕ) : X.Subcomplex where
  obj Δ := {z | ∀ f : ⦋M⦌ ⟶ Δ.unop, X.map f.op z = pt x M}
  map {Δ Δ'} g z hz f := by
    rw [← hz (f ≫ g.unop)]
    change (X.map _ ≫ X.map _) z = _
    rw [← X.map_comp]
    rfl

namespace eilenberg

variable (x : X _⦋0⦌) (M : ℕ)

theorem pt_mem (n : ℕ) : pt x n ∈ (eilenberg x M).obj (op ⦋n⦌) := fun f => map_pt x f

variable {x M}

theorem eq_pt {n : ℕ} (hn : n ≤ M) {z : X _⦋n⦌} (hz : z ∈ (eilenberg x M).obj (op ⦋n⦌)) :
    z = pt x n := by
  let f : ⦋M⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom
    ⟨fun i => ⟨min i n, by omega⟩, fun i j h => by
      have : (i : ℕ) ≤ j := h
      exact Fin.mk_le_mk.mpr (by omega)⟩
  let g : ⦋n⦌ ⟶ ⦋M⦌ := SimplexCategory.mkHom ⟨fun i => ⟨i, by omega⟩, fun i j h => h⟩
  have hfg : g ≫ f = 𝟙 _ := SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (funext fun i =>
    Fin.ext (min_eq_left (Nat.le_of_lt_succ i.2))))
  have h : X.map g.op (X.map f.op z) = z := by
    change (X.map _ ≫ X.map _) z = _
    rw [← X.map_comp, ← op_comp, hfg, op_id, X.map_id]
    rfl
  rw [← h, hz f, map_pt]

theorem mem_of_exists {n : ℕ} {z : X _⦋n + 1⦌} (h : ∀ f : ⦋M⦌ ⟶ ⦋n + 1⦌, ∃ i,
    (∀ j, f.toOrderHom j ≠ i) ∧ X.δ i z ∈ (eilenberg x M).obj (op ⦋n⦌)) :
    z ∈ (eilenberg x M).obj (op ⦋n + 1⦌) := fun f => by
  obtain ⟨i, hi, hz⟩ := h f
  obtain ⟨g, rfl⟩ := SimplexCategory.eq_comp_δ_of_not_surjective' f i hi
  rw [← hz g]
  change _ = (X.map _ ≫ X.map _) z
  rw [← X.map_comp]
  rfl

/-- A simplex belongs to the subcomplex if its faces do, but for a few of them. -/
theorem mem_of_faces_ne {n : ℕ} {z : X _⦋n + 1⦌} (S : Finset (Fin (n + 2)))
    (hS : S.card + M ≤ n) (h : ∀ i ∉ S, X.δ i z ∈ (eilenberg x M).obj (op ⦋n⦌)) :
    z ∈ (eilenberg x M).obj (op ⦋n + 1⦌) := mem_of_exists fun f => by
  by_contra! H
  have h₁ : (Finset.univ : Finset (Fin (n + 2))) ⊆ S ∪ Finset.univ.image f.toOrderHom := fun i _ => by
    by_contra hi
    rw [Finset.mem_union, not_or] at hi
    exact H i (fun j hj => hi.2 (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, hj⟩)) (h i hi.1)
  have h₂ := (Finset.card_le_card h₁).trans (Finset.card_union_le _ _)
  have h₃ : (Finset.univ.image f.toOrderHom).card ≤ M + 1 :=
    Finset.card_image_le.trans (by simp)
  rw [Finset.card_univ, Fintype.card_fin] at h₂
  omega

theorem mem_of_faces {n : ℕ} (hn : M ≤ n) {z : X _⦋n + 1⦌}
    (h : ∀ i, X.δ i z ∈ (eilenberg x M).obj (op ⦋n⦌)) : z ∈ (eilenberg x M).obj (op ⦋n + 1⦌) :=
  mem_of_faces_ne ∅ (by simpa) fun i _ => h i

/-- The Eilenberg subcomplex of a Kan complex is a Kan complex. -/
instance hornFilling [HornFilling X] : HornFilling (eilenberg x M : SSet.{u}) where
  fill_zero k y := by
    rcases Nat.eq_zero_or_pos M with rfl | hM
    · exact ⟨⟨pt x 1, pt_mem x 0 1⟩, fun i _ =>
        Subtype.ext ((δ_pt x 0 i).trans (eq_pt le_rfl y.2).symm)⟩
    · exact ⟨⟨pt x 1, pt_mem x M 1⟩, fun i _ =>
        Subtype.ext ((δ_pt x 0 i).trans (eq_pt (Nat.zero_le _) y.2).symm)⟩
  fill n k y h := by
    rcases Nat.lt_or_ge M (n + 1) with hn | hn
    · obtain ⟨z, hz⟩ := HornFilling.fill n k (fun i => (y i).1) fun i j hij hi hj =>
        congrArg Subtype.val (h i j hij hi hj)
      exact ⟨⟨z, mem_of_faces_ne {k} (by rw [Finset.card_singleton]; omega) fun i hi => by
        rw [hz i (by simpa using hi)]
        exact (y i).2⟩, fun i hi => Subtype.ext (hz i hi)⟩
    · exact ⟨⟨pt x _, pt_mem x M _⟩, fun i _ =>
        Subtype.ext ((δ_pt x _ i).trans (eq_pt hn (y i).2).symm)⟩

theorem subsingleton {n : ℕ} (hn : n ≤ M) : Subsingleton ((eilenberg x M : SSet.{u}) _⦋n⦌) :=
  ⟨fun a b => Subtype.ext ((eq_pt hn a.2).trans (eq_pt hn b.2).symm)⟩

variable (x M) in
/-- The vertex of the Eilenberg subcomplex. -/
def vertex : (eilenberg x M : SSet.{u}) _⦋0⦌ :=
  ⟨x, fun f => congrArg (fun g : ⦋M⦌ ⟶ ⦋0⦌ => X.map g.op x)
    (SimplexCategory.isTerminalZero.hom_ext f _)⟩

/-- A sphere of dimension above `M` is a sphere in the Eilenberg subcomplex. -/
def liftSphere {n : ℕ} (hn : M ≤ n) (a : Sphere x n) : Sphere (vertex x M) n :=
  ⟨⟨a.1, mem_of_faces hn fun i => (a.2 i).symm ▸ pt_mem x M n⟩, fun i => Subtype.ext (a.2 i)⟩

theorem bounds_liftSphere {n : ℕ} (hn : M ≤ n) {f : ℕ → Sphere x n} (h : Sphere.Bounds f) :
    Sphere.Bounds fun j => liftSphere hn (f j) := by
  obtain ⟨z, hz⟩ := h
  exact ⟨⟨z, mem_of_faces (by omega) fun i => (hz i).symm ▸ (liftSphere hn (f i)).1.2⟩,
    fun j => Subtype.ext (hz j)⟩

/-- The homotopy groups above degree `M` do not change. -/
noncomputable def piEquiv [HornFilling X] {n : ℕ} (hn : M ≤ n) :
    KanPi (vertex x M) n ≃* KanPi x n :=
  MulEquiv.ofBijective
    (KanPi.map (eilenberg x M).ι (vertex x M) n : KanPi (vertex x M) n →* KanPi x n) ⟨by
    refine (injective_iff_map_eq_one _).mpr fun a ha => ?_
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    refine KanPi.mk_eq.mpr ((bounds_liftSphere hn (KanPi.mk_eq.mp ha)).congr fun j _ => ?_)
    rcases j with _ | _ | _ | _ | j <;> rfl, fun a => by
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    exact ⟨KanPi.mk (liftSphere hn a), rfl⟩⟩

/-- **A connected Kan complex with trivial `π₁, …, π_M` can be moved to its Eilenberg subcomplex.** -/
def deformation [HornFilling X] (h₀ : ∀ v : X _⦋0⦌, ∃ e : X _⦋1⦌, X.δ 0 e = v ∧ X.δ 1 e = x)
    (h₁ : ∀ i < M, Subsingleton (KanPi x i)) : Deformation X where
  carrier n := (eilenberg x M).obj (op ⦋n⦌)
  face_mem h _ := (eilenberg x M).map _ h
  exists_edge v := by
    obtain ⟨e, he, he'⟩ := h₀ v
    exact ⟨e, he, he'.symm ▸ (vertex x M).2⟩
  exists_homotopy {n} r h := by
    rcases Nat.lt_or_ge n M with hn | hn
    · have hr (i : Fin (n + 2)) : X.δ i r = pt x n := by
        rw [← face_eq i.2]
        exact eq_pt hn.le (h i i.2)
      have := h₁ n hn
      obtain ⟨t, ht⟩ := Sphere.bounds_last (r := ⟨r, hr⟩) (Subsingleton.elim _ _)
      have ht' (j : Fin (n + 3)) (hj : (j : ℕ) ≠ n + 2) : X.δ j t = pt x (n + 1) :=
        (ht j).trans (congrArg Subtype.val (if_neg hj))
      refine ⟨t, ?_, ?_, fun i hi => ?_⟩
      · rw [face_eq (by omega)]
        exact (ht _).trans (congrArg Subtype.val (if_pos rfl))
      · rw [face_eq (by omega), ht' _ (by simp)]
        exact pt_mem x M _
      · rw [face_eq (by omega), ht' _ (by simp; omega), face_eq (by omega), hr]
        exact (map_pt x _).symm
    · refine ⟨degen (n + 1) r, face_degen_succ (by omega) r, ?_, fun i hi =>
        face_degen_lt hi (by omega) r⟩
      rw [face_degen_self (by omega)]
      exact mem_of_faces hn fun i => by
        rw [← face_eq i.2]
        exact h i i.2

end eilenberg

end SSet
