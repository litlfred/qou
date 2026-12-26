import MathlibExt.FibreCoendBraided
import MathlibExt.TannakaUniversal

/-!
# The Tannaka–Krein reconstruction theorem

`tannaka_krein_equivalence` collects the parts, for a faithful exact linear monoidal functor `T` from an
abelian `R`-linear monoidal category `C` to modules over a commutative ring `R`, with finitely generated
projective values: the monoidal equivalence of `C` with the finitely generated projective comodules over
the coend (`TannakaMonoidal`), the universal property of the coend (`TannakaUniversal`), the antipode
from duals (`FibreCoendAntipode`), and the universal form from a braiding (`FibreCoendBraided`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe t w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [Abelian C]
  [Linear R C] (T : C ⥤ ModuleCat.{w} R) [T.Monoidal]
  [∀ X, Module.Finite R (T.obj X)] [∀ X, Module.Projective R (T.obj X)]

/-- **Tannaka–Krein reconstruction**, over a commutative ring.

1. `C` is monoidally equivalent to the finitely generated projective comodules over `H = Coend T`, and
   the equivalence carries `T` to the forgetful functor.
2. Coactions of a bialgebra `B` on `T` correspond to bialgebra maps `H → B`.
3. If objects have duals, `H` has the antipode `S t_X(ψ, x) = t_{X^*}(x, ψ)`.
4. If `C` is braided, the braiding is given by a convolution invertible form `r` on `H`, for which `H` is
   coquasitriangular. -/
theorem tannaka_krein_equivalence [T.Additive] [T.Linear R] [PreservesFiniteLimits T]
    [PreservesFiniteColimits T] [T.Faithful] :
    ((compare (ofFunctor T)).IsEquivalence ∧ Nonempty (compare (ofFunctor T)).Monoidal ∧
      Nonempty (compare (ofFunctor T) ⋙ FGComodule.forget R (Coend (ofFunctor T)) ≅ T)) ∧
    (∀ (B : Type t) [Ring B] [Bialgebra R B] (c : FibreCoaction (ofFunctor T) B),
      ∃! f : Coend (ofFunctor T) →ₐc[R] B, ∀ X x,
        c.θ X x = (f : Coend (ofFunctor T) →ₗ[R] B).lTensor _ (coact X x)) ∧
    (∀ [RightRigidCategory C] (X : C) (ψ : Dual R ((ofFunctor T).obj X)) (x : (ofFunctor T).obj X),
      HopfAlgebra.antipode R (coeff X ψ x) = coeff Xᘁ ((pair X Xᘁ).flip x) (rep X Xᘁ ψ)) ∧
    (∀ [BraidedCategory C],
      let r : Dual R (Coend (ofFunctor T) ⊗[R] Coend (ofFunctor T)) := rForm
      (∀ (X Y : C) (x : (ofFunctor T).obj X) (y : (ofFunctor T).obj Y),
        br X Y (x ⊗ₜ y) = ∑ i, ∑ j,
          r (coeff X ((ofFunctor T).e' X i) x ⊗ₜ coeff Y ((ofFunctor T).e' Y j) y) •
            ((ofFunctor T).e Y j ⊗ₜ[R] (ofFunctor T).e X i)) ∧
      (conv r rInv = Coalgebra.counit (R := R) ∧ conv rInv r = Coalgebra.counit (R := R)) ∧
      (∀ a b c, r ((a * b) ⊗ₜ c) = LinearMap.mul' R R (TensorProduct.map
        (TensorProduct.curry r a) (TensorProduct.curry r b) (Coalgebra.comul (R := R) c))) ∧
      (∀ a b c, r (a ⊗ₜ (b * c)) = LinearMap.mul' R R (TensorProduct.map
        ((TensorProduct.curry r).flip c) ((TensorProduct.curry r).flip b)
        (Coalgebra.comul (R := R) a))) ∧
      ∀ t, TensorProduct.lid R _ (TensorProduct.map r (LinearMap.mul' R _)
          (Coalgebra.comul (R := R) t)) =
        TensorProduct.rid R _ (TensorProduct.map
          (LinearMap.mul' R _ ∘ₗ (TensorProduct.comm R _ _).toLinearMap) r
          (Coalgebra.comul (R := R) t))) :=
  ⟨⟨compare_isEquivalence (ofFunctor_isExact T) fun _ _ h =>
      T.map_injective (ModuleCat.hom_ext (LinearMap.ext h)),
    ⟨inferInstance⟩, ⟨NatIso.ofComponents fun _ => Iso.refl _⟩⟩,
    fun _ _ _ c => existsUnique_bialgHom c,
    fun X ψ x => antipode_coeff X ψ x,
    ⟨br_tmul, ⟨rForm_conv_rInv, rInv_conv_rForm⟩, rForm_mul_left, rForm_mul_right, rForm_comm⟩⟩

end MathlibExt.FibreCoend
