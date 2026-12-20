import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep.GenPathMem

/-!
# `BraidRep`, step 4 of 5: `continuousOn_genCoeff`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep`. Names and namespaces are unchanged.

Archimedean step: `continuousOn_genCoeff`
-/

set_option autoImplicit false

open Set
namespace KZHolonomy
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

omit [CompleteSpace A] in
lemma continuousOn_genCoeff (j : Fin m) :
    ContinuousOn (fun t => kzForm ρ κ c (genPath j t) (genPath' j t)) (Icc 0 1) :=
  continuousOn_transportCoeff
    (fun _ ht => ((kz_isFlatOn_region ρ κ c).hasFDerivAt _ (genPath_mem j ht)).continuousAt)
    (fun t _ => (hasDerivAt_genPath j t).continuousAt.continuousWithinAt)
    (continuous_genPath' j).continuousOn

end KZHolonomy
