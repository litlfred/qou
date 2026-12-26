import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.EventuallyStereoClose
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `eventually_link_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `eventually_link_eq`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Linking numbers do not change under small changes of one curve.** -/
theorem eventually_link_eq {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t)
    {p : S3} (hp : ∀ s ∈ Icc (0 : ℝ) 1, γ s ≠ p) (hp' : ∀ s ∈ Icc (0 : ℝ) 1, η s ≠ p) {C : ℕ → ℝ → S3} (cC : ∀ n, S3.ClosedCurve 1 (C n))
    (hC : ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε) :
    ∀ᶠ n in atTop, (∀ s ∈ Icc (0 : ℝ) 1, C n s ≠ p) ∧ link p 1 1 (C n) η = link p 1 1 γ η := by
  have c1 := h.stereo hp
  have c2 := h'.stereo hp'
  obtain ⟨δ, hδ, hb⟩ : ∃ δ > 0, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, δ ≤ ‖stereo p (γ s) - stereo p (η t)‖ := by
    obtain ⟨q, hq, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn (s := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ⟨(0, 0), by simp⟩
      (f := fun q => ‖stereo p (γ q.1) - stereo p (η q.2)‖)
      ((c1.cont.comp continuousOn_fst fun q hq => hq.1).sub (c2.cont.comp continuousOn_snd fun q hq => hq.2)).norm
    refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 fun e => hd _ hq.1 _ hq.2 (stereo_inj (hp _ hq.1) (hp' _ hq.2) e)), fun s hs t ht => hm (a := (s, t)) ⟨hs, ht⟩⟩
  filter_upwards [eventually_stereo_close h hp hC (half_pos hδ)] with n hn
  refine ⟨fun s hs => (hn s hs).1, ?_⟩
  exact (gaussInt_eq_of_close c1 ((cC n).stereo fun s hs => (hn s hs).1) c2 c2 hb (fun s hs => (hn s hs).2)
    fun t _ => by rw [sub_self, norm_zero]; exact half_pos hδ).symm

end QOU.TripleLinking
