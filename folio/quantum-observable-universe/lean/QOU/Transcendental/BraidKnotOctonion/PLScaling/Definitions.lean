import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 1 of 9: definitions

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling`: definitions the later steps use, with no archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.
-/

set_option autoImplicit false

/-!
# The scaling isotopy: a PL homeomorphism is PL isotopic to its cone at infinity
(issue #8902, Moise build part A)
-/

namespace QOU.MathlibExt.PL

open Set Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

section pres

variable {ι : Type} [Fintype ι] {κ : ι → Type} [∀ j, Fintype (κ j)]
  (φ : (j : ι) → κ j → E →ₗ[ℝ] ℝ) (r : (j : ι) → κ j → ℝ)

/-- The piece `{φ j i ≤ r j i}`. -/
def piece (j : ι) : Set E := {x | ∀ i, φ j i x ≤ r j i}

/-- Its recession cone `{φ j i ≤ 0}`. -/
def rcone (j : ι) : Set E := {x | ∀ i, φ j i x ≤ 0}
variable {φ r}
variable (A : ι → E →ᵃ[ℝ] E)

end pres

/-- The scaling family: `G x` at `s = 0`, else `s • f (s⁻¹ • x)`. -/
noncomputable def scalFun (f G : E → E) (s : ℝ) (x : E) : E :=
  if s = 0 then G x else s • f (s⁻¹ • x)
end QOU.MathlibExt.PL
