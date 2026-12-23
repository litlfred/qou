import MathlibExt.PlusConstruction
import MathlibExt.RealizationFinite

/-!
# Homology of a mapping cone of an acyclic space

* `ChainComplex.quasiIso_of_relIso`: if a map of pairs is an isomorphism on relative homology, and
  the first inclusion is a quasi-isomorphism, so is the second.
* `TopCat.mappingCone.quasiIso_incl`: if `X` has the homology of a point, then `Y` and the mapping
  cone of `f : X ⟶ Y` have the same homology.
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

namespace TopCat.mappingCone

variable {X Y : TopCat.{u}} (f : X ⟶ Y)

/-- The cylinder in the mapping cone. -/
noncomputable def cyl : cylinder X ⟶ mappingCone f := pushout.inl _ _

/-- The cone point, as a map. -/
noncomputable def apex : ⊤_ TopCat.{u} ⟶ mappingCone f := coprod.inr ≫ pushout.inr _ _

theorem cyl_zero : cylinderEnd X 0 ≫ cyl f = f ≫ incl f := by
  have := coprod.inl ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f (terminal.from X))
  simpa [cyl, incl] using this

theorem cyl_one : cylinderEnd X 1 ≫ cyl f = terminal.from X ≫ apex f := by
  have := coprod.inr ≫= pushout.condition (f := coprod.desc (cylinderEnd X 0) (cylinderEnd X 1))
    (g := coprod.map f (terminal.from X))
  simpa [cyl, apex] using this

variable {f} in
theorem hom_ext {Z : TopCat.{u}} {a b : mappingCone f ⟶ Z} (h₁ : cyl f ≫ a = cyl f ≫ b)
    (h₂ : incl f ≫ a = incl f ≫ b) (h₃ : apex f ≫ a = apex f ≫ b) : a = b := by
  refine pushout.hom_ext h₁ (coprod.hom_ext ?_ ?_)
  · simpa [incl] using h₂
  · simpa [apex] using h₃

/-- A map out of the mapping cone. -/
noncomputable def desc {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : ⊤_ TopCat.{u} ⟶ Z)
    (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = terminal.from X ≫ c) :
    mappingCone f ⟶ Z :=
  pushout.desc a (coprod.desc b c) (by
    apply coprod.hom_ext
    · simpa using h₀
    · simpa using h₁)

section

variable {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : ⊤_ TopCat.{u} ⟶ Z)
  (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = terminal.from X ≫ c)

theorem cyl_desc : cyl f ≫ desc f a b c h₀ h₁ = a := pushout.inl_desc _ _ _

theorem incl_desc : incl f ≫ desc f a b c h₀ h₁ = b := by simp [incl, desc]

theorem apex_desc : apex f ≫ desc f a b c h₀ h₁ = c := by simp [apex, desc]

end

/-- The cone point. -/
noncomputable def pt : mappingCone f := apex f (terminalIsoPUnit.inv PUnit.unit)

theorem apex_apply (x : (⊤_ TopCat.{u} : TopCat.{u})) : apex f x = pt f := by
  refine congrArg (apex f) ?_
  exact (homeoOfIso terminalIsoPUnit).injective rfl

theorem cyl_zero_apply (x : X) : cyl f (x, 0) = incl f (f x) :=
  ConcreteCategory.congr_hom (cyl_zero f) x

theorem cyl_one_apply (x : X) : cyl f (x, 1) = pt f :=
  (ConcreteCategory.congr_hom (cyl_one f) x).trans (apex_apply f _)

/-- A function out of the mapping cone. -/
noncomputable def descFun {S : Type u} (a : X × I → S) (b : Y → S) (c : S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c) : mappingCone f → S :=
  desc f (Z := TopCat.trivial.obj S) (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b)
    (SSet.toTrivial fun _ => c) (by ext x; exact h₀ x) (by ext x; exact h₁ x)

section

variable {S : Type u} (a : X × I → S) (b : Y → S) (c : S)
    (h₀ : ∀ x, a (x, 0) = b (f x)) (h₁ : ∀ x, a (x, 1) = c)

theorem descFun_cyl (z : X × I) : descFun f a b c h₀ h₁ (cyl f z) = a z :=
  ConcreteCategory.congr_hom (cyl_desc f (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial fun _ => c) _ _) z

theorem descFun_incl (y : Y) : descFun f a b c h₀ h₁ (incl f y) = b y :=
  ConcreteCategory.congr_hom (incl_desc f (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial fun _ => c) _ _) y

