import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.ExistsNormBound

/-!
# A shortest geodesic turns around a point by a bounded angle: `exists_geo_sep`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 exists_geo_sep
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

/-- Short geodesics with unit speed do not come back to themselves. -/
lemma exists_geo_sep {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} (hg : ContDiff ℝ 2 g)
    (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ δ K c : ℝ, 0 < δ ∧ 1 ≤ K ∧ 0 < c ∧ ∀ (L : ℝ) (u u' u'' : ℝ → R3), L ≤ δ →
      UnitGeo g R L u u' u'' → Tame K L u u' u'' ∧
        ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L, c * |s - t| ≤ ‖u s - u t‖ := by
  obtain ⟨_, K, _, _, hK, _, ht, _⟩ := lintegral_two_geodesics hg hs hp R
  obtain ⟨P, hP⟩ : ∃ P : ℝ, ∀ x ∈ Metric.closedBall (0 : R3) R, ‖g x‖ ≤ P :=
    exists_norm_bound hg.continuous R
  let c₁ : ℝ := (√(|P| + 1))⁻¹
  have hc₁ : 0 < c₁ := by positivity
  refine ⟨c₁ / (2 * K), K, c₁ / 2, by positivity, hK, by positivity,
    fun L u u' u'' hL hu => ⟨ht _ _ _ _ hu, fun s hs' t ht' => ?_⟩⟩
  have hT := ht _ _ _ _ hu
  have h1 : c₁ ≤ ‖u' t‖ := by
    have h2 : 1 ≤ (|P| + 1) * ‖u' t‖ ^ 2 := by
      have h3 := (g (u t)).le_opNorm₂ (u' t) (u' t)
      rw [hu.unit t ht', norm_one] at h3
      have h4 := hP (u t) (mem_closedBall_zero_iff.2 (hu.ball t ht'))
      have h5 : ‖g (u t)‖ * ‖u' t‖ * ‖u' t‖ ≤ (|P| + 1) * ‖u' t‖ * ‖u' t‖ := by
        gcongr; linarith [le_abs_self P]
      linarith [show (|P| + 1) * ‖u' t‖ * ‖u' t‖ = (|P| + 1) * ‖u' t‖ ^ 2 by ring]
    rw [inv_le_iff_one_le_mul₀ (by positivity)]
    have h6 : (‖u' t‖ * √(|P| + 1)) ^ 2 = (|P| + 1) * ‖u' t‖ ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by positivity)]; ring
    rw [← h6] at h2
    exact (one_le_sq_iff₀ (by positivity)).1 h2
  have h2 := (taylor_le (convex_Icc 0 L) hT.du hT.du' hT.bu' hs' ht').2 t right_mem_uIcc
  have h3 : |s - t| ≤ c₁ / (2 * K) := (abs_sub_le_of_le_of_le hs'.1 (hs'.2.trans hL) ht'.1
    (ht'.2.trans hL)).trans (by simp)
  have h4 : ‖(s - t) • u' t‖ ≤ ‖u s - u t‖ + ‖u s - u t - (s - t) • u' t‖ := by
    have e : u s - u t - (u s - u t - (s - t) • u' t) = (s - t) • u' t := by abel
    have h5 := norm_sub_le (u s - u t) (u s - u t - (s - t) • u' t)
    exact (congrArg norm e).ge.trans h5
  rw [norm_smul, Real.norm_eq_abs] at h4
  have h5 : K * (s - t) ^ 2 ≤ c₁ / 2 * |s - t| := by
    rw [← sq_abs, pow_two, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    calc K * |s - t| ≤ K * (c₁ / (2 * K)) := by gcongr
      _ = c₁ / 2 := by field_simp
  have h6 := mul_le_mul_of_nonneg_left h1 (abs_nonneg (s - t))
  linarith

end

end MathlibExt.KhesinClosed
