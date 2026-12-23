import MathlibExt.PlusConstruction
import QOU.Transcendental.MathlibExt.RealizationFinite

/-!
# Homology of a double mapping cylinder

* `ChainComplex.quasiIso_of_relIso`: if a map of pairs is an isomorphism on relative homology, and
  the first inclusion is a quasi-isomorphism, so is the second.
* `TopCat.doubleCylinder.quasiIso_incl`: if `g : X ⟶ V` is an isomorphism on homology, so is the
  inclusion of `Y` in the double mapping cylinder of `f : X ⟶ Y` and `g`. For `V` a point, this says
  that the mapping cone of `f` has the homology of `Y` if `X` has the homology of a point.
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] {A B X Y : ChainComplex (ModuleCat.{u} k) ℕ}

theorem relIso_id (p : A ⟶ B) : RelIso (𝟙 A) (𝟙 B) p p (by simp) := by
  have a : IsZero (cokernel (𝟙 A)) := isZero_cokernel_of_epi _
  have b : IsZero (cokernel (𝟙 B)) := isZero_cokernel_of_epi _
  have : IsIso (cokernel.map (𝟙 A) (𝟙 B) p p (by simp)) := ⟨0, a.eq_of_src _ _, b.eq_of_src _ _⟩
  exact inferInstanceAs (QuasiIso (cokernel.map (𝟙 A) (𝟙 B) p p (by simp)))

/-- If a map of pairs is an isomorphism on relative homology, and the first inclusion is a
quasi-isomorphism, so is the second. -/
theorem quasiIso_of_relIso {i : A ⟶ X} {j : B ⟶ Y} [Mono i] [Mono j] {p : A ⟶ B} {q : X ⟶ Y}
    {w : i ≫ q = p ≫ j} (h : RelIso i j p q w) (hi : QuasiIso i) : QuasiIso j := by
  have a : RelIso (𝟙 A) i (𝟙 A) i (by simp) := RelIso.of_quasiIso _ inferInstance hi
  have b := (relIso_id p).of_comp_left (w' := show 𝟙 B ≫ j = 𝟙 B ≫ j from rfl) (a.comp h)
    (by rw [w])
  exact b.quasiIso inferInstance

end ChainComplex

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The cylinder in the mapping cone. -/
noncomputable def cyl : cylinder X ⟶ doubleCylinder f g := pushout.inl _ _

/-- The cone point, as a map. -/
noncomputable def inr : V ⟶ doubleCylinder f g := coprod.inr ≫ pushout.inr _ _

theorem cyl_zero : cylinderEnd X 0 ≫ cyl f g = f ≫ incl f g := by
  have := coprod.inl ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f g)
  simpa [cyl, incl] using this

theorem cyl_one : cylinderEnd X 1 ≫ cyl f g = g ≫ inr f g := by
  have := coprod.inr ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f g)
  simpa [cyl, inr] using this

variable {f g} in
theorem hom_ext {Z : TopCat.{u}} {a b : doubleCylinder f g ⟶ Z} (h₁ : cyl f g ≫ a = cyl f g ≫ b)
    (h₂ : incl f g ≫ a = incl f g ≫ b) (h₃ : inr f g ≫ a = inr f g ≫ b) : a = b := by
  refine pushout.hom_ext h₁ (coprod.hom_ext ?_ ?_)
  · simpa [incl] using h₂
  · simpa [inr] using h₃

