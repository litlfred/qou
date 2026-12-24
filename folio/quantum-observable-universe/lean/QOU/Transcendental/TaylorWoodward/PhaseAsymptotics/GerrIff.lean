/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GerrEq

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `gerr_iff`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem gerr_iff (hp : p ∈ tetDom) (hN : Tendsto (fun i => pos (h i) (N i)) l (𝓝 p)) :
    Tendsto (fun i => gerr (Φ ∘ absE) (h i) (N i)) l (𝓝 0) ↔ Tendsto (fun i => serr Φ (h i) (N i)) l (𝓝 0) := by
  have d := tetDom_subset hp
  have a : Tendsto (fun i => waveAmp (pos (h i) (N i))) l (𝓝 (waveAmp p)) := (contDiffAt_amp (n := 0) d).continuousAt.tendsto.comp hN
  have a0 : waveAmp p ≠ 0 := (inv_pos.2 (Real.sqrt_pos.2 (sn_pos d))).ne'
  have ev := hN.eventually (isOpen_tetDom.mem_nhds hp)
  constructor
  · intro g
    have := (a.inv₀ a0).mul g
    rw [mul_zero] at this
    refine this.congr' ?_
    filter_upwards [ev, a.eventually_ne a0] with i hi h0
    rw [gerr_eq hi, inv_mul_cancel_left₀ h0]
  · intro g
    have := a.mul g
    rw [mul_zero] at this
    refine this.congr' ?_
    filter_upwards [ev] with i hi
    rw [gerr_eq hi]

end Lab

end

end QOU.TaylorWoodward
