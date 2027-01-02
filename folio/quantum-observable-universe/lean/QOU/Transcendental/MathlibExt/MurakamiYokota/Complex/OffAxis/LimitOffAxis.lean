import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.ExistsLogLimit

/-!
# The limit off the imaginary axis: `limit_off_axis`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `limit_off_axis`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- **The limit for small `u` off the imaginary axis.** -/
theorem limit_off_axis : ∃ ε : ℝ, 0 < ε ∧ ∀ u : ℂ, ‖u‖ < ε → u.re ≠ 0 →
    ∃ D : ℂ, D ≠ 0 ∧ Tendsto (fun N : ℕ =>
      coloredJones41 (exp ((u + 2 * Real.pi * I) / N)) N * exp (-(N *
        (chernSimonsS (if 0 < u.re then u else -u) / (u + 2 * Real.pi * I)))) / √N)
          atTop (𝓝 D) := by
  obtain ⟨ε, hε, h⟩ := exists_smallData
  obtain ⟨r, hr, hc⟩ := Metric.eventually_nhds_iff_ball.1 phiC_conj
  refine ⟨min ε r, lt_min hε hr, fun u hu hne => ?_⟩
  have hu1 := hu.trans_le (min_le_left _ _)
  have hu2 := hu.trans_le (min_le_right _ _)
  rcases lt_or_gt_of_ne hne with ha | ha
  · rw [if_neg ha.not_gt]
    obtain ⟨δ, hδ, hd⟩ := h (-u) (by rwa [norm_neg]) (by simpa using ha)
    obtain ⟨δ', hδ', hd'⟩ := h (-conj u) (by rwa [norm_neg, RCLike.norm_conj]) (by simpa using ha)
    refine ⟨conj (leadC (-conj u)), (map_ne_zero _).2 (leadC_ne_zero hd'), ?_⟩
    have h1 := (Complex.continuous_conj.tendsto _).comp (jones_limit hδ' hd')
    have hp : phiC (-conj u) = -conj (phiC u) := by
      rw [phiC_neg]; exact hc u (by simpa using hu2)
    have hS : conj (expoC (-conj u) (saddle (-conj u)) / xiC (-conj u)) =
        chernSimonsS (-u) / (u + 2 * Real.pi * I) := by
      rw [← expoC_saddle_eq hd, expoC_saddle, expoC_saddle, hp, phiC_neg]
      have e1 : conj (xiC (-conj u)) = -(u + 2 * Real.pi * I) := by
        simp only [xiC, map_add, map_neg, map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat,
          Complex.conj_conj]
        ring
      rw [map_div₀, e1, div_neg, ← neg_div]
      congr 1
      simp only [map_add, map_sub, map_neg, map_mul, Complex.conj_ofReal, Complex.conj_I,
        map_ofNat, Complex.conj_conj, ← cLiTwo_conj, ← Complex.exp_conj]
      ring_nf
    refine h1.congr fun N => ?_
    simp only [Function.comp]
    rw [map_div₀, map_mul, ← jones_conj, ← Complex.exp_conj, map_neg, map_mul, hS,
      Complex.conj_ofReal, map_natCast]
    rfl
  · rw [if_pos ha]
    obtain ⟨δ, hδ, hd⟩ := h u hu1 ha
    refine ⟨leadC u, leadC_ne_zero hd, ?_⟩
    have := jones_limit hδ hd
    rw [expoC_saddle_eq hd] at this
    exact this

end MathlibExt.MurakamiYokota
