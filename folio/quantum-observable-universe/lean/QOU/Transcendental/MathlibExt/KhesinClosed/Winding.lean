import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarEqOfNeNeg

/-!
# The variation of the angle along a curve in the circle

`IsVar f s t w`: along the curve `f` in the circle, from the time `s` to the time `t`, a continuous
choice of the angle changes by `w`. The variation exists and is unique, is additive over adjacent
intervals and under products, and is a multiple of `2π` for a closed curve. Two closed curves that
are never opposite have the same variation (`IsVar.eq_of_ne_neg`), so it is constant along
deformations through closed curves (`IsVar.deform`).

Archimedean step: T2 IsVar.deform choice of an angle
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- **The variation is constant along a deformation through closed curves.** -/
theorem IsVar.deform (hst : s ≤ t) {H : ℝ → ℝ → Circle}
    (hH : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc s t))
    (hc : ∀ τ ∈ Icc (0 : ℝ) 1, H τ t = H τ s) (h0 : IsVar (H 0) s t w) (h1 : IsVar (H 1) s t w') :
    w = w' := by
  have hcs : ∀ τ ∈ Icc (0 : ℝ) 1, ContinuousOn (H τ) (Icc s t) := fun τ hτ =>
    hH.comp (f := fun u => (τ, u)) (by fun_prop) fun u hu => ⟨hτ, hu⟩
  have hex : ∀ τ : Icc (0 : ℝ) 1, ∃ w, IsVar (H τ) s t w := fun τ =>
    exists_isVar hst (hcs τ τ.2)
  choose W hW using hex
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hG : IsLocallyConstant W := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun τ => ?_
    have hu := (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hH
    obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 hu 1 one_pos
    filter_upwards [Metric.ball_mem_nhds τ hδ] with σ hσ
    refine (hW σ).eq_of_ne_neg hst (hW τ) (hcs σ σ.2) (hcs τ τ.2) (hc σ σ.2) (hc τ τ.2)
      fun u hu h3 => ?_
    have h4 := h2 (σ, u) ⟨σ.2, hu⟩ (τ, u) ⟨τ.2, hu⟩ (by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]; exact hσ)
    have h5 : dist (H σ u) (H τ u) = ‖(H σ u : ℂ) - H τ u‖ := by
      rw [← dist_eq_norm]; rfl
    beta_reduce at h4
    rw [h5, h3, ← neg_add', norm_neg, ← two_mul, norm_mul, Circle.norm_coe] at h4
    norm_num at h4
  have h2 := hG.apply_eq_of_preconnectedSpace ⟨0, le_rfl, zero_le_one⟩ ⟨1, zero_le_one, le_rfl⟩
  exact ((h0.unique hst (hW ⟨0, _⟩)).trans h2).trans ((hW ⟨1, _⟩).unique hst h1)

end MathlibExt.KhesinClosed
