import QOU.Transcendental.Observations.CoulombDipoleResolvent.BetheLogOneS
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffScale
import QOU.Transcendental.Observations.LambRealStateSum.HighEnergyConstant

/-!
# Joining the low- and high-energy sums at the cutoff

The electron mass is `1`, so the photon momentum is an energy, and `p = Zα`. Up to a photon momentum `K` the
low-energy sum over atomic states is used, in the variable `k = 2K`; above `K` the sum over real-particle
states, with `X − 1/X = 2K`.

The cutoff `K` may be any function of `p` that tends to zero more slowly than `p²`. The sum of the two parts, less
`ln p⁻²`, then has a limit, and the limit does not depend on the function. The logarithms of `K` cancel exactly,
at every `p`.

Archimedean step: T2 cutoff_join
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

open Real MeasureTheory Set Filter Topology CoulombDipoleResolvent BetheLogSeries

/-- **The two sums join.** `X i` marks the cutoff, `p i` is `Zα`; the hypotheses say `K → 0` and `K/p² → ∞`. The limit is
`5/6 − ln k₀`, with `ln k₀` the series of `bethe_log_oneS`. -/
theorem cutoff_join {ι : Type*} {l : Filter ι} {p X : ι → ℝ} (hp : ∀ᶠ i in l, 0 < p i)
    (hX : Tendsto X l (𝓝[>] 1))
    (hjoin : Tendsto (fun i => (X i - (X i)⁻¹) / p i ^ 2) l atTop) :
    Tendsto (fun i =>
        p i * (∫ k in (0:ℝ)..(X i - (X i)⁻¹),
            (1 / (4 * p i ^ 3) - k * matS (p i) (√(p i ^ 2 + k))))
          + (∫ x in Ioi (X i), -((x - x⁻¹) ^ 2 * (1 + x⁻¹ ^ 2)
            * (2 * (slope x (2 * x * (x ^ 4 - 1))⁻¹).ca
              + (slope x (2 * x * (x ^ 4 - 1))⁻¹).cb)) / 2)
          - log (1 / p i ^ 2)) l
      (𝓝 (5 / 6 - (2 + 4 * log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y)))) := by
  have hlow := (bethe_log_oneS one_pos).comp hjoin
  have hhigh := high_energy_constant.comp hX
  refine (hhigh.sub hlow).congr' ?_
  filter_upwards [hp, hX.eventually self_mem_nhdsWithin] with i hpi hXi
  have hX1 : 1 < X i := hXi
  have hs : 0 < X i - (X i)⁻¹ := by
    have := inv_lt_one_of_one_lt₀ hX1; linarith
  have hz : 0 < (X i - (X i)⁻¹) / p i ^ 2 := by positivity
  have h := cutoff_scale hpi hz
  rw [show p i ^ 2 * ((X i - (X i)⁻¹) / p i ^ 2) = X i - (X i)⁻¹ by field_simp] at h
  simp only [Function.comp]
  rw [h, one_pow, div_one, log_div hs.ne' (by positivity), log_div one_ne_zero (by positivity),
    log_one]
  ring

end QOU.Observations.LambRealStateSum
