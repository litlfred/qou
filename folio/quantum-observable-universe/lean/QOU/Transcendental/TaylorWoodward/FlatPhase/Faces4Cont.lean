/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4First23

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.cont`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.cont (F : Faces4 y) : ContinuousAt edgeCos y ∧ ContinuousAt (fun y => edgeCos (EdgeSpace.swap12 y)) y ∧ ContinuousAt (fun y => edgeCos (EdgeSpace.swap02 y)) y ∧
    ContinuousAt (fun y => edgeCos (EdgeSpace.first03 y)) y ∧ ContinuousAt (fun y => edgeCos (EdgeSpace.first13 y)) y ∧ ContinuousAt (fun y => edgeCos (EdgeSpace.first23 y)) y := by
  have k : ∀ {f : EdgeSpace → EdgeSpace}, Continuous f → f y ∈ faceDom → ContinuousAt (fun y => edgeCos (f y)) y := fun hf h =>
    ContinuousAt.comp (g := edgeCos) (contDiffAt_csF (n := 0) h).continuousAt hf.continuousAt
  exact ⟨k continuous_id F.dom, k (by unfold EdgeSpace.swap12; fun_prop) F.swap12, k (by unfold EdgeSpace.swap02; fun_prop) F.swap02,
    k (by unfold EdgeSpace.first03 EdgeSpace.swap12 swap23; fun_prop) F.first03, k (by unfold EdgeSpace.first13 EdgeSpace.swap02 swap23; fun_prop) F.first13,
    k (by unfold EdgeSpace.first23 EdgeSpace.swap12 EdgeSpace.swap02 swap23; fun_prop) F.first23⟩

end EdgeSpace

end

end QOU.TaylorWoodward