theorem descFun_pt : descFun f a b c h₀ h₁ (pt f) = c :=
  ConcreteCategory.congr_hom (apex_desc f (Z := TopCat.trivial.obj S)
    (SSet.toTrivial (X := cylinder X) a) (SSet.toTrivial b) (SSet.toTrivial fun _ => c) _ _) _

end

theorem exists_point (p : mappingCone f) :
    (∃ z : X × I, cyl f z = p) ∨ (∃ y, incl f y = p) ∨ p = pt f := by
  let P (p : mappingCone f) : ULift.{u} Prop :=
    ⟨(∃ z : X × I, cyl f z = p) ∨ (∃ y, incl f y = p) ∨ p = pt f⟩
  have h : SSet.toTrivial P = SSet.toTrivial fun _ => ⟨True⟩ := by
    apply hom_ext
    · ext z; exact congrArg ULift.up (eq_true (Or.inl ⟨z, rfl⟩))
    · ext y; exact congrArg ULift.up (eq_true (Or.inr (Or.inl ⟨y, rfl⟩)))
    · ext x; exact congrArg ULift.up (eq_true (Or.inr (Or.inr (apex_apply f x))))
  exact of_eq_true (congrArg ULift.down (ConcreteCategory.congr_hom h p))

theorem isOpen_iff (U : Set (mappingCone f)) :
    IsOpen U ↔ IsOpen (cyl f ⁻¹' U) ∧ IsOpen (incl f ⁻¹' U) := by
  refine ⟨fun h => ⟨h.preimage (cyl f).hom.continuous, h.preimage (incl f).hom.continuous⟩,
    fun ⟨h₁, h₂⟩ => ?_⟩
  let g : mappingCone f ⟶ of (ULift.{u} Prop) :=
    desc f (ofHom ⟨fun z => ⟨cyl f z ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₁)⟩)
      (ofHom ⟨fun y => ⟨incl f y ∈ U⟩, continuous_uliftUp.comp (isOpen_iff_continuous_mem.mp h₂)⟩)
      (ofHom (ContinuousMap.const _ ⟨pt f ∈ U⟩))
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_zero_apply f x)))
      (TopCat.hom_ext (ContinuousMap.ext fun x =>
        congrArg (fun z => ULift.up (z ∈ U)) (cyl_one_apply f x)))
  have hg : (ofHom ⟨fun p => g p, g.hom.continuous⟩ : mappingCone f ⟶ _) = g := rfl
  have e (p : mappingCone f) : (g p).down = (p ∈ U) := by
    rcases exists_point f p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | rfl
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f ..) z)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f ..) y)
    · exact congrArg ULift.down (ConcreteCategory.congr_hom (apex_desc f ..) _)
  exact isOpen_iff_continuous_mem.mpr
    ((continuous_uliftDown.comp g.hom.continuous).congr fun p => e p)

