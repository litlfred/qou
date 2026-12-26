import QOU.Transcendental.Knot.MilnorSmooth.LowerBound

/-!
# The turning speed of a unit tangent: `norm_deriv_unitT_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.UnitTangent`.

Archimedean step: T3 `norm_deriv_unitT_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_deriv_unitT_le {g : ℝ → V} {g' : V} {t : ℝ} (hg : HasDerivAt g g' t) (h0 : g t ≠ 0)
    (c : ℝ) : ‖deriv (unitT g) t‖ ≤ ‖g' - c • g t‖ / ‖g t‖ := by
  have hpos : 0 < ‖g t‖ := norm_pos_iff.2 h0
  have hne : ∀ᶠ s in 𝓝 t, g s ≠ 0 := hg.continuousAt.eventually_ne h0
  have hρ : DifferentiableAt ℝ (fun s => ‖g s‖) t := hg.differentiableAt.norm ℝ h0
  have hT : DifferentiableAt ℝ (unitT g) t := (hρ.inv hpos.ne').smul hg.differentiableAt
  set d := deriv (unitT g) t
  have hd : HasDerivAt (unitT g) d t := hT.hasDerivAt
  -- the derivative is orthogonal to the tangent
  have horth : ⟪d, g t⟫ = 0 := by
    have h1 : HasDerivAt (fun s => ⟪unitT g s, unitT g s⟫) (⟪unitT g t, d⟫ + ⟪d, unitT g t⟫) t :=
      hd.inner ℝ hd
    have h2 : (fun s => ⟪unitT g s, unitT g s⟫) =ᶠ[𝓝 t] fun _ => (1 : ℝ) := by
      filter_upwards [hne] with s hs
      rw [real_inner_self_eq_norm_sq, unitT, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.2 hs), one_pow]
    have h3 := h1.unique ((hasDerivAt_const t (1 : ℝ)).congr_of_eventuallyEq h2)
    rw [real_inner_comm, ← two_mul] at h3
    have h4 : ⟪d, unitT g t⟫ = 0 := by linarith
    rw [unitT, inner_smul_right] at h4
    exact (mul_eq_zero.1 h4).resolve_left (inv_ne_zero hpos.ne')
  -- write `g = ‖g‖ T` and differentiate
  have hg' : g' = ‖g t‖ • d + deriv (fun s => ‖g s‖) t • unitT g t := by
    refine hg.unique ((hρ.hasDerivAt.smul hd).congr_of_eventuallyEq ?_)
    filter_upwards [hne] with s hs
    simp only [Pi.smul_apply', unitT, smul_smul]
    rw [mul_inv_cancel₀ (norm_ne_zero_iff.2 hs), one_smul]
  have h1 : ‖g t‖ * ‖d‖ ^ 2 = ⟪d, g' - c • g t⟫ := by
    rw [hg', inner_sub_right, inner_add_right, inner_smul_right, inner_smul_right, inner_smul_right,
      unitT, inner_smul_right, horth, real_inner_self_eq_norm_sq]
    ring
  have h2 : ⟪d, g' - c • g t⟫ ≤ ‖d‖ * ‖g' - c • g t‖ := real_inner_le_norm _ _
  rw [le_div_iff₀ hpos]
  rcases eq_or_lt_of_le (norm_nonneg d) with h | h
  · rw [← h, zero_mul]; exact norm_nonneg _
  · refine le_of_mul_le_mul_left ?_ h
    nlinarith

end QOU.Transcendental.Knot.MilnorSmooth