/-- A map out of the mapping cone. -/
noncomputable def desc {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
    (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c) :
    doubleCylinder f g ⟶ Z :=
  pushout.desc a (coprod.desc b c) (by
    apply coprod.hom_ext
    · simpa using h₀
    · simpa using h₁)

section

variable {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
  (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c)

theorem cyl_desc : cyl f g ≫ desc f g a b c h₀ h₁ = a := pushout.inl_desc _ _ _

theorem incl_desc : incl f g ≫ desc f g a b c h₀ h₁ = b := by simp [incl, desc]

theorem inr_desc : inr f g ≫ desc f g a b c h₀ h₁ = c := by simp [inr, desc]

end

theorem cyl_zero_apply (x : X) : cyl f g (x, 0) = incl f g (f x) :=
  ConcreteCategory.congr_hom (cyl_zero f g) x

theorem cyl_one_apply (x : X) : cyl f g (x, 1) = inr f g (g x) :=
  ConcreteCategory.congr_hom (cyl_one f g) x

/-- A function out of the mapping cone. -/
noncomputable def descFun {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x)) : doubleCylinder f g → S :=
  desc f g (Z := TopCat.trivial.obj S) (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b)
    (SSet.toTrivial c) (by ext x; exact h₀ x) (by ext x; exact h₁ x)

section

variable {S : Type u} (a : X × I → S) (b : Y → S) (c : V → S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c (g x))

theorem descFun_cyl (z : X × I) : descFun f g a b c h₀ h₁ (cyl f g z) = a z :=
  ConcreteCategory.congr_hom (cyl_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) z

theorem descFun_incl (y : Y) : descFun f g a b c h₀ h₁ (incl f g y) = b y :=
  ConcreteCategory.congr_hom (incl_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) y

theorem descFun_inr (v : V) : descFun f g a b c h₀ h₁ (inr f g v) = c v :=
  ConcreteCategory.congr_hom (inr_desc f g (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial c) _ _) v

end

theorem exists_point (p : doubleCylinder f g) :
    (∃ z : X × I, cyl f g z = p) ∨ (∃ y, incl f g y = p) ∨ ∃ v, inr f g v = p := by
  let P (p : doubleCylinder f g) : ULift.{u} Prop :=
    ⟨(∃ z : X × I, cyl f g z = p) ∨ (∃ y, incl f g y = p) ∨ ∃ v, inr f g v = p⟩
  have h : SSet.toTrivial P = SSet.toTrivial fun _ => ⟨True⟩ := by
    apply hom_ext
    · ext z; exact congrArg ULift.up (eq_true (Or.inl ⟨z, rfl⟩))
    · ext y; exact congrArg ULift.up (eq_true (Or.inr (Or.inl ⟨y, rfl⟩)))
    · ext v; exact congrArg ULift.up (eq_true (Or.inr (Or.inr ⟨v, rfl⟩)))
  exact of_eq_true (congrArg ULift.down (ConcreteCategory.congr_hom h p))

theorem isOpen_iff (U : Set (doubleCylinder f g)) :
    IsOpen U ↔ IsOpen (cyl f g ⁻¹' U) ∧ IsOpen (incl f g ⁻¹' U) ∧ IsOpen (inr f g ⁻¹' U) := by
  refine ⟨fun h => ⟨h.preimage (cyl f g).hom.continuous, h.preimage (incl f g).hom.continuous,
    h.preimage (inr f g).hom.continuous⟩, fun ⟨h₁, h₂, h₃⟩ => ?_⟩
  let q : doubleCylinder f g ⟶ of (ULift.{u} Prop) :=
    desc f g
      (ofHom ⟨fun z => ⟨cyl f g z ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₁)⟩)
      (ofHom ⟨fun y => ⟨incl f g y ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₂)⟩)
      (ofHom ⟨fun v => ⟨inr f g v ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₃)⟩)
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_zero_apply f g x)))
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_one_apply f g x)))
  have e (p : doubleCylinder f g) : (q p).down = (p ∈ U) := by
    rcases exists_point f g p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f g ..) z)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f g ..) y)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (inr_desc f g ..) v)
  exact isOpen_iff_continuous_mem.mpr
    ((continuous_uliftDown.comp q.hom.continuous).congr fun p => e p)

theorem isClosed_iff (C : Set (doubleCylinder f g)) : IsClosed C ↔
    IsClosed (cyl f g ⁻¹' C) ∧ IsClosed (incl f g ⁻¹' C) ∧ IsClosed (inr f g ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, Set.preimage_compl]

/-! ### The points of the double mapping cylinder -/

/-- The end of the cylinder that a point belongs to. -/
noncomputable def toEnds : doubleCylinder f g → Option (Y ⊕ V) :=
  descFun f g (fun z => if z.2 = 0 then some (Sum.inl (f z.1)) else
    if z.2 = 1 then some (Sum.inr (g z.1)) else none) (fun y => some (Sum.inl y))
    (fun v => some (Sum.inr v)) (by simp) (by simp)

theorem toEnds_cyl (z : X × I) : toEnds f g (cyl f g z) = if z.2 = 0 then some (Sum.inl (f z.1)) else
    if z.2 = 1 then some (Sum.inr (g z.1)) else none := descFun_cyl f g ..

theorem toEnds_incl (y : Y) : toEnds f g (incl f g y) = some (Sum.inl y) := descFun_incl f g ..

theorem toEnds_inr (v : V) : toEnds f g (inr f g v) = some (Sum.inr v) := descFun_inr f g ..

theorem incl_injective : Function.Injective (incl f g) := fun y y' h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_incl, toEnds_incl] at this
  exact Sum.inl.inj (Option.some.inj this)

theorem inr_injective : Function.Injective (inr f g) := fun y y' h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_inr, toEnds_inr] at this
  exact Sum.inr.inj (Option.some.inj this)

