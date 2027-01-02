import QOU.Transcendental.MathlibExt.TotalDifferential.ExistsBounds
import QOU.Transcendental.MathlibExt.TotalDifferential.SolutionOfBounds

/-!
# Solutions of a total differential equation on a ball that does not depend on the initial value

The overview is in `QOU.Transcendental.MathlibExt.TotalDifferential`.

Archimedean step: T3 `MathlibExt.TotalDifferential.exists_uniform_solution`
-/

namespace MathlibExt.TotalDifferential

open Set Metric Filter Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Uniform solutions**: for all initial values `u p.1 = p.2` near `(a, b)` there is a solution on
one ball around `a`, with graph in a given neighbourhood of `(a, b)`. -/
theorem exists_uniform_solution [CompleteSpace F] {A : E × F → E →L[ℝ] F} {a : E} {b : F}
    (hA : ContDiffAt ℝ 2 A (a, b)) (hint : ∀ᶠ p in 𝓝 (a, b), ∀ h k,
      fderiv ℝ A p (h, A p h) k = fderiv ℝ A p (k, A p k) h) {N : Set (E × F)}
    (hN : N ∈ 𝓝 (a, b)) :
    ∃ r > 0, ∀ᶠ p in 𝓝 (a, b), ∃ u : E → F, u p.1 = p.2 ∧
      ∀ t ∈ ball a r, (t, u t) ∈ N ∧ HasFDerivAt u (A (t, u t)) t := by
  obtain ⟨ρ₁, hρ₁, M, K, H⟩ := exists_bounds hA hint
  obtain ⟨ρ₂, hρ₂, hN⟩ := Metric.mem_nhds_iff.mp hN
  have hM : 0 < M := one_pos.trans_le H.one_le
  obtain ⟨ρ, hρ, k1, k2⟩ : ∃ ρ > 0, 2 * ρ ≤ ρ₁ ∧ 2 * ρ ≤ ρ₂ :=
    ⟨min ρ₁ ρ₂ / 2, by positivity, by linarith [min_le_left ρ₁ ρ₂],
      by linarith [min_le_right ρ₁ ρ₂]⟩
  obtain ⟨r, hr, hr1, hr2⟩ : ∃ r > 0, r ≤ 1 / 2 ∧ M * r ≤ ρ / 4 :=
    ⟨min (1 / 2) (ρ / 4 / M), by positivity, min_le_left _ _, by
      rw [mul_comm]; exact (le_div_iff₀ hM).mp (min_le_right _ _)⟩
  have hr3 : r ≤ ρ / 4 := (le_mul_of_one_le_left hr.le H.one_le).trans hr2
  refine ⟨r / 2, half_pos hr, ?_⟩
  filter_upwards [ball_mem_nhds (a, b) (half_pos hr)] with p hp
  have hp' : dist p (a, b) < r / 2 := hp
  have sub : ball p ρ ⊆ ball (a, b) ρ₁ := ball_subset_ball' (by linarith)
  obtain ⟨u, h1, h2⟩ := exists_solution_of_bounds (a := p.1) (b := p.2)
    (ρ := ρ) ⟨convex_ball p ρ, H.one_le, H.nonneg, fun q hq => H.deriv q (sub hq),
      fun q hq => H.norm_le q (sub hq), fun q hq => H.norm_deriv_le q (sub hq),
      fun q hq q' hq' => H.lipschitz q (sub hq) q' (sub hq'),
      fun q hq => H.integrable q (sub hq)⟩ hr hr1 hr2
  refine ⟨u, h1, fun t ht => ?_⟩
  have k3 : dist p.1 a < r / 2 := (le_max_left _ _).trans_lt hp'
  have k4 : dist p.2 b < r / 2 := (le_max_right _ _).trans_lt hp'
  have ht' : dist t a < r / 2 := ht
  obtain ⟨h3, h4⟩ := h2 t ((dist_triangle_right t p.1 a).trans_lt (by linarith))
  refine ⟨hN ?_, h4⟩
  rw [mem_ball, Prod.dist_eq]
  refine max_lt (by linarith) ?_
  rw [← dist_eq_norm] at h3
  exact (dist_triangle _ p.2 _).trans_lt (by linarith)

end MathlibExt.TotalDifferential
