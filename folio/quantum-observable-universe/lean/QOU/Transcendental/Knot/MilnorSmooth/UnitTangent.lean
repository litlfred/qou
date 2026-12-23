import QOU.Transcendental.Knot.MilnorSmooth.LowerBound

/-!
# The turning speed of a unit tangent

Third step of Milnor's theorem for smooth links (`prop:milnor-total-curvature-bridge`): two bounds
for `‖(g/‖g‖)'‖`.

* `norm_deriv_unitT_le`: it is at most `‖g' - c g‖/‖g‖`, for every number `c`, because `(g/‖g‖)'` is
  the part of `g'/‖g‖` orthogonal to `g`.
* `norm_deriv_unitT_graph_le`: for `g = φ u + e` with `u`, `e` orthogonal unit vectors, `u` fixed, it is
  at most `|φ'|/(1 + φ²) + ‖e'‖`. The first term is the derivative of `arctan φ`.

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

lemma unitT_smul {a : ℝ → ℝ} {g : ℝ → V} {t : ℝ} (ha : 0 < a t) :
    unitT (fun s => a s • g s) t = unitT g t := by
  simp only [unitT, norm_smul, Real.norm_of_nonneg ha.le, smul_smul]
  congr 1
  rw [mul_inv, mul_right_comm, inv_mul_cancel₀ ha.ne', one_mul]

lemma norm_sq_graph {u e : V} (hu : ‖u‖ = 1) (he : ‖e‖ = 1) (hue : ⟪u, e⟫ = 0) (a b : ℝ) :
    ‖a • u + b • e‖ ^ 2 = a ^ 2 + b ^ 2 := by
  rw [@norm_add_sq_real, norm_smul, norm_smul, hu, he, inner_smul_left, inner_smul_right, hue]
  simp

lemma norm_deriv_unitT_graph_le {u : V} {φ : ℝ → ℝ} {e : ℝ → V} {φ' : ℝ} {e' : V} {t : ℝ}
    (hu : ‖u‖ = 1) (he : ‖e t‖ = 1) (hue : ⟪u, e t⟫ = 0) (hφ : HasDerivAt φ φ' t)
    (he' : HasDerivAt e e' t) :
    ‖deriv (unitT fun s => φ s • u + e s) t‖ ≤ |φ'| / (1 + φ t ^ 2) + ‖e'‖ := by
  have hg : HasDerivAt (fun s => φ s • u + e s) (φ' • u + e') t := (hφ.smul_const u).add he'
  have hP : 0 < 1 + φ t ^ 2 := by positivity
  have hn2 : ‖φ t • u + e t‖ ^ 2 = 1 + φ t ^ 2 := by
    have := norm_sq_graph hu he hue (φ t) 1
    rw [one_smul] at this
    rw [this]; ring
  set N := ‖φ t • u + e t‖
  have hN1 : 1 ≤ N := by
    have h0 : 0 ≤ N := norm_nonneg _
    nlinarith [sq_nonneg (φ t)]
  have hne : φ t • u + e t ≠ 0 := norm_pos_iff.1 (by linarith : 0 < N)
  refine (norm_deriv_unitT_le hg hne (φ' * φ t / (1 + φ t ^ 2))).trans ?_
  have e1 : φ' • u + e' - (φ' * φ t / (1 + φ t ^ 2)) • (φ t • u + e t)
      = (φ' / (1 + φ t ^ 2)) • ((1 : ℝ) • u + (-φ t) • e t) + e' := by
    have : φ' = φ' / (1 + φ t ^ 2) * (1 + φ t ^ 2) := (div_mul_cancel₀ _ hP.ne').symm
    have h2 : φ' • u = (φ' / (1 + φ t ^ 2) * (1 + φ t ^ 2)) • u := by rw [← this]
    rw [h2]
    module
  have e2 : ‖(1 : ℝ) • u + (-φ t) • e t‖ = N := by
    have := norm_sq_graph hu he hue 1 (-φ t)
    rw [one_pow, neg_sq, ← hn2] at this
    exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 this
  rw [e1, div_le_iff₀ (by linarith)]
  calc _ ≤ ‖(φ' / (1 + φ t ^ 2)) • ((1 : ℝ) • u + (-φ t) • e t)‖ + ‖e'‖ := norm_add_le _ _
    _ = |φ'| / (1 + φ t ^ 2) * N + ‖e'‖ := by
        rw [norm_smul, e2, Real.norm_eq_abs, abs_div, abs_of_pos hP]
    _ ≤ (|φ'| / (1 + φ t ^ 2) + ‖e'‖) * N := by nlinarith [norm_nonneg e']

end QOU.Transcendental.Knot.MilnorSmooth
