import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.EventuallySplit
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoAOf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoBOf

/-!
# The critical point depends continuously on the colours: `tendsto_crit`

A step of `CriticalContinuity.lean`.

Archimedean step: T3 tendsto_crit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

/-- **The critical point depends continuously on the colours.** -/
theorem tendsto_crit {ι : Type*} {l : Filter ι} {η : ι → Fin 6 → ℝ} {θ : Fin 6 → ℝ} {Y : ι → ℝ}
    {x : ℝ} (hη : Tendsto η l (𝓝 θ)) (hθ : IsHyperbolicType θ)
    (hx : Split (aOf θ x) (bOf θ x)) (hc : Crit (aOf θ x) (bOf θ x))
    (hY : ∀ᶠ n in l, Split (aOf (η n) (Y n)) (bOf (η n) (Y n)) ∧
      Crit (aOf (η n) (Y n)) (bOf (η n) (Y n))) : Tendsto Y l (𝓝 x) := by
  have hop : ∀ᶠ y in 𝓝 x, Split (aOf θ y) (bOf θ y) := by
    obtain ⟨h1, h2⟩ := (split_iff hθ x).1 hx
    filter_upwards [eventually_all.2 fun i => eventually_gt_nhds (h1 i),
      eventually_all.2 fun j => eventually_lt_nhds (h2 j)] with y s1 s2
    exact (split_iff hθ y).2 ⟨s1, s2⟩
  have hpa : ∀ y, Tendsto (fun n => ∏ i, sin (aOf (η n) y i)) l (𝓝 (∏ i, sin (aOf θ y i))) :=
    fun y => tendsto_finset_prod _ fun i _ =>
      (continuous_sin.tendsto _).comp (tendsto_aOf hη tendsto_const_nhds i)
  have hpb : ∀ y, Tendsto (fun n => ∏ i, sin (bOf (η n) y i)) l (𝓝 (∏ i, sin (bOf θ y i))) :=
    fun y => tendsto_finset_prod _ fun i _ =>
      (continuous_sin.tendsto _).comp (tendsto_bOf hη tendsto_const_nhds i)
  have hcx : ∏ i, sin (aOf θ x i) = ∏ i, sin (bOf θ x i) := hc
  refine tendsto_order.2 ⟨fun u hu => ?_, fun u hu => ?_⟩
  · obtain ⟨y, hy, hyx⟩ := ((hop.filter_mono nhdsWithin_le_nhds).and
      (Ioo_mem_nhdsLT hu)).exists
    have hlt := prod_lt_of_lt hy hx hyx.2
    rw [hcx, mul_comm (∏ i, sin (bOf θ x i))] at hlt
    have hlt' := lt_of_mul_lt_mul_right hlt hx.prod_b.le
    filter_upwards [hY, eventually_split hη hy, (hpa y).eventually_lt (hpb y) hlt'] with n h1 h2 h3
    refine hyx.1.trans (lt_of_not_ge fun hle => ?_)
    rcases hle.lt_or_eq with hlt2 | heq
    · have h4 := prod_lt_of_lt h1.1 h2 hlt2
      rw [show ∏ i, sin (aOf (η n) (Y n) i) = ∏ i, sin (bOf (η n) (Y n) i) from h1.2,
        mul_comm] at h4
      exact lt_asymm h3 (lt_of_mul_lt_mul_right h4 h1.1.prod_b.le)
    · rw [← heq] at h3
      exact h3.ne h1.2
  · obtain ⟨y, hy, hyx⟩ := ((hop.filter_mono nhdsWithin_le_nhds).and
      (Ioo_mem_nhdsGT hu)).exists
    have hlt := prod_lt_of_lt hx hy hyx.1
    rw [hcx, mul_comm] at hlt
    have hlt' := lt_of_mul_lt_mul_right hlt hx.prod_b.le
    filter_upwards [hY, eventually_split hη hy, (hpb y).eventually_lt (hpa y) hlt'] with n h1 h2 h3
    refine (lt_of_not_ge fun hle => ?_ : Y n < y).trans hyx.2
    rcases hle.lt_or_eq with hlt2 | heq
    · have h4 := prod_lt_of_lt h2 h1.1 hlt2
      rw [show ∏ i, sin (aOf (η n) (Y n) i) = ∏ i, sin (bOf (η n) (Y n) i) from h1.2,
        mul_comm (∏ i, sin (bOf (η n) (Y n) i))] at h4
      exact lt_asymm h3 (lt_of_mul_lt_mul_right h4 h1.1.prod_b.le)
    · rw [heq] at h3
      exact h3.ne' h1.2

end QOU.HyperbolicVolume.TruncatedTetrahedron