theorem incl_ne_inr (y : Y) (v : V) : incl f g y ≠ inr f g v := fun h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_incl, toEnds_inr] at this
  exact Sum.inl_ne_inr (Option.some.inj this)

theorem cyl_eq_incl {x : X} {t : I} {y : Y} (h : cyl f g (x, t) = incl f g y) :
    t = 0 ∧ f x = y := by
  have e := congrArg (toEnds f g) h
  rw [toEnds_cyl, toEnds_incl] at e
  split_ifs at e with h₀ h₁
  · exact ⟨h₀, Sum.inl.inj (Option.some.inj e)⟩
  · exact absurd (Option.some.inj e) Sum.inr_ne_inl

theorem cyl_eq_inr {x : X} {t : I} {v : V} (h : cyl f g (x, t) = inr f g v) :
    t = 1 ∧ g x = v := by
  have e := congrArg (toEnds f g) h
  rw [toEnds_cyl, toEnds_inr] at e
  split_ifs at e with h₀ h₁
  · exact absurd (Option.some.inj e) Sum.inl_ne_inr
  · exact ⟨h₁, Sum.inr.inj (Option.some.inj e)⟩

theorem cyl_injOn {z z' : X × I} (h₀ : z.2 ≠ 0) (h₁ : z.2 ≠ 1) (h : cyl f g z' = cyl f g z) :
    z' = z := by
  let G := descFun f g (S := Option (X × I))
    (fun z => if z.2 = 0 ∨ z.2 = 1 then none else some z)
    (fun _ => none) (fun _ => none) (by simp) (by simp)
  have e : (if z'.2 = 0 ∨ z'.2 = 1 then none else some z') = if z.2 = 0 ∨ z.2 = 1 then none else
    some z := ((descFun_cyl f g ..).symm.trans (congrArg G h)).trans (descFun_cyl f g ..)
  rw [if_neg (not_or.mpr ⟨h₀, h₁⟩)] at e
  split_ifs at e
  exact Option.some.inj e

theorem isClosedEmbedding_incl : IsClosedEmbedding (incl f g) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (incl f g).hom.continuous
    (incl_injective f g) fun C hC => ?_
  rw [isClosed_iff, Set.preimage_image_eq _ (incl_injective f g)]
  refine ⟨?_, hC, ?_⟩
  · have : cyl f g ⁻¹' (incl f g '' C) =
        {z : X × I | z.2 = 0} ∩ (fun z : X × I => f z.1) ⁻¹' C := by
      ext ⟨x, t⟩
      constructor
      · rintro ⟨y, hy, e⟩
        obtain ⟨h, rfl⟩ := cyl_eq_incl f g e.symm
        exact ⟨h, hy⟩
      · rintro ⟨h, hy⟩
        obtain rfl : t = 0 := h
        exact ⟨_, hy, (cyl_zero_apply f g x).symm⟩
    rw [this]
    exact (isClosed_eq continuous_snd continuous_const).inter
      (hC.preimage (f.hom.continuous.comp continuous_fst))
  · convert isClosed_empty
    exact Set.eq_empty_of_forall_notMem fun v ⟨y, _, e⟩ => incl_ne_inr f g y v e

theorem isClosedEmbedding_inr : IsClosedEmbedding (inr f g) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (inr f g).hom.continuous
    (inr_injective f g) fun C hC => ?_
  rw [isClosed_iff, Set.preimage_image_eq _ (inr_injective f g)]
  refine ⟨?_, ?_, hC⟩
  · have : cyl f g ⁻¹' (inr f g '' C) =
        {z : X × I | z.2 = 1} ∩ (fun z : X × I => g z.1) ⁻¹' C := by
      ext ⟨x, t⟩
      constructor
      · rintro ⟨y, hy, e⟩
        obtain ⟨h, rfl⟩ := cyl_eq_inr f g e.symm
        exact ⟨h, hy⟩
      · rintro ⟨h, hy⟩
        obtain rfl : t = 1 := h
        exact ⟨_, hy, (cyl_one_apply f g x).symm⟩
    rw [this]
    exact (isClosed_eq continuous_snd continuous_const).inter
      (hC.preimage (g.hom.continuous.comp continuous_fst))
  · convert isClosed_empty
    exact Set.eq_empty_of_forall_notMem fun y ⟨v, _, e⟩ => incl_ne_inr f g y v e.symm

theorem isOpen_image_cyl {W : Set (X × I)} (hW : IsOpen W) (h : ∀ z ∈ W, z.2 ≠ 0 ∧ z.2 ≠ 1) :
    IsOpen (cyl f g '' W) := by
  rw [isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · convert hW
    ext z
    constructor
    · rintro ⟨w, hw, e⟩
      rwa [cyl_injOn f g (h w hw).1 (h w hw).2 e.symm]
    · exact fun hz => ⟨z, hz, rfl⟩
  · convert isOpen_empty
    refine Set.eq_empty_of_forall_notMem fun y => ?_
    rintro ⟨⟨x, t⟩, hw, e⟩
    exact (h _ hw).1 (cyl_eq_incl f g e).1
  · convert isOpen_empty
    refine Set.eq_empty_of_forall_notMem fun v => ?_
    rintro ⟨⟨x, t⟩, hw, e⟩
    exact (h _ hw).2 (cyl_eq_inr f g e).1

/-- The height. -/
noncomputable def height : C(doubleCylinder f g, I) :=
  ⟨fun p => (desc f g (Z := of (ULift.{u} I)) (ofHom ⟨fun z => ⟨z.2⟩, by fun_prop⟩)
    (ofHom (ContinuousMap.const _ ⟨0⟩)) (ofHom (ContinuousMap.const _ ⟨1⟩)) rfl rfl p).down,
    continuous_uliftDown.comp (Hom.hom _).continuous⟩

theorem height_cyl (z : X × I) : height f g (cyl f g z) = z.2 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f g (Z := of (ULift.{u} I)) ..) z)

