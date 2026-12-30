import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `eventually_stereo_close`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `eventually_stereo_close`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Stereographic images of uniformly close curves are uniformly close. -/
lemma eventually_stereo_close {γ : ℝ → S3} (h : S3.ClosedCurve 1 γ) {p : S3} (hp : ∀ s ∈ Icc (0 : ℝ) 1, γ s ≠ p) {C : ℕ → ℝ → S3}
    (hC : ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, C n s ≠ p ∧ ‖stereo p (C n s) - stereo p (γ s)‖ < ε := by
  let f : E4 → E3 := fun x i => comp (-p.v) x i / (1 - inner ℝ p.v x)
  have cf : ContinuousOn f {x | 1 - inner ℝ p.v x ≠ 0} := by
    refine continuousOn_pi.2 fun i => ContinuousOn.div ?_ (by fun_prop) fun x hx => hx
    have : Continuous fun x : E4 => comp (-p.v) x i := by
      fin_cases i <;> simp only [comp] <;> fun_prop
    exact this.continuousOn
  have ho : IsOpen {x : E4 | 1 - inner ℝ p.v x ≠ 0} := isOpen_ne_fun (by fun_prop) continuous_const
  have hK : IsCompact ((fun s => (γ s).v) '' Icc (0 : ℝ) 1) := isCompact_Icc.image_of_continuousOn h.cont
  have ne : ∀ {x : S3}, x ≠ p ↔ 1 - inner ℝ p.v x.v ≠ 0 := fun {x} => by
    rw [sub_ne_zero, ne_comm (a := (1 : ℝ)), not_iff_not, inner_eq_one_iff_of_norm_eq_one p.norm_v x.norm_v]
    exact ⟨fun h => by rw [h], fun h => S3.ext h.symm⟩
  have hs : (fun s => (γ s).v) '' Icc (0 : ℝ) 1 ⊆ {x | 1 - inner ℝ p.v x ≠ 0} := by
    rintro _ ⟨s, hs, rfl⟩; exact ne.1 (hp s hs)
  obtain ⟨δ, hδ, hd⟩ := hK.exists_cthickening_subset_open ho hs
  have hT : IsCompact (Metric.cthickening δ ((fun s => (γ s).v) '' Icc (0 : ℝ) 1)) := hK.cthickening
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuousOn_iff.1 (hT.uniformContinuousOn_of_continuous (cf.mono hd)) ε hε
  filter_upwards [hC (min δ (η / 2)) (lt_min hδ (half_pos hη))] with n hn s hs'
  have m0 : (γ s).v ∈ (fun s => (γ s).v) '' Icc (0 : ℝ) 1 := ⟨s, hs', rfl⟩
  have m1 : (C n s).v ∈ Metric.cthickening δ ((fun s => (γ s).v) '' Icc (0 : ℝ) 1) :=
    Metric.mem_cthickening_of_dist_le _ _ _ _ m0 (by rw [dist_eq_norm]; exact (hn s hs').trans (min_le_left _ _))
  refine ⟨ne.2 (hd m1), ?_⟩
  have := hu _ m1 _ (Metric.self_subset_cthickening _ m0) (by
    rw [dist_eq_norm]; exact ((hn s hs').trans (min_le_right _ _)).trans_lt (half_lt_self hη))
  rwa [dist_eq_norm] at this

end QOU.TripleLinking
