/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.DerivOfShift

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `phase_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

variable {Φ : EdgeSpace → ℝ}

/-- **The phase of an isosceles tetrahedron.** -/
theorem phase_eq (H : IsPhase Φ) {x : ℝ} {q : ℝ × ℝ × ℝ} (h : toEdge (x, q) ∈ tetDom) :
    Φ (toEdge (x, q)) = flatPhase (x, q) := by
  set g : ℝ → ℝ := fun t => Φ (toEdge (t, q)) - flatPhase (t, q) with hg
  have x0 : 0 < x := h.1.1
  have D : ∀ t, 0 < t → t ≤ x → HasDerivAt g 0 t := fun t t0 tx => by
    have m := shorten_mem h t0 tx
    have d1 : HasDerivAt (fun u => Φ (toEdge (u, q))) (edgeAngle (toEdge (t, q))) t := deriv_of_shift (F := fun y => Φ (toEdge y)) (H.deriv _ m)
    have d2 := deriv_of_shift (flatPhase_deriv (shorten h t0.le tx).1)
    rw [th_iso (y := (t, q)) t0] at d1
    have := d1.sub d2
    rwa [sub_self] at this
  have const : ∀ t, 0 < t → t ≤ x → g x = g t := fun t t0 tx =>
    constant_of_has_deriv_right_zero (a := t) (b := x) (f := g)
      (fun s hs => (D s (t0.trans_le hs.1) hs.2).continuousAt.continuousWithinAt)
      (fun s hs => (D s (t0.trans_le hs.1) hs.2.le).hasDerivWithinAt) x (right_mem_Icc.2 tx)
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, -⟩ := id h
  have tr := triangle_of_triDet e2 e3 e5 t3
  have l1 := H.flat _ _ _ e2 e3 e5 tr.1 tr.2.1 tr.2.2
  have l2 : Tendsto (fun t => flatPhase (t, q)) (𝓝[>] 0) (𝓝 (flatPhase (0, q))) :=
    (deriv_of_shift (flatPhase_deriv (shorten h le_rfl x0.le).1)).continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have l3 : Tendsto g (𝓝[>] 0) (𝓝 0) := by
    have := l1.sub l2
    rw [flatPhase_zero] at this
    change Tendsto g (𝓝[>] 0) (𝓝 (Real.pi * (q.1 + q.2.1 + q.2.2) - Real.pi * (q.1 + q.2.1 + q.2.2))) at this
    rwa [sub_self] at this
  have l4 : Tendsto g (𝓝[>] 0) (𝓝 (g x)) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ioc_mem_nhdsGT x0] with t ht
    exact const t ht.1 ht.2
  have := tendsto_nhds_unique l4 l3
  exact sub_eq_zero.1 this

end IsoSpace

end

end QOU.TaylorWoodward
