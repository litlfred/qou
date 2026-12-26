/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics

`IsPhase Φ`: the function `Φ` is symmetric in the vertices, its derivative in the first edge is the exterior angle,
and it has the flat value on isosceles tetrahedra. `Good Φ S p`: the normalised symbols with labels in `S`
and edge lengths nearLabels `p` are close to the cosine.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

/-- the function in the phase -/
structure IsPhase (Φ : EdgeSpace → ℝ) : Prop where
  deriv : ∀ y ∈ tetDom, HasDerivAt (fun s => Φ (shift y s)) (edgeAngle y) 0
  s12 : ∀ y ∈ tetDom, Φ (swap12 y) = Φ y
  s01 : ∀ y ∈ tetDom, Φ (swap01 y) = Φ y
  s23 : ∀ y ∈ tetDom, Φ (swap23 y) = Φ y
  flat : ∀ f a c : ℝ, 0 < f → 0 < a → 0 < c → f < a + c → a < f + c → c < f + a →
    Tendsto (fun x => Φ (x, f, a, a, c, c)) (𝓝[>] 0) (𝓝 (Real.pi * (f + a + c)))

namespace EdgeSpace

/-- absolute values of the last five coordinates -/
def absE (y : EdgeSpace) : EdgeSpace := (y.1, |y.2.1|, |y.2.2.1|, |y.2.2.2.1|, |y.2.2.2.2.1|, |y.2.2.2.2.2|)

theorem triDet_abs (x a b : ℝ) : triDet x |a| |b| = triDet x a b := by unfold triDet; rw [Real.cosh_abs, Real.cosh_abs]

end EdgeSpace

end

end QOU.TaylorWoodward
