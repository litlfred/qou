import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Categories with structure constants in a subring, and the change of coefficients

`R` is a commutative ring, `S` a subring, `φ : S →+* T` a homomorphism to a commutative ring. For a module `M` over `R` with
a basis `b`, `integral S b` is the set of the vectors with coefficients in `S`, and `St φ b` applies `φ` to the coefficients.

* `bilin_mem`, `St_bilin`: a bilinear map whose structure constants lie in `S` maps integral vectors to an integral vector,
  and `St φ` carries it to the bilinear map whose structure constants are the images under `φ`.
* `structure_constant_functor_every_item`: let `C` be an `R`-linear category with bases of the spaces of morphisms, such that
  the structure constants of the composition and the coefficients of the identities lie in `S`. Then the morphisms with
  coefficients in `S` form a sub-category, the images of the constants are the structure constants of a `T`-linear category, and
  `St φ` is a functor that is linear along `φ`. If `C` is monoidal and the structure constants of the tensor product lie in `S`,
  then `St φ` carries the tensor product of morphisms to a bilinear operation that satisfies the interchange law.

*Proof.* The integral vectors are the `S`-span of the basis. Both sides of each identity in the new category are linear in
each variable, so it is enough to compare them on basis vectors. Basis vectors are images under `St φ` of basis vectors of `C`,
where the identity holds. ∎
-/

set_option autoImplicit false

open CategoryTheory Module MonoidalCategory

universe u v w w'

namespace MathlibExt.StructureConstants

section Modules

variable {R : Type*} {T : Type*} [CommRing R] [CommRing T] (S : Subring R) (φ : S →+* T)
variable {ι κ μ : Type*} {M N P : Type*} [AddCommGroup M] [AddCommGroup N] [AddCommGroup P] [Module R M] [Module R N] [Module R P]

/-- The vectors whose coefficients lie in the subring `S`. -/
def integral (b : Basis ι R M) : Submodule S M where
  carrier := {x | ∀ i, b.repr x i ∈ S}
  add_mem' hx hy i := by simpa using S.add_mem (hx i) (hy i)
  zero_mem' i := by simp
  smul_mem' s x hx i := by
    have : b.repr (s • x) i = (s : R) * b.repr x i := by rw [Subring.smul_def]; simp
    rw [this]; exact S.mul_mem s.2 (hx i)

variable {S}

theorem mem_integral {b : Basis ι R M} {x : M} : x ∈ integral S b ↔ ∀ i, b.repr x i ∈ S := Iff.rfl

theorem single_coe (i j : ι) : ((Finsupp.single i (1 : S) j : S) : R) = Finsupp.single i (1 : R) j := by
  have h := DFunLike.congr_fun (Finsupp.mapRange_single (f := S.subtype) (hf := map_zero _) (a := i) (b := 1)) j
  rw [Finsupp.mapRange_apply, map_one] at h
  exact h

theorem basis_mem (b : Basis ι R M) (i : ι) : b i ∈ integral S b := fun j => by
  rw [b.repr_self, ← single_coe (S := S)]
  exact (Finsupp.single i (1 : S) j).2

