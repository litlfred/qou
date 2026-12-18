import QOU.PreTranscription.T0KinkLemma
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Stage `T2`: the kink lemma turns a partial-trace scalar into a twist scalar (scope (a), Conditional)

`T0KinkLemma.ptrRight_braiding_eq_twist` proves `ptr_V β_{V,V} = θ_V` for `pivotalOfRibbon`
(nothing assumed).  Hence any computation that the quantum partial trace of the braiding on `V ⊗ V`
is a scalar `s • 𝟙_V` *in the category* is a computation of the twist.  The explicit matrix-model
statement of PR 13751 (`UqSl3DrinfeldU.ribbon_twist`: partial trace of the Jimbo braiding on `W ⊗ W`
is `t⁸ • 1`, conventions as stated there) is exactly such a hypothesis once the matrix model is
realised as a category.  That realisation is **not done here**; this file proves only the transfer.
No `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2KinkWeightTwist

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt QOU.MathlibExt
open QOU.PreTranscription.T0BraidClosureMarkov QOU.PreTranscription.T0KinkLemma

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [BraidedCategory C] [BalancedCategory C]

/-- Transfer: if the partial trace of `β_{V,V}` is `s`, the twist of `V` is `s`. -/
theorem twist_eq_of_ptr (V : C) (s : V ⟶ V) (h : ptrRight (β_ V V).hom = s) :
    BalancedCategory.twist V = s := by
  rw [← ptrRight_braiding_eq_twist V]; exact h

/-- Scalar form, in a linear category: `ptr β_{V,V} = r • 𝟙` gives `θ_V = r • 𝟙`. -/
theorem twist_eq_smul_of_ptr {R : Type*} [CommRing R] [Preadditive C] [Linear R C] (V : C) (r : R)
    (h : ptrRight (β_ V V).hom = r • 𝟙 V) : BalancedCategory.twist V = r • 𝟙 V :=
  twist_eq_of_ptr V _ h

end QOU.PreTranscription.T2KinkWeightTwist
