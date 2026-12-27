import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.ExistsIsVar

/-!
# The variation of the angle along a curve in the circle: `IsVar.sub_int`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.sub_int
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma IsVar.sub_int (hst : s ≤ t) {θ θ' : ℝ → ℝ} (h1 : ContinuousOn θ (Icc s t))
    (h2 : ContinuousOn θ' (Icc s t))
    (h : ∀ u ∈ Icc s t, Circle.exp (θ u) = Circle.exp (θ' u)) : θ t - θ s = θ' t - θ' s := by
  have hZ : ∀ u ∈ Icc s t, ∃ n : ℤ, (θ u - θ' u) / (2 * π) = n := fun u hu => by
    obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 (h u hu)
    exact ⟨n, by
      have := two_pi_pos.ne'
      rw [hn, add_sub_cancel_left, mul_div_cancel_right₀ _ this]⟩
  have hc : ContinuousOn (fun u => (θ u - θ' u) / (2 * π)) (Icc s t) :=
    (h1.sub h2).div_const _
  haveI : PreconnectedSpace (Icc s t) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant (fun u : Icc s t => (θ u - θ' u) / (2 * π)) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun u => ?_
    have h3 := Metric.tendsto_nhds.1 (hc.restrict.continuousAt (x := u)) 1 one_pos
    filter_upwards [h3] with v hv
    obtain ⟨n, hn⟩ := hZ u u.2
    obtain ⟨m, hm⟩ := hZ v v.2
    simp only [restrict_apply, hn, hm, dist_eq] at hv ⊢
    have : |m - n| < 1 := by exact_mod_cast hv
    rw [sub_eq_zero.1 (Int.abs_lt_one_iff.1 this)]
  have h4 := hG.apply_eq_of_preconnectedSpace ⟨t, hst, le_rfl⟩ ⟨s, le_rfl, hst⟩
  have h5 : θ t - θ' t = θ s - θ' s := by
    have := two_pi_pos.ne'
    exact (div_left_inj' this).1 h4
  linarith

end MathlibExt.KhesinClosed
