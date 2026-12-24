import QOU.Transcendental.Observations.EnergyScaleMap.RatioTendsto

/-! Chain step of `QOU.Transcendental.Observations.EnergyScaleMap`: `not_tendsto_of_pole`. Statement and proof unchanged. -/

namespace QOU.Observations.EnergyScale
open Filter Topology Polynomial

/-- **No function with a finite limit at `1⁺` is `(q − 1)^{-k} · u(q)` with `u → c ≠ 0`.** -/
theorem not_tendsto_of_pole (R u : ℝ → ℝ) (k : ℕ) (hk : 1 ≤ k) (c L : ℝ) (hc : c ≠ 0)
    (hu : Tendsto u (𝓝[>] 1) (𝓝 c))
    (h : ∀ q : ℝ, 1 < q → R q * (q - 1) ^ k = u q) :
    ¬ Tendsto R (𝓝[>] 1) (𝓝 L) := by
  intro hR
  have hp : Tendsto (fun q : ℝ => (q - 1) ^ k) (𝓝[>] 1) (𝓝 0) := by
    have : ContinuousAt (fun q : ℝ => (q - 1) ^ k) 1 :=
      (continuousAt_id.sub continuousAt_const).pow k
    have h0 := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
    simpa [zero_pow (by omega : k ≠ 0)] using h0
  have hprod : Tendsto (fun q => R q * (q - 1) ^ k) (𝓝[>] 1) (𝓝 (L * 0)) := hR.mul hp
  have heq : (fun q => R q * (q - 1) ^ k) =ᶠ[𝓝[>] 1] u :=
    eventually_nhdsWithin_of_forall fun q hq => h q hq
  have := tendsto_nhds_unique (hprod.congr' heq) hu
  exact hc (by simpa using this.symm)

end QOU.Observations.EnergyScale
