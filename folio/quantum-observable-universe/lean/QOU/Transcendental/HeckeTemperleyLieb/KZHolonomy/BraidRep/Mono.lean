import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsTransportCompPerm
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.IsTransportOfCompPerm
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathCompMem
import HeckeTemperleyLieb.BraidGroup
import QOU.Core.KZHolonomyBraidRep
import QOU.Core.CutLimit

/-!
# `BraidRep`, step 1 of 5: `IsFlatOn.mono`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep`. Names and namespaces are unchanged.

Archimedean step: `IsFlatOn.mono`
-/

set_option autoImplicit false



open Set

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

omit [CompleteSpace A] in
lemma IsFlatOn.mono {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D D' : Set E}
    (h : IsFlatOn ω ω' D) (hD : D' ⊆ D) : IsFlatOn ω ω' D' :=
  ⟨fun y hy => h.hasFDerivAt y (hD hy), h.continuousOn.mono hD, fun y hy => h.flat y (hD hy)⟩

variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

end KZHolonomy
