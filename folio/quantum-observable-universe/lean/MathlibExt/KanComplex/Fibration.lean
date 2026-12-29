import MathlibExt.KanComplex.Eilenberg

/-!
# The long exact sequence of a Kan fibration

A map `p : X ⟶ Y` is a Kan fibration if every horn in `X` has a filler over a given filler of its image
(`SSet.HornLifting`, in terms of faces). Let `x` be a vertex of `X`, let `y` be its image and let `F`
be the fibre over `y`. For Kan complexes `X` and `Y` this file has the boundary homomorphism
`∂ : π_(n+2)(Y, y) → π_(n+1)(F, x)` (`SSet.KanPi.boundary`) and proves that the sequence

`… → π_(n+2)(X) → π_(n+2)(Y) → π_(n+1)(F) → π_(n+1)(X) → π_(n+1)(Y)`

is exact (`SSet.exact_boundary_left`, `SSet.exact_boundary_right`, `SSet.exact_fibre`).

To define `∂` one lifts a sphere of `Y` to a simplex of `X` with all faces constant but the last. The last
face is a sphere of `F`. Lifts of the faces of a simplex are the faces of a simplex of `X`, up to the
last face, which then lies in `F` and shows the relation between the boundaries
(`SSet.IsBoundary.bounds`). This gives at once that `∂` is well defined and a homomorphism.

Reference: May, *Simplicial objects in algebraic topology*, §7.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {X Y : SSet.{u}}

/-- Every horn in `X` has a filler over a given filler of its image in `Y`. -/
class HornLifting (p : X ⟶ Y) : Prop where
  lift_zero (k : ℕ) (hk : k < 2) (y : X _⦋0⦌) (w : Y _⦋1⦌)
    (hw : ∀ i < 2, i ≠ k → face i w = p.app _ y) :
    ∃ z : X _⦋1⦌, p.app _ z = w ∧ ∀ i < 2, i ≠ k → face i z = y
  lift (n k : ℕ) (hk : k < n + 3) (y : ℕ → X _⦋n + 1⦌)
    (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k → face i (y (j + 1)) = face j (y i))
    (w : Y _⦋n + 2⦌) (hw : ∀ i < n + 3, i ≠ k → face i w = p.app _ (y i)) :
    ∃ z : X _⦋n + 2⦌, p.app _ z = w ∧ ∀ i < n + 3, i ≠ k → face i z = y i

theorem app_face (g : X ⟶ Y) {n : ℕ} (i : ℕ) (z : X _⦋n + 1⦌) :
    g.app _ (face i z) = face i (g.app _ z) := app_δ g _ z

theorem face_pt (x : X _⦋0⦌) (n i : ℕ) : face i (pt x (n + 1)) = pt x n := δ_pt x n _