/-- The integral vectors are the `S`-span of the basis. -/
theorem integral_eq_span (b : Basis ι R M) : integral S b = Submodule.span S (Set.range b) := by
  refine le_antisymm (fun x hx => ?_) (Submodule.span_le.2 ?_)
  · rw [← b.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
    exact Submodule.sum_mem _ fun i _ =>
      (Submodule.span S (Set.range b)).smul_mem (⟨_, hx i⟩ : S) (Submodule.subset_span ⟨i, rfl⟩)
  · rintro _ ⟨i, rfl⟩; exact basis_mem b i

/-- The coefficients of an integral vector, as elements of `S`. -/
def coef (b : Basis ι R M) (x : integral S b) : ι →₀ S where
  support := (b.repr x).support
  toFun i := ⟨b.repr x i, x.2 i⟩
  mem_support_toFun i := by rw [Finsupp.mem_support_iff, ne_eq, ne_eq, ← Subtype.coe_inj]; rfl

/-- **Change of coefficients.** `St φ b` applies `φ` to every coefficient of an integral vector. -/
noncomputable def St (b : Basis ι R M) : integral S b →ₛₗ[φ] (ι →₀ T) where
  toFun x := (coef b x).mapRange φ φ.map_zero
  map_add' x y := by
    ext i
    simp only [Finsupp.mapRange_apply, Finsupp.add_apply, ← map_add]
    congr 1; ext; simp [coef]
  map_smul' s x := by
    ext i
    simp only [Finsupp.mapRange_apply, Finsupp.smul_apply, smul_eq_mul, ← map_mul]
    congr 1; ext
    change b.repr ((s : R) • (x : M)) i = _
    simp [coef]

theorem St_apply (b : Basis ι R M) (x : integral S b) (i : ι) : St φ b x i = φ ⟨b.repr x i, x.2 i⟩ := rfl

theorem St_basis (b : Basis ι R M) (i : ι) : St φ b ⟨b i, basis_mem b i⟩ = Finsupp.single i 1 := by
  rw [← map_one φ, ← Finsupp.mapRange_single (f := φ) (hf := φ.map_zero)]
  ext j
  rw [St_apply, Finsupp.mapRange_apply]
  refine congrArg φ (Subtype.ext ?_)
  change b.repr (b i) j = _
  rw [b.repr_self, single_coe]

/-- A condition that is closed under sums and multiples holds for all integral vectors if it holds for the basis. -/
theorem integral_induction {b : Basis ι R M} {p : ∀ x, x ∈ integral S b → Prop} (hb : ∀ i, p (b i) (basis_mem b i))
    (h0 : p 0 (zero_mem _)) (ha : ∀ x y hx hy, p x hx → p y hy → p (x + y) (add_mem hx hy))
    (hs : ∀ (s : S) x hx, p x hx → p (s • x) (Submodule.smul_mem _ s hx)) (x : M) (hx : x ∈ integral S b) : p x hx := by
  have key : ∀ x (h : x ∈ Submodule.span S (Set.range b)), p x ((integral_eq_span b).symm ▸ h) := fun x h => by
    induction h using Submodule.span_induction with
    | mem x h => obtain ⟨i, rfl⟩ := h; exact hb i
    | zero => exact h0
    | add x y hx hy h1 h2 => exact ha _ _ _ _ h1 h2
    | smul s x hx h => exact hs _ _ _ h
  exact key x (integral_eq_span b ▸ hx)

/-- The structure constants of a bilinear map lie in `S`. -/
def BilinIntegral (S : Subring R) (b : Basis ι R M) (c : Basis κ R N) (d : Basis μ R P) (B : M →ₗ[R] N →ₗ[R] P) : Prop :=
  ∀ i j, B (b i) (c j) ∈ integral S d

variable {b : Basis ι R M} {c : Basis κ R N} {d : Basis μ R P} {B : M →ₗ[R] N →ₗ[R] P}

theorem bilin_mem (hB : BilinIntegral S b c d B) {x : M} {y : N} (hx : x ∈ integral S b) (hy : y ∈ integral S c) :
    B x y ∈ integral S d := by
  induction x, hx using integral_induction with
  | hb i =>
    induction y, hy using integral_induction with
    | hb j => exact hB i j
    | h0 => rw [map_zero]; exact zero_mem _
    | ha y z _ _ h1 h2 => rw [map_add]; exact add_mem h1 h2
    | hs s y _ h => rw [Subring.smul_def, map_smul]; exact Submodule.smul_mem _ s h
  | h0 => rw [map_zero, LinearMap.zero_apply]; exact zero_mem _
  | ha x z _ _ h1 h2 => rw [map_add, LinearMap.add_apply]; exact add_mem h1 h2
  | hs s x _ h => rw [Subring.smul_def, map_smul, LinearMap.smul_apply]; exact Submodule.smul_mem _ s h

/-- **The bilinear map with the images of the structure constants.** -/
noncomputable def bilin (hB : BilinIntegral S b c d B) : (ι →₀ T) →ₗ[T] (κ →₀ T) →ₗ[T] (μ →₀ T) :=
  Finsupp.lift _ T ι fun i => Finsupp.lift _ T κ fun j => St φ d ⟨_, hB i j⟩

theorem bilin_single (hB : BilinIntegral S b c d B) (i : ι) (j : κ) :
    bilin φ hB (Finsupp.single i 1) (Finsupp.single j 1) = St φ d ⟨_, hB i j⟩ := by
  simp [bilin]

theorem St_add' (b : Basis ι R M) {x y : M} (hx : x ∈ integral S b) (hy : y ∈ integral S b) :
    St φ b ⟨x + y, add_mem hx hy⟩ = St φ b ⟨x, hx⟩ + St φ b ⟨y, hy⟩ := (St φ b).map_add ⟨x, hx⟩ ⟨y, hy⟩

theorem St_smul' (b : Basis ι R M) (s : S) {x : M} (hx : x ∈ integral S b) :
    St φ b ⟨s • x, Submodule.smul_mem _ s hx⟩ = φ s • St φ b ⟨x, hx⟩ := (St φ b).map_smulₛₗ s ⟨x, hx⟩

theorem St_zero' (b : Basis ι R M) : St φ b ⟨0, zero_mem _⟩ = 0 := (St φ b).map_zero

/-- **`St φ` commutes with a bilinear map** whose structure constants lie in `S`. -/
theorem St_bilin (hB : BilinIntegral S b c d B) {x : M} {y : N} (hx : x ∈ integral S b) (hy : y ∈ integral S c) :
    St φ d ⟨B x y, bilin_mem hB hx hy⟩ = bilin φ hB (St φ b ⟨x, hx⟩) (St φ c ⟨y, hy⟩) := by
  have e : ∀ {z z' : P} (h : z = z') (hz : z ∈ integral S d) (hz' : z' ∈ integral S d), St φ d ⟨z, hz⟩ = St φ d ⟨z', hz'⟩ := by
    rintro z _ rfl _ _; rfl
  induction x, hx using integral_induction with
  | hb i =>
    induction y, hy using integral_induction with
    | hb j => rw [St_basis, St_basis, bilin_single]
    | h0 => rw [e (map_zero _) _ (zero_mem _), St_zero', St_zero', map_zero]
    | ha y z hy hz h1 h2 =>
      refine (e (map_add _ _ _) _ _).trans
        ((St_add' φ d (bilin_mem hB (basis_mem b i) hy) (bilin_mem hB (basis_mem b i) hz)).trans ?_)
      rw [h1, h2, St_add', map_add]
    | hs s y hy h =>
      refine (e (map_smul (B (b i)) (s : R) y) _ _).trans ((St_smul' φ d s (bilin_mem hB (basis_mem b i) hy)).trans ?_)
      rw [h, St_smul', map_smul]
  | h0 => rw [e (by rw [map_zero, LinearMap.zero_apply]) _ (zero_mem _), St_zero', St_zero', map_zero, LinearMap.zero_apply]
  | ha x z hx hz h1 h2 =>
    refine (e (by rw [map_add, LinearMap.add_apply]) _ _).trans ((St_add' φ d (bilin_mem hB hx hy) (bilin_mem hB hz hy)).trans ?_)
    rw [h1, h2, St_add', map_add, LinearMap.add_apply]
  | hs s x hx h =>
    refine (e (LinearMap.map_smul₂ B (s : R) x y) _ _).trans ((St_smul' φ d s (bilin_mem hB hx hy)).trans ?_)
    rw [h, St_smul', map_smul, LinearMap.smul_apply]

/-- A condition that is closed under sums and multiples holds for all vectors over `T` if it holds for the images of the basis. -/
theorem red_induction (b : Basis ι R M) {p : (ι →₀ T) → Prop} (hb : ∀ i, p (St φ b ⟨b i, basis_mem b i⟩)) (h0 : p 0)
    (ha : ∀ x y, p x → p y → p (x + y)) (hs : ∀ (t : T) x, p x → p (t • x)) (x : ι →₀ T) : p x := by
  induction x using Finsupp.induction_linear with
  | zero => exact h0
  | add x y h1 h2 => exact ha x y h1 h2
  | single i t =>
    have := hs t _ (hb i)
    rwa [St_basis, Finsupp.smul_single, smul_eq_mul, mul_one] at this

/-- The vector with given coefficients, for a homomorphism `s : T →+* S`. -/
noncomputable def incl (s : T →+* S) (b : Basis ι R M) (t : ι →₀ T) : integral S b :=
  ⟨b.repr.symm (t.mapRange (S.subtype.comp s) (map_zero _)), fun i => by
    rw [LinearEquiv.apply_symm_apply, Finsupp.mapRange_apply]; exact (s (t i)).2⟩

/-- `St φ` is a left inverse of the inclusion of the coefficients, if `φ ∘ s = id`. -/
theorem St_incl {s : T →+* S} (h : φ.comp s = RingHom.id T) (b : Basis ι R M) (t : ι →₀ T) : St φ b (incl s b t) = t := by
  ext i
  rw [St_apply]
  refine Eq.trans (congrArg φ (Subtype.ext ?_)) (RingHom.congr_fun h (t i))
  change b.repr (b.repr.symm _) i = _
  rw [LinearEquiv.apply_symm_apply, Finsupp.mapRange_apply]; rfl

/-- If `φ` is bijective then `St φ` is bijective. -/
theorem St_bijective (h : Function.Bijective φ) (b : Basis ι R M) : Function.Bijective (St φ b) := by
  refine ⟨fun x y hxy => Subtype.ext (b.ext_elem fun i => ?_), fun t => ?_⟩
  · have h1 := DFunLike.congr_fun hxy i
    rw [St_apply, St_apply] at h1
    exact congrArg Subtype.val (h.1 h1)
  · let e := RingEquiv.ofBijective φ h
    exact ⟨incl (e.symm : T →+* S) b t, St_incl φ (RingHom.ext fun t => e.apply_symm_apply t) b t⟩

end Modules

section Categories

variable {R : Type w} {T : Type w'} [CommRing R] [CommRing T] {S : Subring R} (φ : S →+* T)
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]

/-- **Data of a linear category with structure constants in `S`.** Bases of the spaces of morphisms, such that the
identities and the compositions of basis morphisms have coefficients in `S`. -/
structure IntegralBases (S : Subring R) (C : Type u) [Category.{v} C] [Preadditive C] [Linear R C] where
  /-- The index set of the basis of the morphisms from `X` to `Y`. -/
  ι : C → C → Type v
  /-- The basis of the morphisms from `X` to `Y`. -/
  b : ∀ X Y : C, Basis (ι X Y) R (X ⟶ Y)
  id_mem : ∀ X, 𝟙 X ∈ integral S (b X X)
  comp_mem : ∀ X Y Z, BilinIntegral S (b X Y) (b Y Z) (b X Z) (Linear.comp X Y Z)

variable (D : IntegralBases S C)

/-- The sub-category of the morphisms with coefficients in `S`. -/
def Sub (_ : IntegralBases S C) : Type u := C

instance : Category.{v} (Sub D) where
  Hom := fun (X Y : C) => integral S (D.b X Y)
  id := fun (X : C) => ⟨𝟙 X, D.id_mem X⟩
  comp := fun {X Y Z : C} f g => ⟨f.1 ≫ g.1, bilin_mem (D.comp_mem X Y Z) f.2 g.2⟩
  id_comp := by intro (X : C) (Y : C) (f : integral S (D.b X Y)); exact Subtype.ext (Category.id_comp f.1)
  comp_id := by intro (X : C) (Y : C) (f : integral S (D.b X Y)); exact Subtype.ext (Category.comp_id f.1)
  assoc := by
    intro (X : C) (Y : C) (Z : C) (W : C) (f : integral S (D.b X Y)) (g : integral S (D.b Y Z)) (h : integral S (D.b Z W))
    exact Subtype.ext (Category.assoc f.1 g.1 h.1)

/-- The category over `T` with the same objects and bases, and with the images of the structure constants. -/
def Red (_ : S →+* T) (_ : IntegralBases S C) : Type u := C

/-- Composition of the morphisms over `T`. -/
noncomputable def redComp (X Y Z : C) : (D.ι X Y →₀ T) →ₗ[T] (D.ι Y Z →₀ T) →ₗ[T] (D.ι X Z →₀ T) := bilin φ (D.comp_mem X Y Z)

theorem redComp_St {X Y Z : C} (f : integral S (D.b X Y)) (g : integral S (D.b Y Z)) :
    redComp φ D X Y Z (St φ _ f) (St φ _ g) = St φ _ ⟨f.1 ≫ g.1, bilin_mem (D.comp_mem _ _ _) f.2 g.2⟩ :=
  (St_bilin φ (D.comp_mem X Y Z) f.2 g.2).symm

noncomputable instance : Category.{max v w'} (Red φ D) where
  Hom := fun (X Y : C) => D.ι X Y →₀ T
  id := fun (X : C) => St φ (D.b X X) ⟨𝟙 X, D.id_mem X⟩
  comp := fun {X Y Z : C} f g => redComp φ D X Y Z f g
  id_comp := by
    intro (X : C) (Y : C) (f : D.ι X Y →₀ T)
    change redComp φ D X X Y _ f = f
    induction f using red_induction φ (D.b X Y) with
    | hb i => rw [redComp_St]; congr 2; exact Category.id_comp _
    | h0 => rw [map_zero]
    | ha x y h1 h2 => rw [map_add, h1, h2]
    | hs t x h => rw [map_smul, h]
  comp_id := by
    intro (X : C) (Y : C) (f : D.ι X Y →₀ T)
    change redComp φ D X Y Y f _ = f
    induction f using red_induction φ (D.b X Y) with
    | hb i => rw [redComp_St]; congr 2; exact Category.comp_id _
    | h0 => rw [map_zero, LinearMap.zero_apply]
    | ha x y h1 h2 => rw [map_add, LinearMap.add_apply, h1, h2]
    | hs t x h => rw [map_smul, LinearMap.smul_apply, h]
  assoc := by
    intro (X : C) (Y : C) (Z : C) (W : C) (f : D.ι X Y →₀ T) (g : D.ι Y Z →₀ T) (h : D.ι Z W →₀ T)
    change redComp φ D X Z W (redComp φ D X Y Z f g) h = redComp φ D X Y W f (redComp φ D Y Z W g h)
    induction f using red_induction φ (D.b X Y) with
    | h0 => simp only [map_zero, LinearMap.zero_apply]
    | ha x y h1 h2 => simp only [map_add, LinearMap.add_apply, h1, h2]
    | hs t x h => simp only [map_smul, LinearMap.smul_apply, h]
    | hb i =>
      induction g using red_induction φ (D.b Y Z) with
      | h0 => simp only [map_zero, LinearMap.zero_apply]
      | ha x y h1 h2 => simp only [map_add, LinearMap.add_apply, h1, h2]
      | hs t x h => simp only [map_smul, LinearMap.smul_apply, h]
      | hb j =>
        induction h using red_induction φ (D.b Z W) with
        | h0 => simp only [map_zero]
        | ha x y h1 h2 => simp only [map_add, h1, h2]
        | hs t x h => simp only [map_smul, h]
        | hb k => simp only [redComp_St, Category.assoc]

instance : Preadditive (Sub D) where
  homGroup := fun (X Y : C) => inferInstanceAs (AddCommGroup (integral S (D.b X Y)))
  add_comp := by
    intro (X : C) (Y : C) (Z : C) (f : integral S (D.b X Y)) (g : integral S (D.b X Y)) (h : integral S (D.b Y Z))
    exact Subtype.ext (Preadditive.add_comp _ _ _ f.1 g.1 h.1)
  comp_add := by
    intro (X : C) (Y : C) (Z : C) (f : integral S (D.b X Y)) (g : integral S (D.b Y Z)) (h : integral S (D.b Y Z))
    exact Subtype.ext (Preadditive.comp_add _ _ _ f.1 g.1 h.1)

instance : Linear S (Sub D) where
  homModule := fun (X Y : C) => inferInstanceAs (Module S (integral S (D.b X Y)))
  smul_comp := by
    intro (X : C) (Y : C) (Z : C) s (f : integral S (D.b X Y)) (g : integral S (D.b Y Z))
    exact Subtype.ext (Linear.smul_comp _ _ _ (s : R) f.1 g.1)
  comp_smul := by
    intro (X : C) (Y : C) (Z : C) (f : integral S (D.b X Y)) s (g : integral S (D.b Y Z))
    exact Subtype.ext (Linear.comp_smul _ _ _ f.1 (s : R) g.1)

noncomputable instance : Preadditive (Red φ D) where
  homGroup := fun (X Y : C) => inferInstanceAs (AddCommGroup (D.ι X Y →₀ T))
  add_comp := by
    intro (X : C) (Y : C) (Z : C) (f : D.ι X Y →₀ T) (g : D.ι X Y →₀ T) (h : D.ι Y Z →₀ T)
    exact LinearMap.map_add₂ (redComp φ D X Y Z) f g h
  comp_add := by
    intro (X : C) (Y : C) (Z : C) (f : D.ι X Y →₀ T) (g : D.ι Y Z →₀ T) (h : D.ι Y Z →₀ T)
    exact map_add (redComp φ D X Y Z f) g h

noncomputable instance : Linear T (Red φ D) where
  homModule := fun (X Y : C) => inferInstanceAs (Module T (D.ι X Y →₀ T))
  smul_comp := by
    intro (X : C) (Y : C) (Z : C) t (f : D.ι X Y →₀ T) (g : D.ι Y Z →₀ T)
    exact LinearMap.map_smul₂ (redComp φ D X Y Z) t f g
  comp_smul := by
    intro (X : C) (Y : C) (Z : C) (f : D.ι X Y →₀ T) t (g : D.ι Y Z →₀ T)
    exact map_smul (redComp φ D X Y Z f) t g

/-- **The functor that applies `φ` to the coefficients.** -/
noncomputable def stFunctor : Sub D ⥤ Red φ D where
  obj := fun (X : C) => X
  map := fun {X Y : C} f => St φ (D.b X Y) f
  map_id _ := rfl
  map_comp := by
    intro (X : C) (Y : C) (Z : C) (f : integral S (D.b X Y)) (g : integral S (D.b Y Z))
    exact (redComp_St φ D f g).symm

/-- The morphism of the sub-category given by a morphism with coefficients in `S`. -/
def Sub.of {X Y : C} (f : integral S (D.b X Y)) : @Quiver.Hom (Sub D) _ X Y := f

/-- If `φ` is bijective then the functor is an equivalence of categories; it is the identity on objects. -/
theorem stFunctor_isEquivalence (h : Function.Bijective φ) : (stFunctor φ D).IsEquivalence where
  faithful := ⟨fun {X Y : C} => by
    intro (f : integral S (D.b X Y)) (g : integral S (D.b X Y)) e
    exact (St_bijective φ h (D.b X Y)).1 e⟩
  full := ⟨fun {X Y : C} => (St_bijective φ h (D.b X Y)).2⟩
  essSurj := ⟨fun X => ⟨X, ⟨Iso.refl _⟩⟩⟩

/-- The tensor product of morphisms as a bilinear map. -/
def tens [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] (X Y X' Y' : C) :
    (X ⟶ Y) →ₗ[R] (X' ⟶ Y') →ₗ[R] (X ⊗ X' ⟶ Y ⊗ Y') :=
  LinearMap.mk₂ R (fun f g => f ⊗ₘ g) (fun _ _ _ => MonoidalPreadditive.add_tensor _ _ _)
    (fun c f g => by rw [tensorHom_def, tensorHom_def, MonoidalLinear.smul_whiskerRight, Linear.smul_comp])
    (fun _ _ _ => MonoidalPreadditive.tensor_add _ _ _)
    (fun c f g => by rw [tensorHom_def, tensorHom_def, MonoidalLinear.whiskerLeft_smul, Linear.comp_smul])

/-- **Change of coefficients in a linear category, every item.** -/
theorem structure_constant_functor_every_item :
    -- the identities and the composites of morphisms with coefficients in `S` have coefficients in `S`
    (∀ X, 𝟙 X ∈ integral S (D.b X X)) ∧
    (∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), f ∈ integral S (D.b X Y) → g ∈ integral S (D.b Y Z) → f ≫ g ∈ integral S (D.b X Z)) ∧
    -- the functor applies `φ` to every coefficient, and it is linear along `φ`
    (∀ (X Y : C) (f : integral S (D.b X Y)) (i : D.ι X Y),
      let m : D.ι X Y →₀ T := (stFunctor φ D).map (Sub.of D f)
      m i = φ ⟨(D.b X Y).repr f.1 i, f.2 i⟩) ∧
    (∀ (X Y : Sub D) (r s : S) (f g : X ⟶ Y),
      (stFunctor φ D).map (r • f + s • g) = φ r • (stFunctor φ D).map f + φ s • (stFunctor φ D).map g) ∧
    -- it is a left inverse of the inclusion of `T`, if `T` is a retract of `S`
    (∀ s : T →+* S, φ.comp s = RingHom.id T → ∀ (X Y : C) (t : D.ι X Y →₀ T), St φ (D.b X Y) (incl s (D.b X Y) t) = t) ∧
    -- it is bijective on morphisms, if `φ` is bijective
    (Function.Bijective φ → (∀ X Y : C, Function.Bijective (St φ (D.b X Y))) ∧ (stFunctor φ D).IsEquivalence) ∧
    -- the tensor product
    ∀ [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]
      (hT : ∀ X Y X' Y' : C, BilinIntegral S (D.b X Y) (D.b X' Y') (D.b (X ⊗ X') (Y ⊗ Y')) (tens X Y X' Y')),
      (∀ {X Y X' Y' : C} (f : integral S (D.b X Y)) (g : integral S (D.b X' Y')),
        ∃ h : f.1 ⊗ₘ g.1 ∈ integral S (D.b (X ⊗ X') (Y ⊗ Y')), St φ _ ⟨f.1 ⊗ₘ g.1, h⟩ = bilin φ (hT X Y X' Y') (St φ _ f) (St φ _ g)) ∧
      ∀ {X Y Z X' Y' Z' : C} (f : D.ι X Y →₀ T) (g : D.ι Y Z →₀ T) (f' : D.ι X' Y' →₀ T) (g' : D.ι Y' Z' →₀ T),
        bilin φ (hT X Z X' Z') (redComp φ D X Y Z f g) (redComp φ D X' Y' Z' f' g') =
          redComp φ D _ _ _ (bilin φ (hT X Y X' Y') f f') (bilin φ (hT Y Z Y' Z') g g') := by
  refine ⟨D.id_mem, fun f g hf hg => bilin_mem (D.comp_mem _ _ _) hf hg, fun _ _ _ _ => rfl, ?_,
    fun s h X Y t => St_incl φ h _ t, fun h => ⟨fun X Y => St_bijective φ h _, stFunctor_isEquivalence φ D h⟩,
    fun hT => ⟨fun f g => ⟨bilin_mem (hT _ _ _ _) f.2 g.2, St_bilin φ (hT _ _ _ _) f.2 g.2⟩, ?_⟩⟩
  · intro (X : C) (Y : C) r s (f : integral S (D.b X Y)) (g : integral S (D.b X Y))
    change St φ (D.b X Y) (r • f + s • g) = _
    rw [map_add, map_smulₛₗ, map_smulₛₗ]; rfl
  · intro X Y Z X' Y' Z' f g f' g'
    have key : ∀ {X Y X' Y' : C} (f : integral S (D.b X Y)) (g : integral S (D.b X' Y')),
        bilin φ (hT X Y X' Y') (St φ _ f) (St φ _ g) = St φ _ ⟨f.1 ⊗ₘ g.1, bilin_mem (hT _ _ _ _) f.2 g.2⟩ := fun f g =>
      (St_bilin φ (hT _ _ _ _) f.2 g.2).symm
    induction f using red_induction φ (D.b X Y) with
    | h0 => simp only [map_zero, LinearMap.zero_apply]
    | ha x y h1 h2 => simp only [map_add, LinearMap.add_apply, h1, h2]
    | hs t x h => simp only [map_smul, LinearMap.smul_apply, h]
    | hb i =>
    induction g using red_induction φ (D.b Y Z) with
    | h0 => simp only [map_zero, LinearMap.zero_apply]
    | ha x y h1 h2 => simp only [map_add, LinearMap.add_apply, h1, h2]
    | hs t x h => simp only [map_smul, LinearMap.smul_apply, h]
    | hb j =>
    induction f' using red_induction φ (D.b X' Y') with
    | h0 => simp only [map_zero, LinearMap.zero_apply]
    | ha x y h1 h2 => simp only [map_add, LinearMap.add_apply, h1, h2]
    | hs t x h => simp only [map_smul, LinearMap.smul_apply, h]
    | hb k =>
    induction g' using red_induction φ (D.b Y' Z') with
    | h0 => simp only [map_zero]
    | ha x y h1 h2 => simp only [map_add, h1, h2]
    | hs t x h => simp only [map_smul, h]
    | hb l => simp only [redComp_St, key, tensorHom_comp_tensorHom]

end Categories

end MathlibExt.StructureConstants
