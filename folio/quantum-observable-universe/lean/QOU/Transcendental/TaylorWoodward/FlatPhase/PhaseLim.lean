/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.ArccosSign

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `phase_lim`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- the sum of the lengths of the edges where the exterior angle is `π` -/
def foldSum (p q r : ℝ) (y : EdgeSpace) : ℝ := foldTwice p q r y / 2

/-- the phase at a flat tetrahedron -/
theorem phase_lim {l : Filter ℝ} {z : ℝ → EdgeSpace} (hz : Tendsto z l (𝓝 y)) (F : Faces4 y) (g : gram y = 0) (S : Signs y p q r) :
    Tendsto (fun s => phase (z s)) l (𝓝 (Real.pi * foldSum p q r y)) := by
  have gv := gvol_flat (z := z) (l := l) (by have := (continuous_gram.tendsto y).comp hz; rwa [g] at this)
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := F.cont
  have k : ∀ {f : EdgeSpace → EdgeSpace} {v : ℝ} {x : EdgeSpace → ℝ}, Continuous x → ContinuousAt (fun y => edgeCos (f y)) y → edgeCos (f y) = v → (v = 1 ∨ v = -1) →
      Tendsto (fun s => x (z s) * edgeAngle (f (z s))) l (𝓝 (x y * (Real.pi * half v))) := fun hx h e hv => by
    rw [← arccos_sign hv, ← e]
    exact ((hx.tendsto y).comp hz).mul ((Real.continuous_arccos.tendsto _).comp (h.tendsto.comp hz))
  have t := ((((((k (f := id) (x := fun y => y.1) (by fun_prop) c1 S.c01 S.hp).add (k (x := fun y => y.2.1) (by fun_prop) c6 S.c23 (sign_mul S.hq S.hr))).add (k (x := fun y => y.2.2.1) (by fun_prop) c2 S.c02 S.hq)).add
    (k (x := fun y => y.2.2.2.1) (by fun_prop) c3 S.c12 S.hr)).add (k (x := fun y => y.2.2.2.2.1) (by fun_prop) c4 S.c03 (sign_mul S.hp S.hq))).add (k (x := fun y => y.2.2.2.2.2) (by fun_prop) c5 S.c13 (sign_mul S.hp S.hr))).sub (gv.const_mul 2)
  refine (t.congr fun s => ?_).trans (le_of_eq ?_)
  · rfl
  · congr 1; unfold foldSum foldTwice half; ring

end EdgeSpace

end

end QOU.TaylorWoodward