/-- The fibre of `p` over the vertex `y`. -/
def fibre (p : X ⟶ Y) (y : Y _⦋0⦌) : X.Subcomplex where
  obj Δ := {z | p.app Δ z = Y.map (SimplexCategory.const Δ.unop ⦋0⦌ 0).op y}
  map {Δ Δ'} g z hz := by
    refine (ConcreteCategory.congr_hom (p.naturality g) z).trans ((congrArg (Y.map g) hz).trans ?_)
    change (Y.map _ ≫ Y.map _) y = _
    rw [← Y.map_comp]
    rfl

theorem mem_fibre {p : X ⟶ Y} {y : Y _⦋0⦌} {n : ℕ} {z : X _⦋n⦌} :
    z ∈ (fibre p y).obj (op ⦋n⦌) ↔ p.app _ z = pt y n := Iff.rfl

theorem pt_mem_fibre (p : X ⟶ Y) (x : X _⦋0⦌) (n : ℕ) :
    pt x n ∈ (fibre p (p.app _ x)).obj (op ⦋n⦌) := app_pt p x n

/-- The base point of the fibre. -/
def fibreVertex (p : X ⟶ Y) (x : X _⦋0⦌) : (fibre p (p.app _ x) : SSet.{u}) _⦋0⦌ :=
  ⟨x, by
    have h := pt_mem_fibre p x 0
    have e : pt x 0 = x := by
      rw [pt, SimplexCategory.isTerminalZero.hom_ext (SimplexCategory.const ⦋0⦌ ⦋0⦌ 0) (𝟙 _), op_id,
        X.map_id]
      rfl
    rwa [e] at h⟩

/-- The fibre of a Kan fibration is a Kan complex. -/
instance hornFilling_fibre (p : X ⟶ Y) [HornLifting p] (y : Y _⦋0⦌) :
    HornFilling (fibre p y : SSet.{u}) where
  fill_zero k v := by
    obtain ⟨z, hz, h⟩ := HornLifting.lift_zero (p := p) k k.2 v.1 (pt y 1) fun i _ _ =>
      (face_pt y 0 i).trans (mem_fibre.mp v.2).symm
    exact ⟨⟨z, hz⟩, fun i hi => Subtype.ext ((face_eq i.2 z).symm.trans
      (h i i.2 fun h => hi (Fin.ext h)))⟩
  fill n k v h := by
    obtain ⟨z, hz, hz'⟩ := HornLifting.lift (p := p) n k k.2
      (fun i => (v ⟨min i (n + 2), by omega⟩).1) (fun i j hij hj hi hj' => by
        have h₁ := congrArg Subtype.val (h ⟨i, by omega⟩ ⟨j, hj⟩ hij
          (fun h => hi (congrArg Fin.val h)) fun h => hj' (congrArg Fin.val h))
        simp only [min_eq_left (show i ≤ n + 2 by omega), min_eq_left (show j + 1 ≤ n + 2 by omega)]
        rw [face_eq (by omega), face_eq hj]
        exact h₁) (pt y _) fun i _ _ => (face_pt y _ i).trans (mem_fibre.mp (v _).2).symm
    refine ⟨⟨z, hz⟩, fun i hi => Subtype.ext ((face_eq i.2 z).symm.trans
      ((hz' i i.2 fun h => hi (Fin.ext h)).trans ?_))⟩
    exact congrArg (fun l => (v l).1) (Fin.ext (min_eq_left (Nat.le_of_lt_succ i.2)))

namespace Sphere

variable {x : X _⦋0⦌} {n : ℕ}

theorem face_val (a : Sphere x n) (i : ℕ) : face i a.1 = pt x n := a.2 _

/-- A simplex with constant faces. -/
def ofFaces (a : X _⦋n + 1⦌) (h : ∀ i < n + 2, face i a = pt x n) : Sphere x n :=
  ⟨a, fun i => (face_eq i.2 a).symm.trans (h i i.2)⟩

theorem bounds_iff_face {f : ℕ → Sphere x n} :
    Bounds f ↔ ∃ z : X _⦋n + 2⦌, ∀ j < n + 3, face j z = (f j).1 :=
  ⟨fun ⟨z, hz⟩ => ⟨z, fun j hj => (face_eq hj z).trans (hz ⟨j, hj⟩)⟩,
    fun ⟨z, hz⟩ => ⟨z, fun j => (face_eq j.2 z).symm.trans (hz j j.2)⟩⟩

/-- Two spheres are homotopic if and only if they are the last two faces of a simplex whose other
faces are constant. -/
theorem bounds_last_two [HornFilling X] {a b : Sphere x n} :
    Bounds (fun j => if j = n + 1 then b else if j = n + 2 then a else 1) ↔
      KanPi.mk a = KanPi.mk b := by
  rcases n with _ | n
  · rw [KanPi.mk_eq]
    refine ⟨fun h => h.congr fun j hj => ?_, fun h => Bounds.congr h fun j hj => ?_⟩ <;>
    · rcases j with _ | _ | _ | j
      · rfl
      · rfl
      · rfl
      · omega
  · have h : ∀ j < n + 1 + 3, shift (n + 1) (four 1 b a 1) j =
        if j = n + 1 + 1 then b else if j = n + 1 + 2 then a else 1 := fun j hj => by
      by_cases h₁ : j < n + 1
      · rw [shift, if_pos h₁, if_neg (by omega), if_neg (by omega)]
      · obtain ⟨l, rfl⟩ : ∃ l, j = l + (n + 1) := ⟨j - (n + 1), by omega⟩
        rw [shift, if_neg h₁, Nat.add_sub_cancel]
        rcases l with _ | _ | _ | l
        · rw [if_neg (by omega), if_neg (by omega)]; rfl
        · rw [if_pos (by omega)]; rfl
        · rw [if_neg (by omega), if_pos (by omega)]; rfl
        · omega
    have h₂ := KanPi.bounds_shift_iff (n + 1) (by omega) (a := (1 : Sphere x (n + 1))) (b := b) (c := a)
    rw [KanPi.mk_one, _root_.one_mul] at h₂
    exact (⟨fun h' => h'.congr fun j hj => (h j hj).symm, fun h' => h'.congr h⟩ : _ ↔ _).trans
      (h₂.trans eq_comm)

/-- The same for the two faces before the last face. -/
theorem bounds_middle [HornFilling X] {a b : Sphere x (n + 1)} :
    Bounds (fun j => if j = n + 1 then b else if j = n + 2 then a else 1) ↔
      KanPi.mk a = KanPi.mk b := by
  have h : ∀ j < n + 1 + 3, shift (n + 1) (four b a 1 1) j =
      if j = n + 1 then b else if j = n + 2 then a else 1 := fun j hj => by
    by_cases h₁ : j < n + 1
    · rw [shift, if_pos h₁, if_neg (by omega), if_neg (by omega)]
    · obtain ⟨l, rfl⟩ : ∃ l, j = l + (n + 1) := ⟨j - (n + 1), by omega⟩
      rw [shift, if_neg h₁, Nat.add_sub_cancel]
      rcases l with _ | _ | _ | l
      · rw [if_pos (by omega)]; rfl
      · rw [if_neg (by omega), if_pos (by omega)]; rfl
      · rw [if_neg (by omega), if_neg (by omega)]; rfl
      · omega
  have h₂ := KanPi.bounds_shift_iff (n + 1) (by omega) (a := b) (b := a) (c := (1 : Sphere x (n + 1)))
  rw [KanPi.mk_one, _root_.mul_one] at h₂
  exact (⟨fun h' => h'.congr fun j hj => (h j hj).symm, fun h' => h'.congr h⟩ : _ ↔ _).trans h₂

end Sphere

section Boundary

variable {p : X ⟶ Y} {x : X _⦋0⦌} {n : ℕ}

/-- The sphere `b` of the fibre is the last face of a lift of the sphere `s`, whose other faces are
constant. -/
def IsBoundary (s : Sphere (p.app _ x) (n + 1)) (b : Sphere (fibreVertex p x) n) : Prop :=
  ∃ z : X _⦋n + 2⦌, p.app _ z = s.1 ∧ (∀ i < n + 2, face i z = pt x (n + 1)) ∧
    face (n + 2) z = b.1.1

theorem IsBoundary.exists [HornLifting p] (s : Sphere (p.app _ x) (n + 1)) :
    ∃ b : Sphere (fibreVertex p x) n, IsBoundary s b := by
  obtain ⟨z, hz, h⟩ := HornLifting.lift (p := p) n (n + 2) (by omega) (fun _ => pt x (n + 1))
    (fun i j _ _ _ _ => by rw [face_pt, face_pt]) s.1 fun i _ _ => (s.face_val i).trans (app_pt p x _).symm
  have hF : face (n + 2) z ∈ (fibre p (p.app _ x)).obj (op ⦋n + 1⦌) := by
    rw [mem_fibre, app_face, hz, s.face_val]
  refine ⟨Sphere.ofFaces ⟨_, hF⟩ fun i hi => Subtype.ext ?_, z, hz, fun i hi =>
    h i (by omega) (by omega), rfl⟩
  exact (face_face (by omega) (by omega) z).trans
    ((congrArg _ (h i (by omega) (by omega))).trans (face_pt x n _))

theorem IsBoundary.one : IsBoundary (1 : Sphere (p.app _ x) (n + 1)) 1 :=
  ⟨pt x _, app_pt p x _, fun i _ => face_pt x _ i, face_pt x _ _⟩

/-- **The boundaries of the faces of a simplex are the faces of a simplex of the fibre.** -/
theorem IsBoundary.bounds [HornLifting p] {f : ℕ → Sphere (p.app _ x) (n + 1)}
    {g : ℕ → Sphere (fibreVertex p x) n} (hf : Sphere.Bounds f) (hl : f (n + 3) = 1)
    (h : ∀ j < n + 3, IsBoundary (f j) (g j)) : Sphere.Bounds g := by
  have : ∀ j, ∃ z : X _⦋n + 2⦌, j < n + 3 → p.app _ z = (f j).1 ∧
      (∀ i < n + 2, face i z = pt x (n + 1)) ∧ face (n + 2) z = (g j).1.1 := fun j => by
    by_cases hj : j < n + 3
    · obtain ⟨z, hz⟩ := h j hj
      exact ⟨z, fun _ => hz⟩
    · exact ⟨pt x _, fun h => absurd h hj⟩
  choose u hu using this
  obtain ⟨w, hw⟩ := Sphere.bounds_iff_face.mp hf
  obtain ⟨t, ht, ht'⟩ := HornLifting.lift (p := p) (n + 1) (n + 3) (by omega) u
    (fun i j _ _ _ _ => by
      rw [(hu (j + 1) (by omega)).2.1 i (by omega), (hu i (by omega)).2.1 j (by omega)]) w
    fun i hi hi' => (hw i hi).trans (hu i (by omega)).1.symm
  have hF : face (n + 3) t ∈ (fibre p (p.app _ x)).obj (op ⦋n + 2⦌) := by
    rw [mem_fibre, app_face, ht, hw _ (by omega), hl]
    rfl
  refine Sphere.bounds_iff_face.mpr ⟨⟨_, hF⟩, fun j hj => Subtype.ext ?_⟩
  exact (face_face (by omega) (by omega) t).trans
    ((congrArg _ (ht' j (by omega) (by omega))).trans (hu j hj).2.2)

theorem IsBoundary.isProd [HornLifting p] {s s' s'' : Sphere (p.app _ x) (n + 1)}
    {b b' b'' : Sphere (fibreVertex p x) n} (h : IsBoundary s b) (h' : IsBoundary s' b')
    (h'' : IsBoundary s'' b'') (H : Sphere.IsProd s s' s'') : Sphere.IsProd b b' b'' :=
  IsBoundary.bounds H (by rcases n with _ | n <;> rfl) fun j _ => by
    rcases j with _ | _ | _ | _ | j
    · exact h'
    · exact h''
    · exact h
    · exact IsBoundary.one
    · exact IsBoundary.one

variable (p x n) [HornFilling Y] [HornLifting p]

/-- **The boundary homomorphism** `π_(n+2)(Y) → π_(n+1)(F)` of a Kan fibration. -/
noncomputable def KanPi.boundary : KanPi (p.app _ x) (n + 1) →* KanPi (fibreVertex p x) n :=
  MonoidHom.mk' (Quotient.lift (s := Sphere.setoid _ (n + 1))
    (fun s => KanPi.mk (IsBoundary.exists s).choose) fun s s' h => KanPi.mk_eq.mpr
      ((IsBoundary.exists s).choose_spec.isProd IsBoundary.one (IsBoundary.exists s').choose_spec h))
    fun s s' => by
      obtain ⟨s, rfl⟩ := KanPi.mk_surjective s
      obtain ⟨s', rfl⟩ := KanPi.mk_surjective s'
      obtain ⟨s'', h⟩ := Sphere.IsProd.exists_mul s s'
      rw [KanPi.isProd_iff.mp h]
      exact (KanPi.isProd_iff.mp ((IsBoundary.exists s).choose_spec.isProd
        (IsBoundary.exists s').choose_spec (IsBoundary.exists s'').choose_spec h)).symm

variable {p x n}

theorem KanPi.boundary_mk {s : Sphere (p.app _ x) (n + 1)} {b : Sphere (fibreVertex p x) n}
    (h : IsBoundary s b) : KanPi.boundary p x n (KanPi.mk s) = KanPi.mk b :=
  KanPi.mk_eq.mpr ((IsBoundary.exists s).choose_spec.isProd IsBoundary.one h
    (Sphere.IsProd.mul_one s))

variable [HornFilling X]

omit [HornFilling Y] in
/-- The map from the homotopy groups of the fibre. -/
noncomputable def fibreMap (p : X ⟶ Y) [HornLifting p] (x : X _⦋0⦌) (n : ℕ) :
    KanPi (fibreVertex p x) n →* KanPi x n := KanPi.map (fibre p (p.app _ x)).ι (fibreVertex p x) n

variable (p x n)

/-- **Exactness at the homotopy groups of `X`.** -/
theorem exact_fibre : (KanPi.map p x n).ker = (fibreMap p x n).range := by
  ext a
  constructor
  · intro ha
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    obtain ⟨w, hw⟩ := Sphere.bounds_iff_face.mp (Sphere.bounds_last_two.mpr
      (show KanPi.mk (Sphere.map p a) = KanPi.mk 1 from ha))
    obtain ⟨z, hz, h⟩ := HornLifting.lift (p := p) n (n + 1) (by omega)
      (fun j => if j = n + 2 then a.1 else pt x (n + 1)) (fun i j _ hj _ _ => by
        beta_reduce
        split_ifs <;> simp only [Sphere.face_val, face_pt]) w fun i hi hi' => by
          rw [hw i hi]
          by_cases h : i = n + 2
          · simp only [if_neg hi', if_pos h]
            rfl
          · simp only [if_neg hi', if_neg h]
            exact (app_pt p x _).symm
    have hF : face (n + 1) z ∈ (fibre p (p.app _ x)).obj (op ⦋n + 1⦌) := by
      rw [mem_fibre, app_face, hz, hw _ (by omega), if_pos rfl]
      rfl
    have hb : ∀ i < n + 2, face i (face (n + 1) z) = pt x n := fun i hi => by
      by_cases hi' : i = n + 1
      · subst hi'
        rw [← face_face le_rfl (by omega), h (n + 2) (by omega) (by omega), if_pos rfl, a.face_val]
      · rw [face_face (by omega) (by omega), h i (by omega) hi', if_neg (by omega), face_pt]
    refine ⟨KanPi.mk (Sphere.ofFaces ⟨_, hF⟩ fun i hi => Subtype.ext (hb i hi)), ?_⟩
    refine (Sphere.bounds_last_two.mp (Sphere.bounds_iff_face.mpr ⟨z, fun j hj => ?_⟩)).symm
    by_cases h₁ : j = n + 1
    · subst h₁
      rw [if_pos rfl]
      rfl
    · rw [if_neg h₁, h j hj h₁]
      split_ifs with h2
      · first | rfl | (rw [if_pos h2]; rfl) | simp [h2]
      · first | rfl | (rw [if_neg h2]; rfl) | (simp [h2]; done) | (simp [h2, fibreVertex]; done) | (simp [h2]; rfl) | (simp [h2]; simp [fibreVertex]; done) | (simp [h2]; exact congrArg _ rfl) | (erw [Sphere.one_val]; rfl) | (simp [Sphere.one_val]; rfl) | (simp [Sphere.one_val, pt, h2]) | (simp [Sphere.one_val, pt, h2]; rfl)
  · rintro ⟨b, rfl⟩
    obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
    exact congrArg KanPi.mk (Subtype.ext (mem_fibre.mp b.1.2))

/-- **Exactness at the homotopy groups of the fibre.** -/
theorem exact_boundary_right : (fibreMap p x n).ker = (KanPi.boundary p x n).range := by
  ext b
  constructor
  · intro hb
    obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
    obtain ⟨z, hz⟩ := Sphere.bounds_iff_face.mp (Sphere.bounds_last
      (show KanPi.mk (Sphere.map (fibre p (p.app _ x)).ι b) = 1 from hb))
    have h₁ : ∀ i < n + 2, face i z = pt x (n + 1) := fun i hi =>
      (hz i (by omega)).trans (congrArg Subtype.val (if_neg (by omega)))
    have h₂ : face (n + 2) z = b.1.1 := (hz _ (by omega)).trans (congrArg Subtype.val (if_pos rfl))
    refine ⟨KanPi.mk (Sphere.ofFaces (p.app _ z) fun i hi => ?_), KanPi.boundary_mk ⟨z, rfl, h₁, h₂⟩⟩
    rw [← app_face]
    by_cases h : i = n + 2
    · rw [h, h₂]
      exact mem_fibre.mp b.1.2
    · rw [h₁ i (by omega), app_pt]
  · rintro ⟨s, rfl⟩
    obtain ⟨s, rfl⟩ := KanPi.mk_surjective s
    obtain ⟨b, z, hz, h₁, h₂⟩ := IsBoundary.exists s
    rw [KanPi.boundary_mk ⟨z, hz, h₁, h₂⟩]
    refine (Sphere.bounds_last_two.mp (Sphere.bounds_iff_face.mpr ⟨z, fun j hj => ?_⟩) :
      KanPi.mk (Sphere.map (fibre p (p.app _ x)).ι b) = KanPi.mk 1)
    by_cases h : j = n + 2
    · rw [h, h₂, if_neg (by omega), if_pos rfl]
      rfl
    · rw [h₁ j (by omega), if_neg h]
      split_ifs <;> rfl

/-- **Exactness at the homotopy groups of `Y`.** -/
theorem exact_boundary_left : (KanPi.boundary p x n).ker = (KanPi.map p x (n + 1)).range := by
  ext s
  constructor
  · intro hs
    obtain ⟨s, rfl⟩ := KanPi.mk_surjective s
    obtain ⟨b, z, hz, h₁, h₂⟩ := IsBoundary.exists s
    have hb : KanPi.mk b = 1 := (KanPi.boundary_mk ⟨z, hz, h₁, h₂⟩).symm.trans hs
    obtain ⟨w, hw⟩ := Sphere.bounds_iff_face.mp (Sphere.bounds_last hb)
    have hw₁ : ∀ i < n + 2, face i w.1 = pt x (n + 1) := fun i hi =>
      (congrArg Subtype.val (hw i (by omega))).trans
        (congrArg (fun a : Sphere (fibreVertex p x) n => a.1.1) (if_neg (by omega)))
    have hw₂ : face (n + 2) w.1 = b.1.1 := (congrArg Subtype.val (hw _ (by omega))).trans
      (congrArg (fun a : Sphere (fibreVertex p x) n => a.1.1) (if_pos rfl))
    let u : ℕ → X _⦋n + 2⦌ := fun j => if j = n + 2 then z else if j = n + 3 then w.1 else pt x _
    have hu (i j : ℕ) (hi : i < n + 2) : face i (u j) = pt x (n + 1) := by
      simp only [u]
      split_ifs
      · exact h₁ i hi
      · exact hw₁ i hi
      · exact face_pt x _ i
    obtain ⟨t, ht⟩ := HornFilling.fill_face (X := X) (n := n + 1) (k := n + 1) (by omega) u
      fun i j hij hj hi hj' => by
        by_cases h : i = n + 2
        · obtain rfl : j = n + 2 := by omega
          subst h
          simp only [u, if_pos, if_neg (show n + 2 + 1 ≠ n + 2 by omega)]
          rw [h₂, hw₂]
        · rw [hu i _ (by omega)]
          simp only [u, if_neg h, if_neg (show i ≠ n + 3 by omega), face_pt]
    have hb' : ∀ i < n + 3, face i (face (n + 1) t) = pt x (n + 1) := fun i hi => by
      by_cases hi' : i ≤ n
      · rw [face_face hi' (by omega), ht i (by omega) (by omega), hu _ _ (by omega)]
      · rw [← face_face (by omega) (by omega), ht (i + 1) (by omega) (by omega), hu _ _ (by omega)]
    let a : Sphere x (n + 1) := Sphere.ofFaces _ hb'
    refine ⟨KanPi.mk a, (Sphere.bounds_middle.mp (Sphere.bounds_iff_face.mpr
      ⟨p.app _ t, fun j hj => ?_⟩)).symm⟩
    rw [← app_face]
    by_cases h : j = n + 1
    · subst h
      rw [if_pos rfl]
      rfl
    · rw [ht j hj h, if_neg h]
      by_cases h₃ : j = n + 2
      · simp only [u, if_pos h₃, hz]
      · simp only [u, if_neg h₃]
        by_cases h₄ : j = n + 3
        · rw [if_pos h₄]
          exact w.2
        · rw [if_neg h₄]
          exact app_pt p x _
  · rintro ⟨a, rfl⟩
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    exact KanPi.boundary_mk ⟨a.1, rfl, fun i _ => a.face_val i, a.face_val _⟩

end Boundary

end SSet
