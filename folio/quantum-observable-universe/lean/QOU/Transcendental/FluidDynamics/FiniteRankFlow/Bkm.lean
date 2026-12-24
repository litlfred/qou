import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ExtendsOfBounded
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.NormSqLe
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Beale–Kato–Majda criterion at finite rank

The criterion on `ℝ³` is due to J. T. Beale, T. Kato and A. Majda, *Remarks on the breakdown
of smooth solutions for the 3-D Euler equations*, Comm. Math. Phys. 94 (1984).
-/

open Set MeasureTheory Filter
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **The Beale–Kato–Majda criterion at finite rank.** Let `D` be the vorticity map and
suppose the energy production is controlled by the vorticity,
`⟪F x, x⟫ ≤ C |D x| |x|²`. Then a solution on `[0, T)` extends past `T` if and only if the
time integral of `|D v|` over `[0, T)` is finite. -/
theorem bkm {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] {F : E → E}
    (hF : ContDiff ℝ 1 F) (D : E →L[ℝ] E') {C : ℝ}
    (hC : ∀ x, ⟪F x, x⟫ ≤ C * ‖D x‖ * ‖x‖ ^ 2) {v : ℝ → E} {T : ℝ} (hT : 0 < T)
    (hv : Solves F v (Ico 0 T)) :
    (∃ T' > T, ∃ w : ℝ → E, Solves F w (Icc 0 T') ∧ EqOn v w (Ico 0 T)) ↔
      IntegrableOn (fun t => ‖D (v t)‖) (Ico 0 T) := by
  constructor
  · rintro ⟨T', hT', w, hw, heq⟩
    have : IntegrableOn (fun t => ‖D (w t)‖) (Icc 0 T') :=
      (D.continuous.comp_continuousOn hw.continuousOn).norm.integrableOn_Icc
    refine (this.mono_set fun t ht => ⟨ht.1, (ht.2.trans hT').le⟩).congr_fun ?_ measurableSet_Ico
    exact fun t ht => by simp only [heq ht]
  · intro hint
    set g : ℝ → ℝ := fun t => ‖D (v t)‖
    set I := ∫ t in Ico 0 T, g t
    have hC' : ∀ x, ⟪F x, x⟫ ≤ |C| * ‖D x‖ * ‖x‖ ^ 2 := fun x => (hC x).trans <| by
      gcongr; exact le_abs_self C
    refine extends_of_bounded hF hT hv (R := Real.sqrt (Real.exp (2 * (|C| * I)) * ‖v 0‖ ^ 2)) ?_
    intro t ht
    have hsub : Icc 0 t ⊆ Ico 0 T := fun s hs => ⟨hs.1, hs.2.trans_lt ht.2⟩
    have hg : ContinuousOn g (Icc 0 t) :=
      (D.continuous.comp_continuousOn (hv.mono hsub).continuousOn).norm
    -- a continuous extension of `g`, so that its primitive is differentiable
    set e : ℝ → ℝ := IccExtend ht.1 ((Icc 0 t).restrict g)
    have he : Continuous e := (continuousOn_iff_continuous_restrict.mp hg).Icc_extend'
    have heg : ∀ s ∈ Icc 0 t, e s = g s := fun s hs => IccExtend_of_mem _ _ hs
    have hA : ∀ s ∈ Icc 0 t, HasDerivWithinAt (fun s => |C| * ∫ r in (0 : ℝ)..s, e r)
        (|C| * e s) (Icc 0 t) s := fun s _ =>
      ((intervalIntegral.integral_hasDerivAt_right (he.intervalIntegrable _ _)
        (he.stronglyMeasurableAtFilter _ _) he.continuousAt).const_mul _).hasDerivWithinAt
    have key := norm_sq_le (hv.mono hsub) hA
      (fun s hs => by rw [heg s hs]; exact hC' (v s)) (t := t) ⟨ht.1, le_rfl⟩
    apply Real.le_sqrt_of_sq_le
    refine key.trans ?_
    gcongr
    simp only [intervalIntegral.integral_same, mul_zero, sub_zero]
    gcongr
    rw [intervalIntegral.integral_congr (g := g) fun s hs => heg s (by rwa [uIcc_of_le ht.1] at hs),
      intervalIntegral.integral_of_le ht.1]
    exact setIntegral_mono_set hint (ae_of_all _ fun _ => norm_nonneg _)
      (HasSubset.Subset.eventuallyLE fun s hs => ⟨hs.1.le, hs.2.trans_lt ht.2⟩)

end QOU.FluidDynamics.FiniteRankFlow
