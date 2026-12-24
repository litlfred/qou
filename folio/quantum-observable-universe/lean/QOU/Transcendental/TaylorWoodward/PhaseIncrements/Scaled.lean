/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.CosShift

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `scaled`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section combine

variable {ι : Type*} {l : Filter ι}

theorem scaled {A U b k : ι → ℝ} {a κ : ℝ} (ha : a ≠ 0) (hA : Tendsto A l (𝓝 a)) (hk : Tendsto k l (𝓝 κ))
    (hU : Tendsto (fun i => A i * U i - b i) l (𝓝 0)) (hb : ∀ i, |b i| ≤ 1) :
    Tendsto (fun i => a * (k i * U i) - κ * b i) l (𝓝 0) := by
  have r : Tendsto (fun i => a * k i / A i) l (𝓝 κ) := by
    have := (hk.const_mul a).div hA ha
    rwa [mul_div_cancel_left₀ _ ha] at this
  have r' : Tendsto (fun i => a * k i / A i - κ) l (𝓝 0) := by simpa using r.sub_const κ
  have := (r.mul hU).add (bdd_mul_zero r' hb)
  rw [mul_zero, add_zero] at this
  refine this.congr' ?_
  filter_upwards [hA.eventually_ne ha] with i hi
  field_simp; ring

end combine

end

end QOU.TaylorWoodward