theorem height_incl (y : Y) : height f g (incl f g y) = 0 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f g (Z := of (ULift.{u} I)) ..) y)

theorem height_inr (v : V) : height f g (inr f g v) = 1 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (inr_desc f g (Z := of (ULift.{u} I)) ..) v)

/-- A homotopy of the interval that fixes the ends moves the mapping cone. -/
noncomputable def slide (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1) :
    doubleCylinder f g ⟶ of C(I, doubleCylinder f g) :=
  desc f g (ofHom (ContinuousMap.curry
      ⟨fun w : (X × I) × I => cyl f g (w.1.1, ρ (w.2, w.1.2)), (cyl f g).hom.continuous.comp
        (by fun_prop : Continuous fun w : (X × I) × I => (w.1.1, ρ (w.2, w.1.2)))⟩))
    (ofHom ⟨fun y => ContinuousMap.const _ (incl f g y),
      ContinuousMap.continuous_const'.comp (incl f g).hom.continuous⟩)
    (ofHom ⟨fun v => ContinuousMap.const _ (inr f g v),
      ContinuousMap.continuous_const'.comp (inr f g).hom.continuous⟩)
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f g (x, t)) (h₀ s)).trans (cyl_zero_apply f g x))
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f g (x, t)) (h₁ s)).trans (cyl_one_apply f g x))

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

/-- The point `p` at time `s`. -/
noncomputable def slideAt (s : I) (p : doubleCylinder f g) : doubleCylinder f g :=
  let c : C(I, doubleCylinder f g) := slide f g ρ h₀ h₁ p
  c s

theorem slide_cyl (x : X) (t s : I) :
    slideAt f g ρ h₀ h₁ s (cyl f g (x, t)) = cyl f g (x, ρ (s, t)) :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (cyl_desc f g (Z := of C(I, doubleCylinder f g)) ..) (x, t)) s

theorem slide_incl (y : Y) (s : I) :
    slideAt f g ρ h₀ h₁ s (incl f g y) = incl f g y :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (incl_desc f g (Z := of C(I, doubleCylinder f g)) ..) y) s

theorem slide_inr (v : V) (s : I) :
    slideAt f g ρ h₀ h₁ s (inr f g v) = inr f g v :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (inr_desc f g (Z := of C(I, doubleCylinder f g)) ..) v) s

theorem continuous_slide : Continuous fun w : I × doubleCylinder f g =>
    slideAt f g ρ h₀ h₁ w.1 w.2 :=
  (continuous_eval (X := I) (Y := doubleCylinder f g)).comp
    (((slide f g ρ h₀ h₁).hom.continuous.comp continuous_snd).prodMk continuous_fst)

theorem height_slide (p : doubleCylinder f g) (s : I) :
    height f g (slideAt f g ρ h₀ h₁ s p) = ρ (s, height f g p) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [slide_cyl, height_cyl, height_cyl]
  · rw [slide_incl, height_incl, h₀]
  · rw [slide_inr, height_inr, h₁]

theorem slide_zero (h : ∀ t, ρ (0, t) = t) (p : doubleCylinder f g) :
    slideAt f g ρ h₀ h₁ 0 p = p := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [slide_cyl, h]
  · rw [slide_incl]
  · rw [slide_inr]

