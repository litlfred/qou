import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.PairDiffApply

/-!
# `KZForm`, step 3 of 13: `pairDiff_self`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 pairDiff_self
-/

open Equiv Finset
namespace KZHolonomy
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

@[simp] lemma pairDiff_self (a : Fin n) : pairDiff a a = 0 := sub_self _

end KZHolonomy
