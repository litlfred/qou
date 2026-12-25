import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.Tactic.NoncommRing
import MathlibExt.TruncatedLog

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The logarithm of a comonoid map is primitive

This is the algebra behind the theorem of Milnor and Moore. It is stated in any braided monoidal
preadditive category, so it covers modules over a commutative ring, and graded modules with the
Koszul sign once they are given that braiding. No division is used: the logarithm is multiplied
by an integer `D` that is divisible by the denominators that occur.

For a comonoid `C` and a monoid `A` the morphisms `C ⟶ A` form a ring under convolution.

* `CategoryTheory.isPrimitiveHom_comp_convLog`: if `C` is cocommutative, `H` is a bimonoid and
  `f : C ⟶ H` is a comonoid map, then `D · log f` takes primitive values on every `x : X ⟶ C` on
  which the terms of degree above `M` vanish, provided `1, …, M` divide `D`.
* `CategoryTheory.IsPrimitiveHom.comp_convLog`: on primitive maps `D · log f` is `D · f`.
* `CategoryTheory.convLog_id_comp_self`: for `f = id` the logarithm `E` satisfies `E ∘ E = D • E`,
  so `E / D` is a projection onto the primitives as soon as `D` is invertible.

The structure theorem itself (a cocommutative Hopf algebra over a `ℚ`-algebra is the enveloping
algebra of its primitives) is not proved here.

References:
- Milnor, Moore (1965), *On the structure of Hopf algebras*, Ann. of Math. 81, 211-264.
-/

open CategoryTheory MonoidalCategory MonObj ComonObj TruncLog

universe v u

namespace CategoryTheory

variable {𝒞 : Type u} [Category.{v} 𝒞] [MonoidalCategory 𝒞]

namespace Conv

/-- A morphism, seen as an element of the convolution monoid. -/
def of {C A : 𝒞} (f : C ⟶ A) : Conv C A := f

/-- An element of the convolution monoid, seen as a morphism. -/
def hom {C A : 𝒞} (f : Conv C A) : C ⟶ A := f

section Ring
variable [Preadditive 𝒞] [MonoidalPreadditive 𝒞]
variable {C A : 𝒞} [ComonObj C] [MonObj A]

/-- Under convolution, the maps from a comonoid to a monoid form a ring. -/
instance : Ring (Conv C A) where
  __ := (inferInstanceAs (AddCommGroup (C ⟶ A)) : AddCommGroup (C ⟶ A))
  __ := (inferInstanceAs (Monoid (Conv C A)) : Monoid (Conv C A))
  zero_mul f := by
    change Δ[C] ≫ (0 : C ⟶ A) ▷ C ≫ A ◁ f ≫ μ[A] = (0 : C ⟶ A); simp
  mul_zero f := by
    change Δ[C] ≫ f ▷ C ≫ A ◁ (0 : C ⟶ A) ≫ μ[A] = (0 : C ⟶ A); simp
  left_distrib f g h := by
    have : ∀ f g h : C ⟶ A, Δ[C] ≫ f ▷ C ≫ A ◁ (g + h) ≫ μ[A] =
        Δ[C] ≫ f ▷ C ≫ A ◁ g ≫ μ[A] + Δ[C] ≫ f ▷ C ≫ A ◁ h ≫ μ[A] := by intros; simp
    exact this f g h
  right_distrib f g h := by
    have : ∀ f g h : C ⟶ A, Δ[C] ≫ (f + g) ▷ C ≫ A ◁ h ≫ μ[A] =
        Δ[C] ≫ f ▷ C ≫ A ◁ h ≫ μ[A] + Δ[C] ≫ g ▷ C ≫ A ◁ h ≫ μ[A] := by intros; simp
    exact this f g h

/-- Composing with a monoid map is a ring homomorphism of convolution rings. -/
def postcomp {B : 𝒞} [MonObj B] (φ : A ⟶ B) [IsMonHom φ] : Conv C A →+* Conv C B where
  toFun f := (show C ⟶ A from f) ≫ φ
  map_one' := by change (ε[C] ≫ η[A]) ≫ φ = ε[C] ≫ η[B]; simp
  map_mul' f g := by
    change (Δ[C] ≫ f ▷ C ≫ A ◁ g ≫ μ[A]) ≫ φ =
      Δ[C] ≫ ((show C ⟶ A from f) ≫ φ) ▷ C ≫ B ◁ ((show C ⟶ A from g) ≫ φ) ≫ μ[B]
    simp [tensorHom_def, ← whisker_exchange_assoc]
  map_zero' := Limits.zero_comp
  map_add' f g := Preadditive.add_comp _ _ _ _ _ _