theorem isClosed_iff (C : Set (mappingCone f)) :
    IsClosed C ↔ IsClosed (cyl f ⁻¹' C) ∧ IsClosed (incl f ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, Set.preimage_compl]

/-! ### The points of the mapping cone -/

theorem incl_injective : Function.Injective (incl f) := by
  classical
  let g := descFun f (S := Option Y) (fun z => if z.2 = 0 then some (f z.1) else none) some none
    (by simp) (by simp)
  intro y y' h
  have := congrArg g h
  exact Option.some.inj (((descFun_incl f ..).symm.trans this).trans (descFun_incl f ..))

theorem cyl_eq_incl {x : X} {t : I} {y : Y} (h : cyl f (x, t) = incl f y) : t = 0 ∧ f x = y := by
  classical
  let g := descFun f (S := Option Y) (fun z => if z.2 = 0 then some (f z.1) else none) some none
    (by simp) (by simp)
  have e : (if t = 0 then some (f x) else none) = some y :=
    ((descFun_cyl f ..).symm.trans (congrArg g h)).trans (descFun_incl f ..)
  split_ifs at e with ht
  exact ⟨ht, Option.some.inj e⟩

theorem cyl_injOn {z z' : X × I} (h₀ : z.2 ≠ 0) (h₁ : z.2 ≠ 1) (h : cyl f z' = cyl f z) :
    z' = z := by
  classical
  let g := descFun f (S := Option (X × I)) (fun z => if z.2 = 0 ∨ z.2 = 1 then none else some z)
    (fun _ => none) none (by simp) (by simp)
  have e : (if z'.2 = 0 ∨ z'.2 = 1 then none else some z') = if z.2 = 0 ∨ z.2 = 1 then none else
    some z := ((descFun_cyl f ..).symm.trans (congrArg g h)).trans (descFun_cyl f ..)
  rw [if_neg (not_or.mpr ⟨h₀, h₁⟩)] at e
  split_ifs at e
  exact Option.some.inj e

theorem isClosedEmbedding_incl : IsClosedEmbedding (incl f) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (incl f).hom.continuous
    (incl_injective f) fun C hC => ?_
  rw [isClosed_iff, Set.preimage_image_eq _ (incl_injective f)]
  refine ⟨?_, hC⟩
  have : cyl f ⁻¹' (incl f '' C) = {z : X × I | z.2 = 0} ∩ (fun z : X × I => f z.1) ⁻¹' C := by
    ext ⟨x, t⟩
    constructor
    · rintro ⟨y, hy, e⟩
      obtain ⟨h, rfl⟩ := cyl_eq_incl f e.symm
      exact ⟨h, hy⟩
    · rintro ⟨h, hy⟩
      obtain rfl : t = 0 := h
      exact ⟨_, hy, (cyl_zero_apply f x).symm⟩
  rw [this]
  exact (isClosed_eq continuous_snd continuous_const).inter
    (hC.preimage (f.hom.continuous.comp continuous_fst))

theorem isOpen_image_cyl {W : Set (X × I)} (hW : IsOpen W) (h : ∀ z ∈ W, z.2 ≠ 0 ∧ z.2 ≠ 1) :
    IsOpen (cyl f '' W) := by
  rw [isOpen_iff]
  constructor
  · convert hW
    ext z
    constructor
    · rintro ⟨w, hw, e⟩
      rwa [cyl_injOn f (h w hw).1 (h w hw).2 e.symm]
    · exact fun hz => ⟨z, hz, rfl⟩
  · convert isOpen_empty
    refine Set.eq_empty_of_forall_notMem fun y => ?_
    rintro ⟨⟨x, t⟩, hw, e⟩
    exact (h _ hw).1 (cyl_eq_incl f e).1

/-- The height. -/
noncomputable def height : C(mappingCone f, I) :=
  ⟨fun p => (desc f (Z := of (ULift.{u} I)) (ofHom ⟨fun z => ⟨z.2⟩, by fun_prop⟩)
    (ofHom (ContinuousMap.const _ ⟨0⟩)) (ofHom (ContinuousMap.const _ ⟨1⟩)) rfl rfl p).down,
    continuous_uliftDown.comp (Hom.hom _).continuous⟩

theorem height_cyl (z : X × I) : height f (cyl f z) = z.2 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (cyl_desc f (Z := of (ULift.{u} I)) ..) z)

theorem height_incl (y : Y) : height f (incl f y) = 0 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f (Z := of (ULift.{u} I)) ..) y)

theorem height_pt : height f (pt f) = 1 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (apex_desc f (Z := of (ULift.{u} I)) ..) _)

/-- A homotopy of the interval that fixes the ends moves the mapping cone. -/
noncomputable def slide (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1) :
    mappingCone f ⟶ of C(I, mappingCone f) :=
  desc f (ofHom (ContinuousMap.curry
      ⟨fun w : (X × I) × I => cyl f (w.1.1, ρ (w.2, w.1.2)), (cyl f).hom.continuous.comp
        (by fun_prop : Continuous fun w : (X × I) × I => (w.1.1, ρ (w.2, w.1.2)))⟩))
    (ofHom ⟨fun y => ContinuousMap.const _ (incl f y),
      ContinuousMap.continuous_const'.comp (incl f).hom.continuous⟩)
    (ofHom (ContinuousMap.const _ (ContinuousMap.const _ (pt f))))
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f (x, t)) (h₀ s)).trans (cyl_zero_apply f x))
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f (x, t)) (h₁ s)).trans (cyl_one_apply f x))

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

/-- The point `p` at time `s`. -/
noncomputable def slideAt (s : I) (p : mappingCone f) : mappingCone f :=
  let g : C(I, mappingCone f) := slide f ρ h₀ h₁ p
  g s

theorem slide_cyl (x : X) (t s : I) :
    slideAt f ρ h₀ h₁ s (cyl f (x, t)) = cyl f (x, ρ (s, t)) :=
  DFunLike.congr_fun (F := C(I, mappingCone f))
    (ConcreteCategory.congr_hom (cyl_desc f (Z := of C(I, mappingCone f)) ..) (x, t)) s