end

/-! ### The two open sets -/

variable {f g} in
theorem mem_range_incl {p : doubleCylinder f g} (h : height f g p = 0) : p ∈ Set.range (incl f g) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [height_cyl] at h
    obtain rfl : t = 0 := h
    exact ⟨f x, (cyl_zero_apply f g x).symm⟩
  · exact ⟨y, rfl⟩
  · rw [height_inr] at h; exact absurd h one_ne_zero

variable {f g} in
theorem mem_range_inr {p : doubleCylinder f g} (h : height f g p = 1) : p ∈ Set.range (inr f g) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [height_cyl] at h
    obtain rfl : t = 1 := h
    exact ⟨g x, (cyl_one_apply f g x).symm⟩
  · rw [height_incl] at h; exact absurd h zero_ne_one
  · exact ⟨v, rfl⟩

/-- The projection of the real line to the interval. -/
noncomputable def clamp : C(ℝ, I) := ⟨Set.projIcc 0 1 zero_le_one, continuous_projIcc⟩

theorem clamp_coe (t : I) : clamp t = t := Set.projIcc_val (zero_le_one' ℝ) t

theorem clamp_of_le {r : ℝ} (h : r ≤ 0) : clamp r = 0 := Set.projIcc_of_le_left (zero_le_one' ℝ) h

theorem clamp_of_ge {r : ℝ} (h : 1 ≤ r) : clamp r = 1 := Set.projIcc_of_right_le (zero_le_one' ℝ) h

theorem coe_clamp (r : ℝ) : (clamp r : ℝ) = max 0 (min 1 r) := Set.coe_projIcc 0 1 (zero_le_one' ℝ) r

/-- Pushes the lower part of the interval to `0`. -/
noncomputable def down : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 + 2 * (w.1 : ℝ)) * w.2 - 2 * w.1, by fun_prop⟩

/-- Pushes the upper part of the interval to `1`. -/
noncomputable def up : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 + 2 * (w.1 : ℝ)) * w.2, by fun_prop⟩

/-- Pushes the middle part of the interval to `1 / 2`. -/
noncomputable def mid : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 - (w.1 : ℝ)) * w.2 +
    w.1 * (min (3 * (w.2 : ℝ)) (1 / 2) + max 0 (3 * (w.2 : ℝ) - 5 / 2)), by fun_prop⟩

theorem down_apply (s t : I) : down (s, t) = clamp ((1 + 2 * (s : ℝ)) * t - 2 * s) := rfl

theorem up_apply (s t : I) : up (s, t) = clamp ((1 + 2 * (s : ℝ)) * t) := rfl

theorem mid_apply (s t : I) : mid (s, t) = clamp ((1 - (s : ℝ)) * t +
    s * (min (3 * (t : ℝ)) (1 / 2) + max 0 (3 * (t : ℝ) - 5 / 2))) := rfl

theorem down_zero_right (s : I) : down (s, 0) = 0 :=
  clamp_of_le (by have := s.2.1; simp; linarith)

theorem down_one_right (s : I) : down (s, 1) = 1 := clamp_of_ge (by simp)

theorem down_zero_left (t : I) : down (0, t) = t := by rw [down_apply]; simp [clamp_coe]

theorem up_zero_right (s : I) : up (s, 0) = 0 := clamp_of_le (by simp)

theorem up_one_right (s : I) : up (s, 1) = 1 := clamp_of_ge (by have := s.2.1; simp; linarith)

theorem up_zero_left (t : I) : up (0, t) = t := by rw [up_apply]; simp [clamp_coe]

theorem mid_zero_right (s : I) : mid (s, 0) = 0 := by
  rw [mid_apply]; exact clamp_of_le (by norm_num)

theorem mid_one_right (s : I) : mid (s, 1) = 1 := by
  rw [mid_apply]; exact clamp_of_ge (by norm_num)

theorem mid_zero_left (t : I) : mid (0, t) = t := by rw [mid_apply]; simp [clamp_coe]

theorem down_le (s t : I) : down (s, t) ≤ t := by
  rw [← Subtype.coe_le_coe, down_apply, coe_clamp]
  have hs := s.2.1
  have ht := t.2.2
  refine max_le t.2.1 ((min_le_right _ _).trans ?_)
  nlinarith

theorem le_up (s t : I) : t ≤ up (s, t) := by
  rw [← Subtype.coe_le_coe, up_apply, coe_clamp]
  have hs := s.2.1
  have ht := t.2.1
  refine le_max_of_le_right (le_min t.2.2 ?_)
  nlinarith

theorem down_one_left {t : I} (h : (t : ℝ) < 2 / 3) : down (1, t) = 0 :=
  clamp_of_le (by simp; linarith)

theorem up_one_left {t : I} (h : 1 / 3 < (t : ℝ)) : up (1, t) = 1 :=
  clamp_of_ge (by simp; linarith)

/-- The middle of the interval. -/
noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

theorem mid_coe (s : I) {t : I} (h : 1 / 3 < (t : ℝ)) (h' : (t : ℝ) < 2 / 3) :
    (mid (s, t) : ℝ) = (1 - (s : ℝ)) * t + s * (1 / 2) := by
  have hs := s.2.1
  have hs' := s.2.2
  rw [mid_apply, coe_clamp, min_eq_right (by linarith : (1 / 2 : ℝ) ≤ 3 * t),
    max_eq_left (by linarith : 3 * (t : ℝ) - 5 / 2 ≤ 0), add_zero, min_eq_right, max_eq_right]
  · nlinarith
  · nlinarith

theorem mid_one_left {t : I} (h : 1 / 3 < (t : ℝ)) (h' : (t : ℝ) < 2 / 3) : mid (1, t) = half :=
  Subtype.ext (by rw [mid_coe 1 h h']; simp [half])

/-- The part near `Y`. -/
def lower : Set (doubleCylinder f g) := {p | (height f g p : ℝ) < 2 / 3}

/-- The part near the cone point. -/
def upper : Set (doubleCylinder f g) := {p | 1 / 3 < (height f g p : ℝ)}

theorem isOpen_lower : IsOpen (lower f g) :=
  isOpen_lt (continuous_subtype_val.comp (height f g).continuous) continuous_const

theorem isOpen_upper : IsOpen (upper f g) :=
  isOpen_lt continuous_const (continuous_subtype_val.comp (height f g).continuous)

theorem lower_union_upper : lower f g ∪ upper f g = Set.univ := by
  refine Set.eq_univ_of_forall fun p => ?_
  rcases lt_or_ge (height f g p : ℝ) (2 / 3) with h | h
  · exact Or.inl h
  · exact Or.inr (show (1 / 3 : ℝ) < _ by linarith)

variable (k : Type u) [Ring k]

/-- `Y` in the lower part. -/
noncomputable def toLower : Y ⟶ of (lower f g) :=
  ofHom ⟨fun y => ⟨incl f g y, show (height f g (incl f g y) : ℝ) < 2 / 3 by
    rw [height_incl]; norm_num⟩, (incl f g).hom.continuous.subtype_mk _⟩

theorem quasiIso_toLower : QuasiIso ((chains k).map (toLower f g)) := by
  let H := slideAt f g down down_zero_right down_one_right
  have hr (p : lower f g) : H 1 p ∈ Set.range (incl f g) :=
    mem_range_incl ((height_slide f g _ _ _ _ _).trans (down_one_left p.2))
  choose r hr using hr
  have cH := continuous_slide f g down down_zero_right down_one_right
  let R : of (lower f g) ⟶ Y := ofHom ⟨r, (isClosedEmbedding_incl f g).isInducing.continuous_iff.mpr
    ((cH.comp (continuous_const.prodMk continuous_subtype_val)).congr fun p => (hr p).symm)⟩
  have e : toLower f g ≫ R = 𝟙 Y := TopCat.hom_ext (ContinuousMap.ext fun y =>
    incl_injective f g ((hr _).trans (slide_incl f g _ _ _ y 1)))
  refine quasiIso_chains_of_homotopic (toLower f g) R (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_le_of_lt (Subtype.coe_le_coe.mpr
        ((height_slide f g _ _ _ _ _).trans_le (down_le _ _))) w.2.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ down_zero_left p.1)
      map_one_left := fun p => Subtype.ext (hr p).symm }⟩)

/-- `V` in the upper part. -/
noncomputable def toUpper : V ⟶ of (upper f g) :=
  ofHom ⟨fun v => ⟨inr f g v, show (1 / 3 : ℝ) < height f g (inr f g v) by
    rw [height_inr]; norm_num⟩, (inr f g).hom.continuous.subtype_mk _⟩

theorem quasiIso_toUpper : QuasiIso ((chains k).map (toUpper f g)) := by
  let H := slideAt f g up up_zero_right up_one_right
  have hr (p : upper f g) : H 1 p ∈ Set.range (inr f g) :=
    mem_range_inr ((height_slide f g _ _ _ _ _).trans (up_one_left p.2))
  choose r hr using hr
  have cH := continuous_slide f g up up_zero_right up_one_right
  let R : of (upper f g) ⟶ V := ofHom ⟨r, (isClosedEmbedding_inr f g).isInducing.continuous_iff.mpr
    ((cH.comp (continuous_const.prodMk continuous_subtype_val)).congr fun p => (hr p).symm)⟩
  have e : toUpper f g ≫ R = 𝟙 V := TopCat.hom_ext (ContinuousMap.ext fun v =>
    inr_injective f g ((hr _).trans (slide_inr f g _ _ _ v 1)))
  refine quasiIso_chains_of_homotopic (toUpper f g) R (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_lt_of_le w.2.2 (Subtype.coe_le_coe.mpr
        ((le_up _ _).trans_eq (height_slide f g _ _ _ _ _).symm))⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ up_zero_left p.1)
      map_one_left := fun p => Subtype.ext (hr p).symm }⟩)

theorem half_mem (x : X) : cyl f g (x, half) ∈ lower f g ∩ upper f g := by
  have h : (height f g (cyl f g (x, half)) : ℝ) = 1 / 2 := congrArg Subtype.val (height_cyl f g _)
  exact ⟨show (height f g _ : ℝ) < 2 / 3 by rw [h]; norm_num,
    show (1 / 3 : ℝ) < height f g _ by rw [h]; norm_num⟩

/-- `X` in the intersection, at height `1 / 2`. -/
noncomputable def toMiddle : X ⟶ of (lower f g ∩ upper f g : Set (doubleCylinder f g)) :=
  ofHom ⟨fun x => ⟨cyl f g (x, half), half_mem f g x⟩,
    ((cyl f g).hom.continuous.comp (by fun_prop : Continuous fun x : X => (x, half))).subtype_mk _⟩

theorem quasiIso_toMiddle : QuasiIso ((chains k).map (toMiddle f g)) := by
  let H := slideAt f g mid mid_zero_right mid_one_right
  have cH := continuous_slide f g mid mid_zero_right mid_one_right
  have ex (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) : ∃ z : X × I, cyl f g z = p := by
    obtain ⟨p, h, h'⟩ := p
    rcases exists_point f g p with hz | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact hz
    · change (1 / 3 : ℝ) < height f g (incl f g y) at h'
      rw [height_incl] at h'; norm_num at h'
    · change (height f g (inr f g v) : ℝ) < 2 / 3 at h
      rw [height_inr] at h; norm_num at h
  choose c hc using ex
  have hl (p) : ((c p).2 : ℝ) < 2 / 3 := by
    have := p.2.1
    rw [← hc p] at this
    change (height f g (cyl f g (c p)) : ℝ) < 2 / 3 at this
    rwa [height_cyl] at this
  have hu (p) : 1 / 3 < ((c p).2 : ℝ) := by
    have := p.2.2
    rw [← hc p] at this
    change (1 / 3 : ℝ) < height f g (cyl f g (c p)) at this
    rwa [height_cyl] at this
  let J : Set (X × I) := {z | 1 / 3 < (z.2 : ℝ) ∧ (z.2 : ℝ) < 2 / 3}
  have cJ : Continuous fun z : X × I => (z.2 : ℝ) := continuous_subtype_val.comp continuous_snd
  have hJ : IsOpen J := (isOpen_lt continuous_const cJ).inter (isOpen_lt cJ continuous_const)
  have ne (z) (hz : z ∈ J) : z.2 ≠ 0 ∧ z.2 ≠ 1 := by
    constructor
    · intro h; have := hz.1; rw [h] at this; norm_num at this
    · intro h; have := hz.2; rw [h] at this; norm_num at this
  have gJ (p) : c p ∈ J := ⟨hu p, hl p⟩
  have cg : Continuous fun p => (c p).1 := by
    refine continuous_def.mpr fun O hO => ?_
    have : (fun p => (c p).1) ⁻¹' O =
        Subtype.val ⁻¹' (cyl f g '' ((fun z : X × I => z.1) ⁻¹' O ∩ J)) := by
      ext p
      constructor
      · exact fun hp => ⟨c p, ⟨hp, gJ p⟩, hc p⟩
      · rintro ⟨z, ⟨hz, hz'⟩, e⟩
        obtain rfl := cyl_injOn f g (ne z hz').1 (ne z hz').2 ((hc p).trans e.symm)
        exact hz
    rw [this]
    exact (isOpen_image_cyl f g ((hO.preimage continuous_fst).inter hJ)
      fun z hz => ne z hz.2).preimage continuous_subtype_val
  let G : of (lower f g ∩ upper f g : Set (doubleCylinder f g)) ⟶ X := ofHom ⟨fun p => (c p).1, cg⟩
  have e : toMiddle f g ≫ G = 𝟙 X := TopCat.hom_ext (ContinuousMap.ext fun x =>
    (congrArg Prod.fst (cyl_injOn f g (ne _ (gJ (toMiddle f g x))).1 (ne _ (gJ _)).2
      (hc (toMiddle f g x)).symm)).symm)
  have hH (s : I) (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) :
      (height f g (H s p) : ℝ) = (1 - (s : ℝ)) * height f g p + s * (1 / 2) :=
    (congrArg Subtype.val (height_slide f g _ _ _ _ _)).trans (mid_coe s p.2.2 p.2.1)
  have hM (s : I) (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) :
      H s p ∈ lower f g ∩ upper f g := by
    have h₁ := s.2.1
    have h₂ := s.2.2
    have h₃ : (height f g p : ℝ) < 2 / 3 := p.2.1
    have h₄ : 1 / 3 < (height f g p : ℝ) := p.2.2
    constructor
    · change (height f g (H s p) : ℝ) < 2 / 3
      rw [hH]; nlinarith
    · change (1 / 3 : ℝ) < height f g (H s p)
      rw [hH]; nlinarith
  refine quasiIso_chains_of_homotopic (toMiddle f g) G (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, hM w.1 w.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk fun w => hM w.1 w.2
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ mid_zero_left p.1)
      map_one_left := fun p => Subtype.ext (by
        change H 1 p.1 = cyl f g ((c p).1, half)
        rw [← mid_one_left (hu p) (hl p), ← slide_cyl f g mid mid_zero_right mid_one_right]
        exact congrArg (H 1) (hc p).symm) }⟩)

