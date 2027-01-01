import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.QuadNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Dot4LtOne

/-!
# The linking integrals on the 3-sphere: `integrable_mixedF`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `integrable_mixedF`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

section Curves

variable {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)

include hγ hη hd

lemma integrable_mixedF : Integrable (fun q : ℝ × ℝ × ℝ => mixedF γ η (q, deriv (fun s => (γ s).v) q.2.1, deriv (fun t => (η t).v) q.2.2))
    (coneMeas a b) := by
  have hx := hγ.closed4
  have hy := hη.closed4
  obtain ⟨B₁, h1⟩ := hx.ae_reg
  obtain ⟨B₂, h2⟩ := hy.ae_reg
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hK : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  refine integrable_vel (μ := coneMeas a b) hK ?_ (U := fun q => deriv (fun s => (γ s).v) q.2.1) (V := fun q => deriv (fun t => (η t).v) q.2.2)
    ((measurable_deriv _).comp (by fun_prop)) ((measurable_deriv _).comp (by fun_prop)) (B := max B₁ B₂) ?_ ?_
  · filter_upwards [q1.ae (hm 1), q2.ae (q3.ae (hm a)), q2.ae (q4.ae (hm b))] with q h3 h4 h5
    exact ⟨Ioc_subset_Icc_self h3, Ioc_subset_Icc_self h4, Ioc_subset_Icc_self h5⟩
  · filter_upwards [q2.ae (q3.ae h1), q2.ae (q4.ae h2)] with q h3 h4
    exact ⟨h3.2.trans (le_max_left _ _), h4.2.trans (le_max_right _ _)⟩
  · have cx : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => (γ m.1.2.1).v) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hx.cont.comp (by fun_prop) fun m hm => hm.1.2.1
    have cy : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => (η m.1.2.2).v) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
      hy.cont.comp (by fun_prop) fun m hm => hm.1.2.2
    have cd := fun {f g : (ℝ × ℝ × ℝ) × E4 × E4 → E4} (hf : ContinuousOn f ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ))
        (hg : ContinuousOn g ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ)) =>
      continuous_dot4.comp_continuousOn (f := fun m => (f m, g m)) (hf.prodMk hg)
    have cq : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1)
        ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by
      unfold quad
      exact ContinuousOn.sub (by fun_prop) (ContinuousOn.mul (by fun_prop) (cd cx cy))
    have n : ∀ m ∈ (Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ (univ : Set (E4 × E4)), quad (dot4 (γ m.1.2.1).v (η m.1.2.2).v) m.1.1 ≠ 0 :=
      fun m hm => quad_ne (dot4_lt_one (hd _ hm.1.2.1 _ hm.1.2.2)) hm.1.1
    have c1 : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.2.1) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by fun_prop
    have c2 : ContinuousOn (fun m : (ℝ × ℝ × ℝ) × E4 × E4 => m.2.2) ((Icc (0 : ℝ) 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) := by fun_prop
    exact (((ContinuousOn.mul (by fun_prop) ((cd c1 cy).mul (cd cx c2)))).div (cq.pow 2) fun m hm => pow_ne_zero 2 (n m hm)).add
      ((cd c1 c2).div cq n)

end Curves

end QOU.FluidDynamics.S3