theorem slide_incl (y : Y) (s : I) :
    slideAt f ρ h₀ h₁ s (incl f y) = incl f y :=
  DFunLike.congr_fun (F := C(I, mappingCone f))
    (ConcreteCategory.congr_hom (incl_desc f (Z := of C(I, mappingCone f)) ..) y) s

theorem slide_pt (s : I) :
    slideAt f ρ h₀ h₁ s (pt f) = pt f :=
  DFunLike.congr_fun (F := C(I, mappingCone f))
    (ConcreteCategory.congr_hom (apex_desc f (Z := of C(I, mappingCone f)) ..) _) s

theorem continuous_slide : Continuous fun w : I × mappingCone f =>
    slideAt f ρ h₀ h₁ w.1 w.2 :=
  (continuous_eval (X := I) (Y := mappingCone f)).comp
    (((slide f ρ h₀ h₁).hom.continuous.comp continuous_snd).prodMk continuous_fst)

theorem height_slide (p : mappingCone f) (s : I) :
    height f (slideAt f ρ h₀ h₁ s p) = ρ (s, height f p) := by
  rcases exists_point f p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | rfl
  · rw [slide_cyl, height_cyl, height_cyl]
  · rw [slide_incl, height_incl, h₀]
  · rw [slide_pt, height_pt, h₁]

theorem slide_zero (h : ∀ t, ρ (0, t) = t) (p : mappingCone f) :
    slideAt f ρ h₀ h₁ 0 p = p := by
  rcases exists_point f p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | rfl
  · rw [slide_cyl, h]
  · rw [slide_incl]
  · rw [slide_pt]

end

/-! ### The two open sets -/

variable {f} in
theorem mem_range_incl {p : mappingCone f} (h : height f p = 0) : p ∈ Set.range (incl f) := by
  rcases exists_point f p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | rfl
  · rw [height_cyl] at h
    obtain rfl : t = 0 := h
    exact ⟨f x, (cyl_zero_apply f x).symm⟩
  · exact ⟨y, rfl⟩
  · rw [height_pt] at h; exact absurd h one_ne_zero

variable {f} in
theorem eq_pt {p : mappingCone f} (h : height f p = 1) : p = pt f := by
  rcases exists_point f p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | rfl
  · rw [height_cyl] at h
    obtain rfl : t = 1 := h
    exact cyl_one_apply f x
  · rw [height_incl] at h; exact absurd h zero_ne_one
  · rfl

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
def lower : Set (mappingCone f) := {p | (height f p : ℝ) < 2 / 3}

/-- The part near the cone point. -/
def upper : Set (mappingCone f) := {p | 1 / 3 < (height f p : ℝ)}

theorem isOpen_lower : IsOpen (lower f) :=
  isOpen_lt (continuous_subtype_val.comp (height f).continuous) continuous_const

theorem isOpen_upper : IsOpen (upper f) :=
  isOpen_lt continuous_const (continuous_subtype_val.comp (height f).continuous)

theorem lower_union_upper : lower f ∪ upper f = Set.univ := by
  refine Set.eq_univ_of_forall fun p => ?_
  rcases lt_or_ge (height f p : ℝ) (2 / 3) with h | h
  · exact Or.inl h
  · exact Or.inr (show (1 / 3 : ℝ) < _ by linarith)

variable (k : Type u) [Ring k]

/-- `Y` in the lower part. -/
noncomputable def toLower : Y ⟶ of (lower f) :=
  ofHom ⟨fun y => ⟨incl f y, show (height f (incl f y) : ℝ) < 2 / 3 by
    rw [height_incl]; norm_num⟩, (incl f).hom.continuous.subtype_mk _⟩

theorem quasiIso_toLower : QuasiIso ((chains k).map (toLower f)) := by
  let H := slideAt f down down_zero_right down_one_right
  have hr (p : lower f) : H 1 p ∈ Set.range (incl f) :=
    mem_range_incl ((height_slide f _ _ _ _ _).trans (down_one_left p.2))
  choose r hr using hr
  have cH := continuous_slide f down down_zero_right down_one_right
  let R : of (lower f) ⟶ Y := ofHom ⟨r, (isClosedEmbedding_incl f).isInducing.continuous_iff.mpr
    ((cH.comp (continuous_const.prodMk continuous_subtype_val)).congr fun p => (hr p).symm)⟩
  have e : toLower f ≫ R = 𝟙 Y := TopCat.hom_ext (ContinuousMap.ext fun y =>
    incl_injective f ((hr _).trans (slide_incl f _ _ _ y 1)))
  refine quasiIso_chains_of_homotopic (toLower f) R (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_le_of_lt (Subtype.coe_le_coe.mpr
        ((height_slide f _ _ _ _ _).trans_le (down_le _ _))) w.2.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f _ _ _ down_zero_left p.1)
      map_one_left := fun p => Subtype.ext (hr p).symm }⟩)

