import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.FlatTransportEqOfEndpoints

/-!
# `Flat2D`, step 1 of 15: `form_apply`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 form_apply
-/

set_option autoImplicit false

namespace QOU.KZ.Flat2D

open Set Filter Topology _root_.KZHolonomy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- `S` solves `∂_a S = Ωa S`, `∂_b S = Ωb S` at every point of `D`. -/
def IsSol2 (Ωa Ωb S : ℝ × ℝ → R) (D : Set (ℝ × ℝ)) : Prop :=
  ∀ p ∈ D, HasDerivAt (fun a => S (a, p.2)) (Ωa p * S p) p.1 ∧
           HasDerivAt (fun b => S (p.1, b)) (Ωb p * S p) p.2

/-- The connection form `v ↦ v.1 • fa p + v.2 • fb p`. -/
noncomputable def form (fa fb : ℝ × ℝ → R) (p : ℝ × ℝ) : ℝ × ℝ →L[ℝ] R :=
  (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight (fa p) +
    (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight (fb p)

omit [CompleteSpace R] in
@[simp] theorem form_apply (fa fb : ℝ × ℝ → R) (p v : ℝ × ℝ) :
    form fa fb p v = v.1 • fa p + v.2 • fb p := rfl

end QOU.KZ.Flat2D
