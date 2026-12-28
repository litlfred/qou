import QOU.Transcendental.MathlibExt.TotalDifferential.ExistsBounds
import QOU.Transcendental.MathlibExt.TotalDifferential.ExistsRay

/-!
# Integrable total differential equations have local solutions

Let `E` and `F` be real normed spaces, let `F` be complete, and let `A : E × F → L(E, F)` be of
class `C²` near `(a, b)`. The equation `Du(t) = A(t, u(t))` is integrable if
`D₁A(t, x)(h)(k) + D₂A(t, x)(A(t, x) h)(k)` is symmetric in `h` and `k`. Then the equation has a
solution near `a` with `u(a) = b` (`exists_solution`). This is the theorem of Frobenius, in the form
of Dieudonné, *Foundations of Modern Analysis*, 10.9.4.

The value `u(a + τ)` is the value at `s = 1` of the solution of `v'(s) = A(a + s τ, v(s)) τ` with
`v(0) = b`. The derivative of `u` is found by comparing the solutions along the rays to `a + τ` and
`a + τ + h`, see `norm_ray_sub_le`.

Archimedean step: T3 `MathlibExt.TotalDifferential.exists_solution`
-/

namespace MathlibExt.TotalDifferential

open Set Metric Filter Topology Asymptotics

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Integrable total differential equations have local solutions** (theorem of Frobenius). -/
theorem exists_solution [CompleteSpace F] {A : E × F → E →L[ℝ] F} {a : E} {b : F}
    (hA : ContDiffAt ℝ 2 A (a, b)) (hint : ∀ᶠ p in 𝓝 (a, b), ∀ h k,
      fderiv ℝ A p (h, A p h) k = fderiv ℝ A p (k, A p k) h) :
    ∃ u : E → F, u a = b ∧ ∀ᶠ t in 𝓝 a, HasFDerivAt u (A (t, u t)) t := by
  obtain ⟨ρ, hρ, M, K, H⟩ := exists_bounds hA hint
  have hM : 0 < M := one_pos.trans_le H.one_le
  obtain ⟨r, hr, hr1, hr2⟩ : ∃ r > 0, r ≤ 1 / 2 ∧ M * r ≤ ρ / 4 :=
    ⟨min (1 / 2) (ρ / 4 / M), by positivity, min_le_left _ _, by
      rw [mul_comm]; exact (le_div_iff₀ hM).mp (min_le_right _ _)⟩
  have ray (τ : E) (hτ : ‖τ‖ < 2 * r) := exists_ray H (τ := τ) (by linarith) (by
    have := mul_lt_mul_of_pos_left hτ hM
    linarith)
  choose! v v0 v1 v2 using ray
  have mem {τ : E} (hτ : ‖τ‖ < 2 * r) {x : F} (hx : ‖x - b‖ < ρ) {s : ℝ}
      (hs : s ∈ Icc (0 : ℝ) 1) : ((a + s • τ, x) : E × F) ∈ ball (a, b) ρ := by
    rw [mem_ball, Prod.dist_eq, dist_eq_norm, dist_eq_norm]
    refine max_lt ?_ hx
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hs.1]
    refine (mul_le_of_le_one_left (norm_nonneg _) hs.2).trans_lt (hτ.trans_le ?_)
    have : r ≤ M * r := le_mul_of_one_le_left hr.le H.one_le
    linarith
  refine ⟨fun t => v (t - a) 1, ?_, ?_⟩
  · have := v2 (a - a) (by simpa using hr) 1
    rw [sub_self, norm_zero, mul_zero] at this
    change v (a - a) 1 = b
    rw [sub_self]
    exact sub_eq_zero.mp (norm_le_zero_iff.mp this)
  · filter_upwards [ball_mem_nhds a hr] with t ht
    rw [mem_ball, dist_eq_norm] at ht
    rw [hasFDerivAt_iff_isLittleO_nhds_zero]
    refine IsBigO.trans_isLittleO (IsBigO.of_bound ((M * M + K * (M * M)) * Real.exp M) ?_)
      (isLittleO_norm_pow_id one_lt_two)
    filter_upwards [ball_mem_nhds (0 : E) hr] with h hh
    rw [mem_ball_zero_iff] at hh
    have k1 : ‖t - a‖ < 2 * r := by linarith
    have k2 : ‖t - a + h‖ < 2 * r := (norm_add_le _ _).trans_lt (by linarith)
    have b1 (s : ℝ) : ‖v (t - a) s - b‖ < ρ / 4 := (v2 _ k1 s).trans_lt
      ((mul_lt_mul_of_pos_left ht hM).trans_le hr2)
    have b2 (s : ℝ) : ‖v (t - a + h) s - b‖ < ρ := (v2 _ k2 s).trans_lt (by
      have := mul_lt_mul_of_pos_left k2 hM
      linarith)
    have key := norm_ray_sub_le H (v1 _ k1) (v1 _ k2) ((v0 _ k1).trans (v0 _ k2).symm)
      (fun s hs => mem k1 ((b1 s).trans (by linarith)) hs) (fun s hs => mem k2 (b2 s) hs)
      (fun s hs => mem k2 (by
        have e1 : ‖s • A (a + s • (t - a), v (t - a) s) h‖ ≤ M * ‖h‖ := by
          rw [norm_smul, Real.norm_of_nonneg hs.1]
          exact (mul_le_of_le_one_left (norm_nonneg _) hs.2).trans ((A _).le_of_opNorm_le
            (H.norm_le _ (mem k1 ((b1 s).trans (by linarith)) hs)) h)
        have e2 := mul_lt_mul_of_pos_left hh hM
        rw [add_sub_right_comm]
        exact (norm_add_le _ _).trans_lt (by linarith [b1 s])) hs) (by linarith)
    rw [Real.norm_of_nonneg (by positivity), sub_sub]
    rw [add_sub_cancel, ← sub_add_eq_add_sub] at *
    exact key

end MathlibExt.TotalDifferential