theorem contractibleSpace_upper : ContractibleSpace (upper f) := by
  let H := slideAt f up up_zero_right up_one_right
  have cH := continuous_slide f up up_zero_right up_one_right
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨⟨pt f, show (1 / 3 : ℝ) < height f (pt f) by rw [height_pt]; norm_num⟩, ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_lt_of_le w.2.2 (Subtype.coe_le_coe.mpr
        ((le_up _ _).trans_eq (height_slide f _ _ _ _ _).symm))⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f _ _ _ up_zero_left p.1)
      map_one_left := fun p => Subtype.ext
        (eq_pt ((height_slide f _ _ _ _ _).trans (up_one_left p.2))) }⟩⟩

theorem half_mem (x : X) : cyl f (x, half) ∈ lower f ∩ upper f := by
  have h : (height f (cyl f (x, half)) : ℝ) = 1 / 2 := congrArg Subtype.val (height_cyl f _)
  exact ⟨show (height f _ : ℝ) < 2 / 3 by rw [h]; norm_num,
    show (1 / 3 : ℝ) < height f _ by rw [h]; norm_num⟩

/-- `X` in the intersection, at height `1 / 2`. -/
noncomputable def toMiddle : X ⟶ of (lower f ∩ upper f : Set (mappingCone f)) :=
  ofHom ⟨fun x => ⟨cyl f (x, half), half_mem f x⟩,
    ((cyl f).hom.continuous.comp (by fun_prop : Continuous fun x : X => (x, half))).subtype_mk _⟩

theorem quasiIso_toMiddle : QuasiIso ((chains k).map (toMiddle f)) := by
  let H := slideAt f mid mid_zero_right mid_one_right
  have cH := continuous_slide f mid mid_zero_right mid_one_right
  have ex (p : (lower f ∩ upper f : Set (mappingCone f))) : ∃ z : X × I, cyl f z = p := by
    obtain ⟨p, h, h'⟩ := p
    rcases exists_point f p with hz | ⟨y, rfl⟩ | rfl
    · exact hz
    · change (1 / 3 : ℝ) < height f (incl f y) at h'
      rw [height_incl] at h'; norm_num at h'
    · change (height f (pt f) : ℝ) < 2 / 3 at h
      rw [height_pt] at h; norm_num at h
  choose g hg using ex
  have hl (p) : ((g p).2 : ℝ) < 2 / 3 := by
    have := p.2.1
    rw [← hg p] at this
    change (height f (cyl f (g p)) : ℝ) < 2 / 3 at this
    rwa [height_cyl] at this
  have hu (p) : 1 / 3 < ((g p).2 : ℝ) := by
    have := p.2.2
    rw [← hg p] at this
    change (1 / 3 : ℝ) < height f (cyl f (g p)) at this
    rwa [height_cyl] at this
  let J : Set (X × I) := {z | 1 / 3 < (z.2 : ℝ) ∧ (z.2 : ℝ) < 2 / 3}
  have cJ : Continuous fun z : X × I => (z.2 : ℝ) := continuous_subtype_val.comp continuous_snd
  have hJ : IsOpen J := (isOpen_lt continuous_const cJ).inter (isOpen_lt cJ continuous_const)
  have ne (z) (hz : z ∈ J) : z.2 ≠ 0 ∧ z.2 ≠ 1 := by
    constructor
    · intro h; have := hz.1; rw [h] at this; norm_num at this
    · intro h; have := hz.2; rw [h] at this; norm_num at this
  have gJ (p) : g p ∈ J := ⟨hu p, hl p⟩
  have cg : Continuous fun p => (g p).1 := by
    refine continuous_def.mpr fun W hW => ?_
    have : (fun p => (g p).1) ⁻¹' W =
        Subtype.val ⁻¹' (cyl f '' ((fun z : X × I => z.1) ⁻¹' W ∩ J)) := by
      ext p
      constructor
      · exact fun hp => ⟨g p, ⟨hp, gJ p⟩, hg p⟩
      · rintro ⟨z, ⟨hz, hz'⟩, e⟩
        obtain rfl := cyl_injOn f (ne z hz').1 (ne z hz').2 ((hg p).trans e.symm)
        exact hz
    rw [this]
    exact (isOpen_image_cyl f ((hW.preimage continuous_fst).inter hJ)
      fun z hz => ne z hz.2).preimage continuous_subtype_val
  let G : of (lower f ∩ upper f : Set (mappingCone f)) ⟶ X := ofHom ⟨fun p => (g p).1, cg⟩
  have e : toMiddle f ≫ G = 𝟙 X := TopCat.hom_ext (ContinuousMap.ext fun x =>
    (congrArg Prod.fst (cyl_injOn f (ne _ (gJ (toMiddle f x))).1 (ne _ (gJ _)).2
      (hg (toMiddle f x)).symm)).symm)
  have hH (s : I) (p : (lower f ∩ upper f : Set (mappingCone f))) :
      (height f (H s p) : ℝ) = (1 - (s : ℝ)) * height f p + s * (1 / 2) :=
    (congrArg Subtype.val (height_slide f _ _ _ _ _)).trans (mid_coe s p.2.2 p.2.1)
  have hM (s : I) (p : (lower f ∩ upper f : Set (mappingCone f))) :
      H s p ∈ lower f ∩ upper f := by
    have h₁ := s.2.1
    have h₂ := s.2.2
    have h₃ : (height f p : ℝ) < 2 / 3 := p.2.1
    have h₄ : 1 / 3 < (height f p : ℝ) := p.2.2
    constructor
    · change (height f (H s p) : ℝ) < 2 / 3
      rw [hH]; nlinarith
    · change (1 / 3 : ℝ) < height f (H s p)
      rw [hH]; nlinarith
  refine quasiIso_chains_of_homotopic (toMiddle f) G (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, hM w.1 w.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk fun w => hM w.1 w.2
      map_zero_left := fun p => Subtype.ext (slide_zero f _ _ _ mid_zero_left p.1)
      map_one_left := fun p => Subtype.ext (by
        change H 1 p.1 = cyl f ((g p).1, half)
        rw [← mid_one_left (hu p) (hl p), ← slide_cyl f mid mid_zero_right mid_one_right]
        exact congrArg (H 1) (hg p).symm) }⟩)