/-- **If `g : X ⟶ V` is an isomorphism on homology, so is the inclusion of `Y` in the double mapping
cylinder of `f : X ⟶ Y` and `g`.** -/
theorem quasiIso_incl (hg : QuasiIso ((chains k).map g)) : QuasiIso ((chains k).map (incl f g)) := by
  let i := subMap (Set.inter_subset_right : lower f g ∩ upper f g ⊆ upper f g)
  have a := quasiIso_toMiddle f g k
  have b := quasiIso_toUpper f g k
  have h2 : (toMiddle f g ≫ i).hom.Homotopic (g ≫ toUpper f g).hom := by
    let c : C(I × X, upper f g) := ⟨fun w => ⟨cyl f g (w.2, up (w.1, half)),
        lt_of_lt_of_le (show (1 / 3 : ℝ) < half by norm_num [half]) (Subtype.coe_le_coe.mpr
          ((le_up _ _).trans_eq (height_cyl f g (w.2, up (w.1, half))).symm))⟩,
      ((cyl f g).hom.continuous.comp (by fun_prop : Continuous fun w : I × X =>
        (w.2, up (w.1, half)))).subtype_mk _⟩
    refine ⟨{ c with
      map_zero_left := fun x => Subtype.ext (congrArg (fun t => cyl f g (x, t)) (up_zero_left half))
      map_one_left := fun x => Subtype.ext ((congrArg (fun t => cyl f g (x, t))
        (up_one_left (by norm_num [half]))).trans (cyl_one_apply f g x)) }⟩
  have c : QuasiIso ((chains k).map i) := by
    have h : QuasiIso ((chains k).map (toMiddle f g) ≫ (chains k).map i) := by
      have h : QuasiIso ((chains k).map (g ≫ toUpper f g)) := by
        rw [Functor.map_comp]; infer_instance
      rw [quasiIso_iff] at h ⊢
      intro n
      have h := h n
      rw [quasiIsoAt_iff_isIso_homologyMap] at h ⊢
      rw [← Functor.map_comp, homologyMap_eq_of_homotopic h2]
      exact h
    exact quasiIso_of_comp_left ((chains k).map (toMiddle f g)) _ (hφφ' := h)
  have := mono_chains (k := k) i (Set.inclusion_injective Set.inter_subset_right)
  have := mono_chains (k := k) (subι (lower f g)) Subtype.val_injective
  have d := quasiIso_of_relIso (relIso_excision (k := k) (lower f g) (upper f g) (by
    rw [(isOpen_lower f g).interior_eq, (isOpen_upper f g).interior_eq, lower_union_upper])) c
  have := quasiIso_toLower f g k
  have e : (chains k).map (incl f g) =
      (chains k).map (toLower f g) ≫ (chains k).map (subι (lower f g)) := by
    rw [← Functor.map_comp]; rfl
  rw [e]
  infer_instance

end TopCat.doubleCylinder
