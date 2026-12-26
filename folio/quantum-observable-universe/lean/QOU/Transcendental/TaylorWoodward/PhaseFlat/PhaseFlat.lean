/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseFlat.FlatFar

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `phase_flat`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem phase_flat {f a c : ℝ} (hf : 0 < f) (ha : 0 < a) (hc : 0 < c) (h1 : f < a + c) (h2 : a < f + c) (h3 : c < f + a) :
    Tendsto (fun x => phase (x, f, a, a, c, c)) (𝓝[>] 0) (𝓝 (Real.pi * (f + a + c))) := by
  have t : 0 < triDet f a c := triDet_pos hf ha hc h1 h2 h3
  have i0 : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) := tendsto_id.mono_left nhdsWithin_le_nhds
  have t1 : Tendsto (fun x => x * edgeAngle (x, f, a, a, c, c)) (𝓝[>] 0) (𝓝 0) := by
    refine squeeze_zero_norm (fun x => ?_) (by simpa using (i0.abs.mul_const Real.pi))
    rw [Real.norm_eq_abs, abs_mul]; exact mul_le_mul_of_nonneg_left (th_bdd _) (abs_nonneg _)
  have t2 := flat_far t
  have t3 : Tendsto (fun x => edgeAngle (swap12 (x, f, a, a, c, c))) (𝓝[>] 0) (𝓝 (Real.pi / 2)) :=
    thin (s := fun x => Real.cosh x - 1) (k := Real.cosh c - Real.cosh a * Real.cosh f) ha t (fun _ => rfl)
      (fun x => by simp only [angleTop, angleNum, swap12, Real.cosh_zero]; ring) (fun x => by simp only [faceProd, triDet, swap12]; ring)
  have t4 : Tendsto (fun x => edgeAngle (swap02 (x, f, a, a, c, c))) (𝓝[>] 0) (𝓝 (Real.pi / 2)) :=
    thin (s := fun x => Real.cosh x - 1) (k := Real.cosh c - Real.cosh a * Real.cosh f) ha t (fun _ => rfl)
      (fun x => by simp only [angleTop, angleNum, swap02, Real.cosh_zero]; ring) (fun x => by simp only [faceProd, triDet, swap02]; ring)
  have t5 : Tendsto (fun x => edgeAngle (first03 (x, f, a, a, c, c))) (𝓝[>] 0) (𝓝 (Real.pi / 2)) :=
    thin (s := fun x => Real.cosh x - 1) (k := Real.cosh a - Real.cosh c * Real.cosh f) hc t (fun _ => rfl)
      (fun x => by simp only [angleTop, angleNum, first03, swap12, swap23, Real.cosh_zero]; ring)
      (fun x => by simp only [faceProd, triDet, first03, swap12, swap23]; ring)
  have t6 : Tendsto (fun x => edgeAngle (first13 (x, f, a, a, c, c))) (𝓝[>] 0) (𝓝 (Real.pi / 2)) :=
    thin (s := fun x => Real.cosh x - 1) (k := Real.cosh a - Real.cosh c * Real.cosh f) hc t (fun _ => rfl)
      (fun x => by simp only [angleTop, angleNum, first13, swap02, swap23, Real.cosh_zero]; ring)
      (fun x => by simp only [faceProd, triDet, first13, swap02, swap23]; ring)
  have g : Tendsto (fun x : ℝ => gram (x, f, a, a, c, c)) (𝓝[>] 0) (𝓝 0) := by
    have k : Continuous fun x : ℝ => gram (x, f, a, a, c, c) := by unfold gram; fun_prop
    have := (k.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
    rwa [show gram (0, f, a, a, c, c) = 0 by simp only [gram, Real.cosh_zero]; ring] at this
  have := (((((t1.add (t2.const_mul f)).add (t3.const_mul a)).add (t4.const_mul a)).add (t5.const_mul c)).add (t6.const_mul c)).sub
    ((gvol_flat g).const_mul 2)
  refine (this.congr fun x => rfl).trans (le_of_eq ?_)
  congr 1; ring

end EdgeSpace

end

end QOU.TaylorWoodward