/-- **If `X` has the homology of a point, then `Y` and the mapping cone of `f : X ⟶ Y` have the
same homology.** -/
theorem quasiIso_incl (hX : QuasiIso ((chains k).map (terminal.from X))) :
    QuasiIso ((chains k).map (incl f)) := by
  have := contractibleSpace_upper f
  have : ContractibleSpace (⊤_ TopCat.{u} : TopCat.{u}) :=
    (homeoOfIso terminalIsoPUnit.{u}).contractibleSpace
  let i := subMap (Set.inter_subset_right : lower f ∩ upper f ⊆ upper f)
  have a := quasiIso_toMiddle f k
  have b : QuasiIso ((chains k).map (terminal.from (of (upper f)))) :=
    quasiIso_of_contractible _
  have c : QuasiIso ((chains k).map i) := by
    have e : (chains k).map (toMiddle f) ≫ (chains k).map i ≫
        (chains k).map (terminal.from (of (upper f))) = (chains k).map (terminal.from X) := by
      rw [← Functor.map_comp, ← Functor.map_comp]
      exact congrArg _ (Subsingleton.elim _ _)
    have h : QuasiIso ((chains k).map (toMiddle f) ≫ (chains k).map i ≫
        (chains k).map (terminal.from (of (upper f)))) := e ▸ hX
    have h' := quasiIso_of_comp_left ((chains k).map (toMiddle f)) _ (hφφ' := h)
    exact quasiIso_of_comp_right _ ((chains k).map (terminal.from (of (upper f))))
  have := mono_chains (k := k) i (Set.inclusion_injective Set.inter_subset_right)
  have := mono_chains (k := k) (subι (lower f)) Subtype.val_injective
  have d := quasiIso_of_relIso (relIso_excision (k := k) (lower f) (upper f) (by
    rw [(isOpen_lower f).interior_eq, (isOpen_upper f).interior_eq, lower_union_upper])) c
  have := quasiIso_toLower f k
  have e : (chains k).map (incl f) = (chains k).map (toLower f) ≫ (chains k).map (subι (lower f)) := by
    rw [← Functor.map_comp]; rfl
  rw [e]
  infer_instance

end TopCat.mappingCone
