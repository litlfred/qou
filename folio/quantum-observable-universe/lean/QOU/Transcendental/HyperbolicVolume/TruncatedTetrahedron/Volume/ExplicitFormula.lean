import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ExplicitFormula.RateHalf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ExplicitFormula.TwoVolEqRateOfNe

/-!
# The volume formula for the explicit truncated tetrahedron

Along the segment from the regular octahedron, twice the volume and the largest value of the growth
rate have the same derivative, and they agree at the octahedron. So they agree everywhere.

The other steps are in the modules of `ExplicitFormula/`, one theorem in each.

Archimedean step: T3 twoVol_eq_rate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky QOU.Archimedean.FiveTermProof

/-- **The volume formula for the explicit truncated tetrahedron.** -/
theorem twoVol_eq_rate {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ)
    {x : ℝ} (hx : Split (aOf θ x) (bOf θ x)) (hc : Crit (aOf θ x) (bOf θ x)) :
    twoVol (angle θ) = rate (aOf θ x) (bOf θ x) := by
  set η : ℝ → Fin 6 → ℝ := fun t e => (1 - t) * θ e + t * (11 / 20) with hη
  have hyp : ∀ t, 0 ≤ t → t ≤ 1 → IsHyperbolicType (η t) := fun t h0 h1 =>
    h.combine (isHyperbolicType_const (c := 11 / 20) (by norm_num) (by norm_num)) h0 h1
  have hcη : Continuous η := continuous_pi fun e => by fun_prop
  have hη0 : η 0 = θ := funext fun e => by simp [hη]
  have hlim : Tendsto η (𝓝[>] 0) (𝓝 θ) := by
    have := (hcη.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
    rwa [hη0] at this
  have hex : ∀ t, ∃ y, 0 ≤ t → t ≤ 1 → Split (aOf (η t) y) (bOf (η t) y) ∧
      Crit (aOf (η t) y) (bOf (η t) y) := fun s => by
    by_cases hs : 0 ≤ s ∧ s ≤ 1
    · obtain ⟨y, hy⟩ := exists_crit (hyp s hs.1 hs.2)
      exact ⟨y, fun _ _ => hy⟩
    · exact ⟨0, fun h0 h1 => absurd ⟨h0, h1⟩ hs⟩
  choose Y hY using hex
  have hI : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t ∧ t < 1 := Ioo_mem_nhdsGT one_pos
  have hne : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ e, η t e ≠ 1 / 2 := eventually_all.2 fun e => by
    by_cases he : θ e = 1 / 2
    · filter_upwards [hI] with t ht h1
      simp only [hη, he] at h1
      linarith [ht.1]
    · exact ((tendsto_pi_nhds.1 hlim) e).eventually_ne he
  have l1 : Tendsto (fun t => twoVol (angle (η t))) (𝓝[>] 0) (𝓝 (twoVol (angle θ))) := by
    refine tendsto_twoVol ?_ (isAngles_of_hyperbolic h)
      (hI.mono fun t ht => isAngles_of_hyperbolic (hyp t ht.1.le ht.2.le))
    exact tendsto_pi_nhds.2 fun e =>
      ((((tendsto_pi_nhds.1 hlim) e).sub_const (1 / 2)).const_mul (2 * π)).abs
  have l2 := tendsto_rate hlim (tendsto_crit hlim h hx hc
    (hI.mono fun t ht => hY t ht.1.le ht.2.le))
  refine tendsto_nhds_unique (l1.congr' ?_) l2
  filter_upwards [hI, hne] with t ht ht'
  exact twoVol_eq_rate_of_ne (hyp t ht.1.le ht.2.le) ht' (hY t ht.1.le ht.2.le).1
    (hY t ht.1.le ht.2.le).2

end QOU.HyperbolicVolume.TruncatedTetrahedron
