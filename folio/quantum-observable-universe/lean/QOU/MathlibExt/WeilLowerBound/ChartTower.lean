import QOU.MathlibExt.RiemannRoch.Main
import QOU.MathlibExt.WeilLowerBound.GaloisAction

/-!
# Integral closures in a tower of rings

For commutative rings `R → F → E`, the integral closure of `R` in `E` is the integral
closure of the integral closure of `R` in `F`. Applied to `R = k[x]` and to the functions
regular at `∞`, it makes the charts of a function field `E` the integral closures of the charts
of any subfield `F`, so the Galois group of `E/F` acts on the charts of `E` with the charts of
`F` as invariants.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch

section tower

variable (R : Type*) [CommRing R] (F E : Type*) [CommRing F] [CommRing E] [Algebra R F] [Algebra R E]
  [Algebra F E] [IsScalarTower R F E]

/-- The inclusion of integral closures. -/
def inclIC : integralClosure R F →+* integralClosure R E where
  toFun x := ⟨algebraMap F E x, x.2.map (IsScalarTower.toAlgHom R F E)⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' x y := Subtype.ext (map_mul (algebraMap F E) (x : F) y)
  map_zero' := Subtype.ext (map_zero _)
  map_add' x y := Subtype.ext (map_add (algebraMap F E) (x : F) y)

instance algebraIC : Algebra (integralClosure R F) (integralClosure R E) := (inclIC R F E).toAlgebra

theorem algebraMap_IC_coe (x : integralClosure R F) :
    ((algebraMap (integralClosure R F) (integralClosure R E) x : integralClosure R E) : E) =
      algebraMap F E x := rfl

instance isScalarTower_IC : IsScalarTower (integralClosure R F) (integralClosure R E) E :=
  IsScalarTower.of_algebraMap_eq fun _ => rfl

instance isScalarTower_base_IC : IsScalarTower R (integralClosure R F) (integralClosure R E) :=
  IsScalarTower.of_algebraMap_eq fun r => Subtype.ext (by
    rw [algebraMap_IC_coe]
    exact IsScalarTower.algebraMap_apply R F E r)

instance isScalarTower_base_IC_field : IsScalarTower R (integralClosure R F) E :=
  IsScalarTower.of_algebraMap_eq fun r => by
    change algebraMap R E r = algebraMap F E (algebraMap R F r)
    exact IsScalarTower.algebraMap_apply R F E r

instance isIntegralClosure_IC : IsIntegralClosure (integralClosure R E) (integralClosure R F) E where
  algebraMap_injective := Subtype.val_injective
  isIntegral_iff {x} := by
    constructor
    · intro hx
      exact ⟨⟨x, isIntegral_trans (R := R) (A := integralClosure R F) x hx⟩, rfl⟩
    · rintro ⟨y, rfl⟩
      exact (y.2.tower_top (A := integralClosure R F))

/-- Scalars `k` act compatibly. -/
instance isScalarTower_scalars_IC (k : Type*) [CommRing k] [Algebra k R] [Algebra k F] [Algebra k E] [IsScalarTower k R F]
    [IsScalarTower k R E] [IsScalarTower k F E] :
    IsScalarTower k (integralClosure R F) (integralClosure R E) :=
  IsScalarTower.of_algebraMap_eq fun c => Subtype.ext (by
    change algebraMap k E c = algebraMap F E (algebraMap k F c)
    exact IsScalarTower.algebraMap_apply k F E c)

end tower

end RiemannRoch