end Ring

end Conv

section Primitive

variable [BraidedCategory 𝒞]

/-- The inclusion `a ↦ a ⊗ 1`. -/
def inclL (A : 𝒞) [MonObj A] : A ⟶ A ⊗ A := (ρ_ A).inv ≫ A ◁ η[A]
/-- The inclusion `a ↦ 1 ⊗ a`. -/
def inclR (A : 𝒞) [MonObj A] : A ⟶ A ⊗ A := (λ_ A).inv ≫ η[A] ▷ A

variable {A : 𝒞} [MonObj A]

instance : IsMonHom (inclL A) where
  one_hom := by
    rw [inclL, tensorObj.one_def, tensorHom_def', rightUnitor_inv_naturality_assoc,
      ← whisker_exchange, unitors_inv_equal]
  mul_hom := by
    have h : (inclL A ⊗ₘ inclL A) = ((ρ_ A).inv ⊗ₘ (ρ_ A).inv) ≫
        ((𝟙 A ⊗ₘ η[A]) ⊗ₘ (𝟙 A ⊗ₘ η[A])) := by simp [inclL]
    have h1 : tensorμ A (𝟙_ 𝒞) A (𝟙_ 𝒞) =
        ((ρ_ A).hom ⊗ₘ (ρ_ A).hom) ≫ (ρ_ (A ⊗ A)).inv ≫ (A ⊗ A) ◁ (λ_ (𝟙_ 𝒞)).inv := by
      rw [rightUnitor_monoidal]
      simp only [Category.assoc, Iso.hom_inv_id_assoc, ← whiskerLeft_comp, Iso.hom_inv_id,
        whiskerLeft_id, Category.comp_id]
    have h2 : (η[A] ⊗ₘ η[A]) ≫ μ[A] = (λ_ (𝟙_ 𝒞)).hom ≫ η[A] := by
      rw [tensorHom_def', Category.assoc, MonObj.one_mul]; simp
    rw [h, tensorObj.mul_def, Category.assoc, tensorμ_natural_assoc, tensorHom_comp_tensorHom, h1,
      h2, inclL]
    have h3 : (A ⊗ A) ◁ (λ_ (𝟙_ 𝒞)).inv ≫ (μ[A] ⊗ₘ (λ_ (𝟙_ 𝒞)).hom ≫ η[A]) =
        μ[A] ▷ 𝟙_ 𝒞 ≫ A ◁ η[A] := by
      rw [tensorHom_def', ← whiskerLeft_comp_assoc, Iso.inv_hom_id_assoc, whisker_exchange]
    rw [Category.assoc, Category.assoc, tensorHom_comp_tensorHom_assoc, Iso.inv_hom_id,
      id_tensorHom_id, Category.id_comp, Category.id_comp, h3,
      rightUnitor_inv_naturality_assoc]

instance : IsMonHom (inclR A) where
  one_hom := by
    rw [inclR, tensorObj.one_def, tensorHom_def, leftUnitor_inv_naturality_assoc,
      whisker_exchange]
  mul_hom := by
    have h : (inclR A ⊗ₘ inclR A) = ((λ_ A).inv ⊗ₘ (λ_ A).inv) ≫
        ((η[A] ⊗ₘ 𝟙 A) ⊗ₘ (η[A] ⊗ₘ 𝟙 A)) := by simp [inclR]
    have h1 : tensorμ (𝟙_ 𝒞) A (𝟙_ 𝒞) A =
        ((λ_ A).hom ⊗ₘ (λ_ A).hom) ≫ (λ_ (A ⊗ A)).inv ≫ (λ_ (𝟙_ 𝒞)).inv ▷ (A ⊗ A) := by
      rw [leftUnitor_monoidal]
      simp only [Category.assoc, Iso.hom_inv_id_assoc, ← comp_whiskerRight, Iso.hom_inv_id,
        id_whiskerRight, Category.comp_id]
    have h2 : (η[A] ⊗ₘ η[A]) ≫ μ[A] = (λ_ (𝟙_ 𝒞)).hom ≫ η[A] := by
      rw [tensorHom_def', Category.assoc, MonObj.one_mul]; simp
    rw [h, tensorObj.mul_def, Category.assoc, tensorμ_natural_assoc, tensorHom_comp_tensorHom, h1,
      h2, inclR]
    have h3 : (λ_ (𝟙_ 𝒞)).inv ▷ (A ⊗ A) ≫ ((λ_ (𝟙_ 𝒞)).hom ≫ η[A] ⊗ₘ μ[A]) =
        𝟙_ 𝒞 ◁ μ[A] ≫ η[A] ▷ A := by
      rw [tensorHom_def, ← comp_whiskerRight_assoc, Iso.inv_hom_id_assoc, ← whisker_exchange]
    rw [Category.assoc, Category.assoc, tensorHom_comp_tensorHom_assoc, Iso.inv_hom_id,
      id_tensorHom_id, Category.id_comp, Category.id_comp, h3,
      leftUnitor_inv_naturality_assoc]

/-- `(a ⊗ 1) (1 ⊗ b) = a ⊗ b`. -/
theorem inclL_tensor_inclR_mul : (inclL A ⊗ₘ inclR A) ≫ μ[A ⊗ A] = 𝟙 _ := by
  have : (inclL A ⊗ₘ inclR A) =
      ((ρ_ A).inv ⊗ₘ (λ_ A).inv) ≫ ((𝟙 A ⊗ₘ η[A]) ⊗ₘ (η[A] ⊗ₘ 𝟙 A)) := by simp [inclL, inclR]
  rw [this, tensorObj.mul_def, Category.assoc, tensorμ_natural_assoc, tensorHom_comp_tensorHom,
    id_tensorHom, tensorHom_id, MonObj.mul_one, MonObj.one_mul, tensorμ, braiding_tensorUnit_left]
  monoidal

/-- `(1 ⊗ b) (a ⊗ 1)` is the braiding of `b ⊗ a`. -/
theorem inclR_tensor_inclL_mul : (inclR A ⊗ₘ inclL A) ≫ μ[A ⊗ A] = (β_ A A).hom := by
  have : (inclR A ⊗ₘ inclL A) =
      ((λ_ A).inv ⊗ₘ (ρ_ A).inv) ≫ ((η[A] ⊗ₘ 𝟙 A) ⊗ₘ (𝟙 A ⊗ₘ η[A])) := by simp [inclL, inclR]
  rw [this, tensorObj.mul_def, Category.assoc, tensorμ_natural_assoc, tensorHom_comp_tensorHom,
    id_tensorHom, tensorHom_id, MonObj.mul_one, MonObj.one_mul, tensorμ]
  monoidal

/-- A point `u` of a comonoid: `ε u = 1` and `Δ u = u ⊗ u`. The unit of a bimonoid is one. -/
structure IsPoint {C : 𝒞} [ComonObj C] (u : 𝟙_ 𝒞 ⟶ C) : Prop where
  counit : u ≫ ε[C] = 𝟙 _
  comul : u ≫ Δ[C] = (λ_ (𝟙_ 𝒞)).inv ≫ (u ⊗ₘ u)

theorem isPoint_one (H : 𝒞) [BimonObj H] : IsPoint η[H] :=
  ⟨BimonObj.one_counit H, BimonObj.one_comul H⟩

/-- A map `x` into a comonoid with a chosen point `u` is primitive when
`Δ x = x ⊗ u + u ⊗ x`. -/
def IsPrimitiveHom [Preadditive 𝒞] {X C : 𝒞} [ComonObj C] (u : 𝟙_ 𝒞 ⟶ C) (x : X ⟶ C) : Prop :=
  x ≫ Δ[C] = x ≫ (ρ_ C).inv ≫ C ◁ u + x ≫ (λ_ C).inv ≫ u ▷ C

variable {C : 𝒞} [ComonObj C]

/-- `(f ⊗ 1) * (1 ⊗ g) = (f ⊗ g) ∘ Δ` under convolution. -/
theorem conv_inclL_mul_inclR (f g : C ⟶ A) :
    Conv.of (f ≫ inclL A) * Conv.of (g ≫ inclR A) = Conv.of (Δ[C] ≫ (f ⊗ₘ g)) := by
  rw [Conv.mul_eq, ← tensorHom_def_assoc]
  change Δ[C] ≫ (f ≫ inclL A ⊗ₘ g ≫ inclR A) ≫ μ[A ⊗ A] = Δ[C] ≫ (f ⊗ₘ g)
  rw [← tensorHom_comp_tensorHom_assoc, inclL_tensor_inclR_mul, Category.comp_id]

/-- In the other order the product is the same, because `C` is cocommutative. -/
theorem conv_inclR_mul_inclL [IsCommComonObj C] (f g : C ⟶ A) :
    Conv.of (g ≫ inclR A) * Conv.of (f ≫ inclL A) = Conv.of (Δ[C] ≫ (f ⊗ₘ g)) := by
  rw [Conv.mul_eq, ← tensorHom_def_assoc]
  change Δ[C] ≫ (g ≫ inclR A ⊗ₘ f ≫ inclL A) ≫ μ[A ⊗ A] = Δ[C] ≫ (f ⊗ₘ g)
  rw [← tensorHom_comp_tensorHom_assoc, inclR_tensor_inclL_mul,
    BraidedCategory.braiding_naturality, IsCommComonObj.comul_comm_assoc]

end Primitive

section Log

variable [BraidedCategory 𝒞] [Preadditive 𝒞] [MonoidalPreadditive 𝒞]
variable {C H : 𝒞} [ComonObj C] [BimonObj H]

/-- The convolution logarithm of `f`, multiplied by `D` and cut after degree `M`. -/
def convLog (D M : ℕ) (f : C ⟶ H) : C ⟶ H :=
  (truncLog D M (Conv.of f - 1)).hom

instance : IsMonHom Δ[H] where
  one_hom := BimonObj.one_comul H
  mul_hom := by rw [BimonObj.mul_comul, tensorObj.mul_def]

/-- **The logarithm of a comonoid map is primitive.** Let `C` be a cocommutative comonoid, `H` a
bimonoid and `f : C ⟶ H` a comonoid map. Let `x : X ⟶ C` be a map on which the terms of degree
above `M` vanish, and let `D` be divisible by `1, …, M`. Then `D · log f` is primitive on `x`.

For a comonoid that is only locally conilpotent, `M` may depend on `x`. -/
theorem isPrimitiveHom_comp_convLog [IsCommComonObj C] {D M : ℕ}
    (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) (f : C ⟶ H) [IsComonHom f] {X : 𝒞} (x : X ⟶ C)
    (hx : ∀ i j, M < i + j →
      x ≫ Δ[C] ≫ (((Conv.of f - 1) ^ i).hom ⊗ₘ ((Conv.of f - 1) ^ j).hom) = 0) :
    IsPrimitiveHom η[H] (x ≫ convLog D M f) := by
  let F : Conv C H := Conv.of f
  let L : Conv C H →+* Conv C (H ⊗ H) := Conv.postcomp (inclL H)
  let R : Conv C H →+* Conv C (H ⊗ H) := Conv.postcomp (inclR H)
  let P : Conv C H →+* Conv C (H ⊗ H) := Conv.postcomp Δ[H]
  let θ : Conv C (H ⊗ H) →+ (X ⟶ H ⊗ H) := Preadditive.leftComp (H ⊗ H) x
  have hLR : ∀ x y : Conv C H, L x * R y = Conv.of (Δ[C] ≫ (x.hom ⊗ₘ y.hom)) :=
    fun x y => conv_inclL_mul_inclR x.hom y.hom
  have hRL : ∀ x y : Conv C H, R y * L x = Conv.of (Δ[C] ≫ (x.hom ⊗ₘ y.hom)) :=
    fun x y => conv_inclR_mul_inclL x.hom y.hom
  have hP : P F = L F * R F := (IsComonHom.hom_comul f).trans (hLR F F).symm
  have key := map_truncLog_mul θ hD (a := L (F - 1)) (b := R (F - 1))
    ((hLR _ _).trans (hRL _ _).symm) (fun i j hij => by
      rw [← map_pow, ← map_pow, hLR]; exact hx i j hij)
  have e : P (F - 1) = L (F - 1) + R (F - 1) + L (F - 1) * R (F - 1) := by
    simp only [map_sub, map_one, hP]; noncomm_ring
  rw [← e, ← map_truncLog, ← map_truncLog, ← map_truncLog] at key
  simp only [IsPrimitiveHom, Category.assoc]
  exact key

/-- The case where the terms of degree above `M` vanish on all of `C`. -/
theorem isPrimitiveHom_convLog [IsCommComonObj C] {D M : ℕ}
    (hD : ∀ k, 1 ≤ k → k ≤ M → k ∣ D) (f : C ⟶ H) [IsComonHom f]
    (hf : ∀ i j, M < i + j →
      Δ[C] ≫ (((Conv.of f - 1) ^ i).hom ⊗ₘ ((Conv.of f - 1) ^ j).hom) = 0) :
    IsPrimitiveHom η[H] (convLog D M f) := by
  simpa using isPrimitiveHom_comp_convLog hD f (𝟙 C) fun i j hij => by
    rw [Category.id_comp, hf i j hij]

/-- The nilpotent case: if the `(N + 1)`-st convolution power of `f - 1` vanishes, then
`D · log f` is primitive for any `D` divisible by `1, …, 2 N`. -/
theorem isPrimitiveHom_convLog_of_pow_eq_zero [IsCommComonObj C] {D N : ℕ}
    (hD : ∀ k, 1 ≤ k → k ≤ 2 * N → k ∣ D) (f : C ⟶ H) [IsComonHom f]
    (hf : (Conv.of f - 1) ^ (N + 1) = 0) : IsPrimitiveHom η[H] (convLog D (2 * N) f) := by
  refine isPrimitiveHom_convLog hD f fun i j hij => ?_
  rcases (by omega : N + 1 ≤ i ∨ N + 1 ≤ j) with h | h
  · rw [pow_eq_zero_of_le h hf]
    exact (congrArg (Δ[C] ≫ ·) (MonoidalPreadditive.zero_tensor _)).trans Limits.comp_zero
  · rw [pow_eq_zero_of_le h hf]
    exact (congrArg (Δ[C] ≫ ·) (MonoidalPreadditive.tensor_zero _)).trans Limits.comp_zero

section Fixed

variable {X : 𝒞} {u : 𝟙_ 𝒞 ⟶ C} {x : X ⟶ C}

omit [BraidedCategory 𝒞] [MonoidalPreadditive 𝒞] in
/-- The counit vanishes on primitive maps. -/
theorem IsPrimitiveHom.comp_counit (hu : IsPoint u) (hx : IsPrimitiveHom u x) :
    x ≫ ε[C] = 0 := by
  have h := congrArg (· ≫ ε[C] ▷ C ≫ (λ_ C).hom ≫ ε[C]) hx
  have h1 : (ρ_ C).inv ≫ C ◁ u ≫ ε[C] ▷ C ≫ (λ_ C).hom ≫ ε[C] = ε[C] := by
    rw [whisker_exchange_assoc, leftUnitor_naturality_assoc, hu.counit, Category.comp_id,
      ← rightUnitor_inv_naturality_assoc, unitors_equal, Iso.inv_hom_id, Category.comp_id]
  have h2 : (λ_ C).inv ≫ u ▷ C ≫ ε[C] ▷ C ≫ (λ_ C).hom ≫ ε[C] = ε[C] := by
    rw [← comp_whiskerRight_assoc, hu.counit, id_whiskerRight, Category.id_comp,
      Iso.inv_hom_id_assoc]
  simp only [Preadditive.add_comp, Category.assoc, h1, h2] at h
  rw [counit_comul_assoc, Iso.inv_hom_id_assoc] at h
  exact left_eq_add.1 h

omit [MonoidalPreadditive 𝒞] in
/-- A convolution product, evaluated on a primitive map. -/
theorem IsPrimitiveHom.comp_mul (hx : IsPrimitiveHom u x) (a b : Conv C H) :
    x ≫ (a * b).hom = (x ≫ a.hom) ≫ (ρ_ H).inv ≫ H ◁ (u ≫ b.hom) ≫ μ[H] +
      (x ≫ b.hom) ≫ (λ_ H).inv ≫ (u ≫ a.hom) ▷ H ≫ μ[H] := by
  have e : (a * b).hom = Δ[C] ≫ a.hom ▷ C ≫ H ◁ b.hom ≫ μ[H] := rfl
  have hx' := congrArg (· ≫ a.hom ▷ C ≫ H ◁ b.hom ≫ μ[H]) hx
  simp only [Preadditive.add_comp, Category.assoc] at hx'
  rw [e, hx']
  congr 1
  · rw [whisker_exchange_assoc, ← rightUnitor_inv_naturality_assoc, whiskerLeft_comp]
    simp only [Category.assoc]
  · rw [← comp_whiskerRight_assoc, ← whisker_exchange_assoc, ← leftUnitor_inv_naturality_assoc,
      Category.assoc]

/-- On primitive maps `D · log f` is `D · f`. -/
theorem IsPrimitiveHom.comp_convLog {D M : ℕ} (hM : 1 ≤ M) (hu : IsPoint u)
    (hx : IsPrimitiveHom u x) (f : C ⟶ H) (huf : u ≫ f = η[H]) :
    x ≫ convLog D M f = D • (x ≫ f) := by
  have h1 : (1 : Conv C H).hom = ε[C] ≫ η[H] := rfl
  have hs : (Conv.of f - 1).hom = f - ε[C] ≫ η[H] := rfl
  have hu0 : u ≫ (Conv.of f - 1).hom = 0 := by
    rw [hs, Preadditive.comp_sub, huf, reassoc_of% hu.counit, sub_self]
  have hx0 : x ≫ (Conv.of f - 1).hom = x ≫ f := by
    rw [hs, Preadditive.comp_sub, reassoc_of% (hx.comp_counit hu), Limits.zero_comp, sub_zero]
  have hu1 : ∀ k, u ≫ ((Conv.of f - 1) ^ (k + 1)).hom = 0 := by
    intro k
    have e : ((Conv.of f - 1) ^ (k + 1)).hom =
        Δ[C] ≫ (((Conv.of f - 1) ^ k).hom ⊗ₘ (Conv.of f - 1).hom) ≫ μ[H] := by
      rw [pow_succ, tensorHom_def_assoc]; rfl
    rw [e, reassoc_of% hu.comul, tensorHom_comp_tensorHom_assoc, hu0,
      MonoidalPreadditive.tensor_zero, Limits.zero_comp, Limits.comp_zero]
  have hx1 : ∀ k, x ≫ ((Conv.of f - 1) ^ (k + 2)).hom = 0 := by
    intro k
    rw [pow_succ, hx.comp_mul, hu0, hu1]
    simp
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  let φ : Conv C H →+ (X ⟶ H) := Preadditive.leftComp H x
  change φ (truncLog D (m + 1) (Conv.of f - 1)) = _
  rw [truncLog, map_sum, Finset.sum_range_succ', Finset.sum_eq_zero, zero_add, map_zsmul]
  · rw [zero_add, pow_one, pow_zero, _root_.one_mul, Nat.div_one, natCast_zsmul]
    exact congrArg (D • ·) hx0
  · intro k _
    rw [map_zsmul]
    exact (congrArg _ (hx1 k)).trans (zsmul_zero _)

end Fixed

/-- On a cocommutative bimonoid whose convolution powers `(id - η ε) ^ k` vanish for `k > N`, the
logarithm `E` of the identity takes primitive values and is multiplication by `D` on primitive
maps. In particular `E ∘ E = D • E`, so `E / D` is a projection onto the primitives as soon as
`D` is invertible. -/
theorem convLog_id_comp_self [IsCommComonObj H] {D N : ℕ} (hN : 1 ≤ N)
    (hD : ∀ k, 1 ≤ k → k ≤ 2 * N → k ∣ D) (hH : (Conv.of (𝟙 H) - 1) ^ (N + 1) = 0) :
    convLog D (2 * N) (𝟙 H) ≫ convLog D (2 * N) (𝟙 H) = D • convLog D (2 * N) (𝟙 H) := by
  rw [(isPrimitiveHom_convLog_of_pow_eq_zero hD (𝟙 H) hH).comp_convLog (by omega)
    (isPoint_one H) (𝟙 H) (Category.comp_id _), Category.comp_id]

end Log
end CategoryTheory
