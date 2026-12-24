import QOU.Transcendental.MathlibExt.Tauberian.FourierMinorant
import QOU.Transcendental.MathlibExt.Tauberian.SmoothedSum
import QOU.Transcendental.MathlibExt.Tauberian.PolePart
import QOU.Transcendental.MathlibExt.Tauberian.SmoothedBound
import QOU.Transcendental.MathlibExt.Tauberian.RegularPart
import QOU.Transcendental.MathlibExt.Tauberian.RegularAtTop
import QOU.Transcendental.MathlibExt.Tauberian.PoleLimit
import QOU.Transcendental.MathlibExt.Tauberian.PoleAtTop
import QOU.Transcendental.MathlibExt.Tauberian.SplitLine

/-!
# A Tauberian lower bound in short windows

Let `a n ≥ 0`, let the Dirichlet series `Σ a n n^{-s}` converge for `Re s > 1`, and let `Σ a n n^{-s} - A / (s - 1)`
extend to a continuous function on `Re s ≥ 1`, with `A > 0`. Then for every `δ > 0` the sums of `a n / n` over
`|log n - y| < δ` are bounded below by a positive constant for all large `y` (`exists_window_lower_bound`).

The proof compares the window with a function whose Fourier transform has compact support (`exists_minorant`). So the
values of the Dirichlet series on a bounded part of the line `Re s = 1` are enough, and the lemma of Riemann and Lebesgue
gives the limit. No upper bound for the sums is needed.

## References
- N. Wiener, Tauberian theorems, Ann. of Math. 33 (1932) 1–100

Archimedean step: T3 `exists_window_lower_bound`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {a : ℕ → ℝ}

/-- **A Tauberian lower bound in short windows.** Let `a n ≥ 0`, and let `Σ a n n^{-s}` converge for `Re s > 1` and be
the sum of `A / (s - 1)`, `A > 0`, and a function that is continuous on `Re s ≥ 1`. Then the sums of `a n / n` over
`|log n - y| < δ` are at least a positive constant for all large `y`. -/
theorem exists_window_lower_bound (ha : ∀ n, 0 ≤ a n)
    (hs : ∀ s : ℂ, 1 < s.re → LSeriesSummable (fun n => (a n : ℂ)) s) {A : ℝ} (hA : 0 < A) {G : ℂ → ℂ}
    (hG : ContinuousOn G {s | 1 ≤ s.re})
    (hGe : ∀ s : ℂ, 1 < s.re → G s = LSeries (fun n => (a n : ℂ)) s - A / (s - 1)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ c, 0 < c ∧ ∀ᶠ y in atTop, c ≤ windowSum a δ y := by
  obtain ⟨h, D, K, hD, hK, hc, hsupp, h0, hFi, hK1, hD1⟩ := exists_minorant
  have hi : Integrable h := hc.integrable_of_hasCompactSupport hsupp
  obtain ⟨R, hR⟩ : ∃ R, R = D / δ := ⟨_, rfl⟩
  have hR0 : 0 < R := hR ▸ div_pos hD hδ
  have key : ∀ y, ((∫ t, h t * wave t (-(R * y)) * G (vline (2 * Real.pi * R) 0 t)) +
      A * ∫ v in Ioi (0 : ℝ), 𝓕 h (R * (v - y))).re ≤ K * windowSum a δ y := fun y => by
    have hFs : Integrable fun v => 𝓕 h (R * (v - y)) := (hFi.comp_mul_left' hR0.ne').comp_sub_right y
    have l3 := (continuous_re.tendsto _).comp
      ((tendsto_regular hG (2 * Real.pi * R) hc hsupp (-(R * y))).add ((tendsto_pole hFs).const_mul (A : ℂ)))
    refine le_of_tendsto l3 ?_
    filter_upwards [self_mem_nhdsWithin] with σ hσ
    have hσ : 0 < σ := hσ
    have e1 := smoothed_eq hs hc hi R hσ y
    rw [hR] at e1
    have e2 := smoothed_le ha hK hδ hD hK1 hD1 hσ e1
    rw [← hR] at e2
    refine le_of_eq_of_le (congrArg re ?_) e2
    have e3 := split_line (2 * Real.pi * R) hc hsupp hG hGe hσ (-(R * y))
    rw [pole_eq hc hi R hσ y] at e3
    exact e3.symm
  have lim := (continuous_re.tendsto _).comp ((tendsto_regular_atTop (h := h) G (2 * Real.pi * R) hR0).add
    ((tendsto_pole_atTop hc hi hFi hR0).const_mul (A : ℂ)))
  rw [zero_add, re_ofReal_mul, re_ofReal_mul] at lim
  have hpos : 0 < A * (R⁻¹ * (h 0).re) := by positivity
  refine ⟨A * (R⁻¹ * (h 0).re) / 2 / K, by positivity, ?_⟩
  filter_upwards [lim.eventually_const_le (half_lt_self hpos)] with y hy
  rw [div_le_iff₀ hK, mul_comm _ K]
  exact hy.trans (key y)

end Tauberian
