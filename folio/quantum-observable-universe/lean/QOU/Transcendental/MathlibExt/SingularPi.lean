import MathlibExt.HomotopyGroupFunctor
import QOU.Transcendental.MathlibExt.PathFibration
import QOU.Transcendental.MathlibExt.SingularLoops

/-!
# Homotopy groups by cubes and by simplices

`TopCat.piIso`: the homotopy group `π_(n+1)(X, x)`, defined with cubes, is isomorphic to the homotopy
group `SSet.KanPi` of the singular simplicial set, naturally in the pointed space `(X, x)`.

The proof removes one coordinate of the cube at a time, by the path fibration.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

/-- The map of simplicial homotopy groups of a based map. -/
noncomputable def kanMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    KanPi (singVertex x) n →* KanPi (singVertex y) n :=
  h ▸ KanPi.map (toSSet.map f) (singVertex x) n

/-- The image of a sphere. -/
noncomputable def sphereMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : Sphere (singVertex x) n) :
    Sphere (singVertex y) n :=
  ⟨(toSSet.map f).app _ a.1, fun i => by
    subst h; exact (Sphere.map (toSSet.map f) a).2 i⟩

theorem kanMap_mk (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : Sphere (singVertex x) n) :
    kanMap f h n (KanPi.mk a) = KanPi.mk (sphereMap f h a) := by
  subst h; rfl

