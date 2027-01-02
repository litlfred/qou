import BraidKnotOctonion.RibbonHeckeDimension

/-!
# The twist decides the loop value of a strand with two crossing eigenvalues

`RibbonHeckeDimension` treats the crossing with eigenvalues `q`, `-q⁻¹` over a field. Here `x` and
`y` are any elements of a commutative ring. In a ribbon category let `β² = (x + y) β - x y` for the
crossing of `V` with itself, let the twist of `V` be a unit `a`, and let `d` be the value of the loop.

* `two_eigenvalue_loop`: `(x + y) d = a + x y a⁻¹` on `V`.
* `two_twists`: if `a` and `b` both satisfy this equation for one `d`, then
  `(a - b) (a b - x y) = 0`.

*Proof.* Close the second strand of `β + x y β⁻¹ = x + y`. The crossing closes to the twist and its
inverse to the inverse twist.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RibbonTwoEigenvalueLoop

open CategoryTheory MonoidalCategory Category BraidedCategory QOU.MathlibExt
open _root_.MathlibExt

section Linear

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]
  [BalancedCategory C]

theorem ptr_add (X Y Y' : C) [ExactPairing Y Y'] (f g : X ⊗ Y ⟶ X ⊗ Y) :
    ptrTwistWith X Y Y' (f + g) = ptrTwistWith X Y Y' f + ptrTwistWith X Y Y' g := by
  simp [ptrTwistWith, ptrWith, monoidalComp, Preadditive.add_comp,
    MonoidalPreadditive.add_whiskerRight]

theorem ptr_smul (X Y Y' : C) [ExactPairing Y Y'] (r : R) (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrTwistWith X Y Y' (r • f) = r • ptrTwistWith X Y Y' f := by
  simp [ptrTwistWith, ptrWith, monoidalComp]

end Linear

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]
  [RightRigidCategory C] [RibbonCategory C]

/-- **The twist decides the loop value**: `(x + y) d = a + x y a⁻¹`. -/
theorem two_eigenvalue_loop (V : C) (x y d : R) (a : Rˣ)
    (hβ : (β_ V V).hom ≫ (β_ V V).hom = (x + y) • (β_ V V).hom - (x * y) • 𝟙 (V ⊗ V))
    (hθ : BalancedCategory.twist V = (a : R) • 𝟙 V)
    (hd : qDimTwistedWith V Vᘁ = d • 𝟙 (𝟙_ C)) :
    ((x + y) * d) • 𝟙 V = ((a : R) + x * y * (a⁻¹ : Rˣ)) • 𝟙 V := by
  have hinv : inv (BalancedCategory.twist V) = ((a⁻¹ : Rˣ) : R) • 𝟙 V := by
    apply IsIso.inv_eq_of_hom_inv_id
    rw [hθ]; simp [smul_smul]
  have h1 : (β_ V V).hom + (x * y) • (β_ V V).inv = (x + y) • 𝟙 (V ⊗ V) := by
    have e := congrArg (fun f => f ≫ (β_ V V).inv) hβ
    simp only [assoc, Iso.hom_inv_id, comp_id, Preadditive.sub_comp, Linear.smul_comp,
      id_comp] at e
    rw [e]; abel
  have h := congrArg (ptrTwistWith V V Vᘁ) h1
  rw [ptr_add, ptr_smul, ptr_smul, ptrTwistWith_braiding, ptrTwistWith_braiding_inv,
    ptrTwistWith_id, hd, hinv, hθ] at h
  rw [add_smul, mul_smul (x * y), h]
  simp [MonoidalLinear.whiskerLeft_smul, smul_smul]

/-- **Two twists for one loop value.** -/
theorem two_twists (x y d : R) (a b : Rˣ) (ha : (x + y) * d = a + x * y * (a⁻¹ : Rˣ))
    (hb : (x + y) * d = b + x * y * (b⁻¹ : Rˣ)) :
    ((a : R) - b) * (a * b - x * y) = 0 := by
  have ea := a.mul_inv
  have eb := b.mul_inv
  linear_combination (a * b : R) * (hb - ha) - x * y * (b : R) * ea + x * y * (a : R) * eb

end QOU.BraidKnot.RibbonTwoEigenvalueLoop
