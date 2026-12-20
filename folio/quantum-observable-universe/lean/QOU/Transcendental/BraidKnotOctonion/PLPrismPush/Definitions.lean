import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 1 of 15: definitions

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush`: definitions the later steps use, with no archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

/-- The inequalities of the prism `[-1, 1] × polySet φ r`. -/
noncomputable def prismφ (φ : ι → E →ₗ[ℝ] ℝ) : Bool ⊕ ι → (ℝ × E) →ₗ[ℝ] ℝ
  | .inl true => LinearMap.fst ℝ ℝ E
  | .inl false => -LinearMap.fst ℝ ℝ E
  | .inr i => (φ i).comp (LinearMap.snd ℝ ℝ E)

/-- Right-hand sides of the prism. -/
def prismr (r : ι → ℝ) : Bool ⊕ ι → ℝ
  | .inl _ => 1
  | .inr i => r i
end QOU.MathlibExt.PL