theorem kanMap_comp (f : X ⟶ Y) (g : Y ⟶ Z) {x : X} {y : Y} {z : Z} (h : f x = y) (h' : g y = z)
    (h'' : (f ≫ g) x = z) (a : KanPi (singVertex x) n) :
    kanMap g h' n (kanMap f h n a) = kanMap (f ≫ g) h'' n a := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  rw [kanMap_mk, kanMap_mk, kanMap_mk]; rfl

theorem kanMap_congr {f g : X ⟶ Y} (e : f = g) {x : X} {y : Y} (h : f x = y) (h' : g x = y)
    (a : KanPi (singVertex x) n) : kanMap f h n a = kanMap g h' n a := by
  subst e; rfl

theorem kanMap_id {x : X} (h : (𝟙 X : X ⟶ X) x = x) (a : KanPi (singVertex x) n) :
    kanMap (𝟙 X) h n a = a := by
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  rw [kanMap_mk]; rfl

/-- The isomorphism of an isomorphism of spaces. -/
noncomputable def kanIso (e : X ≅ Y) {x : X} {y : Y} (h : e.hom x = y) (n : ℕ) :
    KanPi (singVertex x) n ≃* KanPi (singVertex y) n :=
  have h' : e.inv y = x := by rw [← h]; exact ConcreteCategory.congr_hom e.hom_inv_id x
  { kanMap e.hom h n with
    invFun := kanMap e.inv h' n
    left_inv := fun a => (kanMap_comp _ _ _ _ (by rw [e.hom_inv_id]; rfl) a).trans
      ((kanMap_congr e.hom_inv_id _ rfl a).trans (kanMap_id _ a))
    right_inv := fun a => (kanMap_comp _ _ _ _ (by rw [e.inv_hom_id]; rfl) a).trans
      ((kanMap_congr e.inv_hom_id _ rfl a).trans (kanMap_id _ a)) }

theorem kanIso_apply (e : X ≅ Y) {x : X} {y : Y} (h : e.hom x = y) (a : KanPi (singVertex x) n) :
    kanIso e h n a = kanMap e.hom h n a := rfl

/-! ### Loops -/

/-- The map of loop spaces of a based map. -/
def loopMap (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) : loopSpace X x ⟶ loopSpace Y y :=
  ofHom ⟨fun γ => (γ.map f.hom.continuous).cast h.symm h.symm,
    continuous_induced_rng.mpr ((ContinuousMap.continuous_postcomp f.hom).comp continuous_induced_dom)⟩

theorem loopMap_const (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    loopMap f h constLoop = constLoop := Path.ext (funext fun _ => h)

theorem loopIso_natural (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : KanPi (singVertex x) (n + 1)) :
    loopIso Y y n (kanMap f h (n + 1) a) =
      kanMap (loopMap f h) (loopMap_const f h) n (loopIso X x n a) := by
  subst h
  exact loopIso_naturality f n a

/-! ### Cubes -/

/-- The space of cubes with constant boundary. -/
abbrev cubeSpace (N : Type) (X : TopCat.{u}) (x : X) : TopCat.{u} := of (GenLoop N X x)

/-- The constant cube. -/
abbrev constCube {N : Type} {X : TopCat.{u}} {x : X} : cubeSpace N X x := GenLoop.const

/-- The map of spaces of cubes of a based map. -/
def cubeMap (N : Type) (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    cubeSpace N X x ⟶ cubeSpace N Y y :=
  ofHom ⟨HomotopyGroupFunctor.genLoopMap f.hom h, Continuous.subtype_mk
    ((ContinuousMap.continuous_postcomp f.hom).comp continuous_subtype_val) _⟩

theorem cubeMap_const {N : Type} (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) :
    cubeMap N f h constCube = constCube := GenLoop.ext _ _ fun _ => h

variable (X) in
/-- Cubes of dimension zero are points. -/
def pointIso (N : Type) [IsEmpty N] (x : X) : X ≅ cubeSpace N X x :=
  isoOfHomeo (genLoopHomeoOfIsEmpty N x).symm

variable (X) in
/-- A cube is a loop of cubes of lower dimension. -/
def stepIso {N : Type} [DecidableEq N] (i : N) (x : X) :
    loopSpace (cubeSpace { j // j ≠ i } X x) constCube ≅ cubeSpace N X x :=
  isoOfHomeo (GenLoop.loopHomeo i).symm

/-- **A cube of dimension `n` lowers the degree by `n`.** -/
theorem exists_cubeIso (n : ℕ) : ∀ (N : Type) [Fintype N] [DecidableEq N], Fintype.card N = n →
    ∀ m l : ℕ, l = m + n → ∃ e : ∀ (X : TopCat.{u}) (x : X),
      KanPi (singVertex x) l ≃* KanPi (singVertex (constCube (N := N) (x := x))) m,
      ∀ (X Y : TopCat.{u}) (f : X ⟶ Y) (x : X) (y : Y) (h : f x = y) (a : KanPi (singVertex x) l),
        e Y y (kanMap f h l a) = kanMap (cubeMap N f h) (cubeMap_const f h) m (e X x a) := by
  induction n with
  | zero =>
    intro N _ _ hN m l hl
    obtain rfl : l = m := hl
    have := Fintype.card_eq_zero_iff.mp hN
    have base (X : TopCat.{u}) (x : X) : (pointIso X N x).hom x = constCube :=
      by refine GenLoop.ext _ _ fun _ => ?_; rfl
    refine ⟨fun X x => kanIso (pointIso X N x) (base X x) l, fun X Y f x y h a => ?_⟩
    have c : f ≫ (pointIso Y N y).hom = (pointIso X N x).hom ≫ cubeMap N f h := by
      refine TopCat.hom_ext (ContinuousMap.ext fun p => GenLoop.ext _ _ fun t => ?_)
      rfl
    have b : (f ≫ (pointIso Y N y).hom) x = constCube :=
      (congrArg (pointIso Y N y).hom h).trans (base Y y)
    rw [kanIso_apply, kanIso_apply, kanMap_comp _ _ _ _ b, kanMap_comp _ _ _ _ (c ▸ b)]
    exact kanMap_congr c _ _ a
  | succ n ih =>
    intro N _ _ hN m l hl
    have hpos : 0 < Fintype.card N := by omega
    obtain ⟨i⟩ := Fintype.card_pos_iff.mp hpos
    have hM : Fintype.card { j // j ≠ i } = n := by
      rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, hN]; rfl
    obtain ⟨e, he⟩ := ih { j // j ≠ i } hM (m + 1) l (by omega)
    have base (X : TopCat.{u}) (x : X) : (stepIso X i x).hom constLoop = constCube :=
      by refine GenLoop.ext _ _ fun _ => ?_; rfl
    refine ⟨fun X x => ((e X x).trans (loopIso _ constCube m)).trans
      (kanIso (stepIso X i x) (base X x) m), fun X Y f x y h a => ?_⟩
    have c : loopMap (cubeMap _ f h) (cubeMap_const f h) ≫ (stepIso Y i y).hom =
        (stepIso X i x).hom ≫ cubeMap N f h := by
      refine TopCat.hom_ext (ContinuousMap.ext fun p => GenLoop.ext _ _ fun t => ?_)
      rfl
    have b : (loopMap (cubeMap _ f h) (cubeMap_const f h) ≫ (stepIso Y i y).hom) constLoop =
        constCube :=
        (congrArg (stepIso Y i y).hom (loopMap_const _ (cubeMap_const f h))).trans (base Y y)
    simp only [MulEquiv.trans_apply]
    rw [he, loopIso_natural, kanIso_apply, kanIso_apply, kanMap_comp _ _ _ _ b,
      kanMap_comp _ _ _ _ (c ▸ b)]
    exact kanMap_congr c _ _ _

/-! ### The comparison in dimension one -/

variable {N : Type} [DecidableEq N] {x : X}

/-- The class of a cube, as a one-dimensional sphere in the space of cubes of lower dimension. -/
noncomputable def arcClass (i : N) (p : GenLoop N X x) :
    KanPi (singVertex (constCube (N := { j // j ≠ i }) (x := x))) 0 :=
  KanPi.mk (arc (Z := cubeSpace { j // j ≠ i } X x) (GenLoop.toLoop i p))

theorem arcClass_trans (i : N) (p q : GenLoop N X x) :
    arcClass i (GenLoop.transAt i q p) = arcClass i p * arcClass i q := by
  refine Eq.symm (KanPi.isProd_iff.mp ?_)
  rw [← GenLoop.fromLoop_trans_toLoop, GenLoop.to_from]
  exact arc_trans _ _

variable (X x) in
/-- The comparison in dimension one. -/
noncomputable def arcHom (i : N) : letI : Nonempty N := ⟨i⟩
    HomotopyGroup N X x →* KanPi (singVertex (constCube (N := { j // j ≠ i }) (x := x))) 0 :=
  letI : Nonempty N := ⟨i⟩
  MonoidHom.mk' (Quotient.lift (arcClass i) fun p q h => mk_arc_eq (GenLoop.homotopicTo i h))
    fun a b => by
      induction a using Quotient.inductionOn with | _ p
      induction b using Quotient.inductionOn with | _ q
      have h : ((· * ·) : _ → _ → HomotopyGroup N X x) ⟦p⟧ ⟦q⟧ = ⟦GenLoop.transAt i q p⟧ :=
        HomotopyGroup.mul_spec
      exact (congrArg _ h).trans (arcClass_trans i p q)

theorem arcHom_bijective (i : N) : letI : Nonempty N := ⟨i⟩
    Function.Bijective (arcHom X x i) := by
  letI : Nonempty N := ⟨i⟩
  constructor
  · refine (injective_iff_map_eq_one _).mpr fun a ha => ?_
    induction a using Quotient.inductionOn with | _ p
    have h := homotopic_of_mk_arc (Z := cubeSpace { j // j ≠ i } X x) ha
    exact Quotient.sound (GenLoop.homotopicFrom i h)
  · intro b
    obtain ⟨b, rfl⟩ := KanPi.mk_surjective b
    obtain ⟨γ, rfl⟩ := arc_surjective b
    exact ⟨⟦GenLoop.fromLoop i γ⟧, congrArg (fun γ => KanPi.mk (arc γ)) (GenLoop.to_from i γ)⟩

theorem arcHom_naturality {Y : TopCat.{u}} (i : N) (f : X ⟶ Y) {y : Y} (h : f x = y) :
    letI : Nonempty N := ⟨i⟩
    ∀ a : HomotopyGroup N X x, arcHom Y y i (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) =
      kanMap (cubeMap _ f h) (cubeMap_const f h) 0 (arcHom X x i a) := by
  intro a
  induction a using Quotient.inductionOn with | _ p
  refine Eq.trans ?_ (kanMap_mk (cubeMap { j // j ≠ i } f h) (cubeMap_const f h)
    (arc (Z := cubeSpace { j // j ≠ i } X x) (GenLoop.toLoop i p))).symm
  refine congrArg KanPi.mk (Subtype.ext (sing_ext fun t => ?_))
  rfl

theorem exists_piIso (n : ℕ) : ∃ e : ∀ (X : TopCat.{u}) (x : X),
    HomotopyGroup.Pi (n + 1) X x ≃* KanPi (singVertex x) n,
    ∀ (X Y : TopCat.{u}) (f : X ⟶ Y) (x : X) (y : Y) (h : f x = y) (a : HomotopyGroup.Pi (n + 1) X x),
      e Y y (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) = kanMap f h n (e X x a) := by
  let i : Fin (n + 1) := 0
  have hM : Fintype.card { j // j ≠ i } = n := by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_fin]; rfl
  obtain ⟨e, he⟩ := exists_cubeIso.{u} n { j // j ≠ i } hM 0 n (zero_add n).symm
  refine ⟨fun X x => (MulEquiv.ofBijective (arcHom X x i) (arcHom_bijective i)).trans (e X x).symm,
    fun X Y f x y h a => ?_⟩
  refine (MulEquiv.symm_apply_eq _).mpr ?_
  rw [he]
  refine (arcHom_naturality i f h a).trans (congrArg _ ?_)
  exact ((e X x).apply_symm_apply _).symm

/-- **The homotopy groups by cubes are the homotopy groups of the singular simplicial set.** -/
noncomputable def piIso (n : ℕ) (X : TopCat.{u}) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* KanPi (singVertex x) n := (exists_piIso n).choose X x

theorem piIso_naturality {X Y : TopCat.{u}} (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    piIso n Y y (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) = kanMap f h n (piIso n X x a) :=
  (exists_piIso n).choose_spec X Y f x y h a

end TopCat
