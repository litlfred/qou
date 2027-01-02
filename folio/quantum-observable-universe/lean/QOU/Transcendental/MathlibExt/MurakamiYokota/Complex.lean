import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Final.IrrationalRatio

/-!
# The theorem of Murakami and Yokota for complex parameters

The limit of `log J_N(4₁; exp ((u + 2πi)/N)) / N` for every complex `u` near `0`.

For `Re u > 0` the partial products of the Habiro-Le sum have an interpolation by infinite products.
The sum becomes a contour integral, and the contour is a rectangle with one side through the saddle
point `φ(u) + 2πi`, where `cosh φ = cosh u - 1/2`. All bounds follow by continuity from `u = 0`,
where the growth rate is `-Cl₂(y)/π`, with its only maximum at `y = 5π/3`. Laplace's method gives
the leading term. The case `Re u < 0` follows by complex conjugation.

For imaginary `u` the sum is real, and no large partial product is cancelled. So its size is that
of the largest product. The logarithm of that product is a Riemann sum of `log |2 cos b - 2 cos x|`,
except for the one factor nearest to the zero of `2 cos b - 2 cos x`. That factor decides whether
the limit exists.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T3 `murakami_yokota`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

open MathlibExt.NearestInteger

namespace MathlibExt.MurakamiYokota

/-- **The theorem of Murakami and Yokota on the figure-eight knot, corrected.** Let `J N` be the
`N`-colored Jones polynomial at `exp ((u + 2πi)/N)`. For all `u` in a neighbourhood of `0`:

1. If `Re u ≠ 0`, then `log (J N) / N` has a limit, for suitable logarithms. The limit is
   `S(u)/(u + 2πi)` for `Re u > 0` and `S(-u)/(u + 2πi)` for `Re u < 0`, where
   `S(u) = Li₂(e^{u-φ}) - Li₂(e^{u+φ}) - uφ` and `cosh φ = cosh u - 1/2`.
2. If `Re u = 0` and `u` is not a rational multiple of `πi`, then a limit exists if and only if
   the distance from `N · 2πi/(u + 2πi)` to the integers is not exponentially small: its
   logarithm divided by `N` tends to `0`. The real part of a limit is that of `S(u)/(u + 2πi)`.
3. For `u = 0`, the limit of `log |J N| / N` is `Vol(4₁)/(2π)`.

The theorem as printed claims a limit for every `u` in 2; `murakami_yokota_corrected` gives a
counterexample in every neighbourhood of `0`.

By `kirkKlassen_section`, `S(u)` gives the only section over the path of representations which
satisfies the variation formula of Kirk and Klassen and has the right value at `u = 0`. By
`exists_totalIntegral_sub`, the integral of the Chern-Simons form over the knot exterior is
`2 (S(u) - πiu - uv/4)` up to a constant, along each path of flat connections in normal form. By
`totalIntegral_eq`, a path from the abelian representation with `cosh u = 3/2` gives the constant.

Cited result: arxiv-1102.3530v1#theorem:1.2 (part; missing: that the representations near `u = 0`
come from such a path) -/
theorem murakami_yokota : ∃ ε : ℝ, 0 < ε ∧ ∀ u : ℂ, ‖u‖ < ε →
    let J : ℕ → ℂ := fun N => coloredJones41 (exp ((u + 2 * Real.pi * I) / N)) N
    (u.re ≠ 0 → ∃ l : ℕ → ℂ, (∀ᶠ N in atTop, exp (l N) = J N) ∧
      Tendsto (fun N : ℕ => l N / N) atTop
        (𝓝 (chernSimonsS (if 0 < u.re then u else -u) / (u + 2 * Real.pi * I)))) ∧
    (u.re = 0 → (∀ r : ℚ, u ≠ Real.pi * I * r) →
      ((∃ (l : ℕ → ℂ) (L : ℂ), (∀ᶠ N in atTop, exp (l N) = J N) ∧
          Tendsto (fun N : ℕ => l N / N) atTop (𝓝 L)) ↔
        Tendsto (fun N : ℕ => Real.log (distZ (N * (2 * Real.pi / (2 * Real.pi + u.im)))) / N)
          atTop (𝓝 0)) ∧
      ∀ (l : ℕ → ℂ) (L : ℂ), (∀ᶠ N in atTop, exp (l N) = J N) →
        Tendsto (fun N : ℕ => l N / N) atTop (𝓝 L) →
          L.re = (chernSimonsS u / (u + 2 * Real.pi * I)).re) ∧
    (u = 0 → Tendsto (fun N : ℕ => Real.log ‖J N‖ / N) atTop
      (𝓝 (QOU.Knot.FigureEightVolume.VOL_4_1 / (2 * Real.pi)))) := by
  obtain ⟨ε₁, hε₁, h1⟩ := limit_off_axis
  obtain ⟨ε₂, hε₂, h2⟩ := limit_on_axis
  refine ⟨min ε₁ (min ε₂ 1), by positivity, fun u hu => ?_⟩
  simp only [lt_min_iff] at hu
  intro J
  refine ⟨fun hre => ?_, fun hre hr => ?_, fun h0 => ?_⟩
  · obtain ⟨D, hD, h⟩ := h1 u hu.1 hre
    exact exists_log_limit hD h
  · have e : u = u.im * I := by apply Complex.ext <;> simp [hre]
    have hb : |u.im| = ‖u‖ := by
      conv_rhs => rw [e]
      simp
    have hb0 : u.im ≠ 0 := fun h0 => hr 0 (by rw [e, h0]; simp)
    have hθ : 0 < 2 * Real.pi + u.im := by
      have := (abs_lt.1 (hb ▸ hu.2.2)).1
      linarith [Real.pi_gt_three]
    obtain ⟨hpos, k1, k2⟩ := h2 u.im hb0 (hb ▸ hu.2.1)
      (irrational_ratio hθ fun r => by rw [← e]; exact hr r)
    rw [← e] at hpos k1 k2
    refine ⟨⟨fun ⟨l, L, a1, a2⟩ => k2 ⟨_, norm_limit_of_log a1 a2⟩, fun hc => ?_⟩,
      fun l L a1 a2 => ?_⟩
    · obtain ⟨l, a1, a2⟩ := exists_log_of_norm hpos (k1 hc)
      exact ⟨l, _, a1, a2⟩
    · have a3 := norm_limit_of_log a1 a2
      exact tendsto_nhds_unique a3 (k1 (k2 ⟨_, a3⟩))
  · refine limit_zero.congr fun N => ?_
    simp only [J]
    rw [h0, zero_add]

end MathlibExt.MurakamiYokota
