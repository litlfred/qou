import QOU.MassTheory.BridgeAHeckeNStrand

/-!
# A braid word is a natural operator on copies of a particle

For a braided category `C`, `copies C n` sends a particle `X` to `n + 1` copies of `X`. Every braid
acts on the copies (`BridgeAHeckeNStrand.monodromyN`). `word` shows that this action is natural in
`X`: a process `g : X ⟶ Y` applied to every copy commutes with every braid. So a particle given by
a braid word on `n + 2` strands is a natural automorphism of `copies C (n + 1)`, and the word is
its form in the crossings.

-- Ref: [joyal1993] braided tensor categories
-/

set_option autoImplicit false

namespace QOU.StandardModel.BraidWordNatural

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.Braid QOU.MassTheory.BridgeAHeckeNStrand

variable (C : Type*) [Category C] [MonoidalCategory C]

variable {C} in
/-- A process applied to every copy. -/
def copyMap {X Y : C} (g : X ⟶ Y) : (n : ℕ) → (tpow X n ⟶ tpow Y n)
  | 0 => g
  | n + 1 => g ⊗ₘ copyMap g n

/-- `n + 1` copies of a particle. -/
def copies (n : ℕ) : C ⥤ C where
  obj X := tpow X n
  map g := copyMap g n
  map_id X := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [copyMap, ih]; exact id_tensorHom_id _ _
  map_comp f g := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [copyMap, ih]; exact (tensorHom_comp_tensorHom _ _ _ _).symm

variable [BraidedCategory C]
variable {C}

theorem cross_natural {X Y : C} (g : X ⟶ Y) : ∀ n i : ℕ,
    copyMap g (n + 1) ≫ crossN Y n i = crossN X n i ≫ copyMap g (n + 1)
  | 0, _ => BraidedCategory.braiding_naturality g g
  | m + 1, 0 => by
      rw [crossN_succ_zero, crossN_succ_zero]
      change (g ⊗ₘ (g ⊗ₘ copyMap g m)) ≫ _ = _ ≫ (g ⊗ₘ (g ⊗ₘ copyMap g m))
      rw [associator_inv_naturality_assoc, Category.assoc, Category.assoc,
        ← associator_naturality, ← tensorHom_id, ← tensorHom_id,
        tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
        BraidedCategory.braiding_naturality, Category.comp_id, Category.id_comp]
  | m + 1, i + 1 => by
      rw [crossN_succ_succ, crossN_succ_succ]
      change (g ⊗ₘ copyMap g (m + 1)) ≫ _ = _ ≫ (g ⊗ₘ copyMap g (m + 1))
      rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
        cross_natural g m i, Category.comp_id, Category.id_comp]

/-- **Every braid commutes with every process applied to all copies.** -/
theorem braid_natural {X Y : C} (g : X ⟶ Y) (n : ℕ) (b : BraidGroup (n + 1)) :
    copyMap g (n + 1) ≫ (monodromyN Y n b).asIso.hom = (monodromyN X n b).asIso.hom ≫ copyMap g (n + 1) := by
  induction b using PresentedGroup.induction_on with
  | _ w =>
  induction w using FreeGroup.induction_on with
  | one =>
      change _ ≫ (monodromyN Y n 1).asIso.hom = (monodromyN X n 1).asIso.hom ≫ _
      rw [map_one, map_one]
      exact (Category.comp_id _).trans (Category.id_comp _).symm
  | of i =>
      have := cross_natural g n i
      rw [← monodromyN_σ, ← monodromyN_σ] at this
      exact this
  | inv_of i _ =>
      have := cross_natural g n i
      rw [← monodromyN_σ, ← monodromyN_σ] at this
      change _ ≫ (monodromyN Y n (σ i)⁻¹).asIso.hom = (monodromyN X n (σ i)⁻¹).asIso.hom ≫ _
      rw [map_inv, map_inv]
      change _ ≫ (monodromyN Y n (σ i)).asIso.inv = (monodromyN X n (σ i)).asIso.inv ≫ _
      rw [Iso.comp_inv_eq, Category.assoc, this, Iso.inv_hom_id_assoc]
  | mul x y hx hy =>
      let bx : BraidGroup (n + 1) := PresentedGroup.mk (braidRelators (n + 1)) x
      let by_ : BraidGroup (n + 1) := PresentedGroup.mk (braidRelators (n + 1)) y
      have hmk : (PresentedGroup.mk (braidRelators (n + 1)) (x * y) : BraidGroup (n + 1)) = bx * by_ :=
        map_mul (PresentedGroup.mk (braidRelators (n + 1))) x y
      change copyMap g (n + 1) ≫ (monodromyN Y n (PresentedGroup.mk (braidRelators (n + 1)) (x * y))).asIso.hom =
        (monodromyN X n (PresentedGroup.mk (braidRelators (n + 1)) (x * y))).asIso.hom ≫ copyMap g (n + 1)
      rw [hmk, map_mul, map_mul]
      change _ ≫ ((monodromyN Y n by_).asIso.hom ≫ (monodromyN Y n bx).asIso.hom)
        = ((monodromyN X n by_).asIso.hom ≫ (monodromyN X n bx).asIso.hom) ≫ _
      rw [← Category.assoc, hy, Category.assoc, hx, Category.assoc]

variable (C) in
/-- **A braid word on `n + 2` strands is a natural automorphism of `n + 2` copies.** -/
noncomputable def word (n : ℕ) (b : BraidGroup (n + 1)) : copies C (n + 1) ≅ copies C (n + 1) :=
  NatIso.ofComponents (fun X => (monodromyN X n b).asIso) (fun g => braid_natural g n b)

/-- Composing words composes the natural operators, in the order of `Aut`. -/
theorem word_mul (n : ℕ) (b c : BraidGroup (n + 1)) : word C n (b * c) = word C n c ≪≫ word C n b := by
  ext X
  change (monodromyN X n (b * c)).asIso.hom = (monodromyN X n c).asIso.hom ≫ (monodromyN X n b).asIso.hom
  rw [map_mul]; rfl

end QOU.StandardModel.BraidWordNatural
