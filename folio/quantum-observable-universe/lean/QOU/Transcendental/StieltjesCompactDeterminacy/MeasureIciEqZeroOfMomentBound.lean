import QOU.Transcendental.StieltjesCompactDeterminacy.AeNonnegOfHasStieltjesMoments
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 2 of 10: `measure_Ici_eq_zero_of_moment_bound`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 measure_Ici_eq_zero_of_moment_bound
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- Markov step: under geometric moment bounds, `μ([R', ∞)) = 0` for
every `R' > R ≥ 0`. -/
lemma measure_Ici_eq_zero_of_moment_bound {μ : Measure ℝ} [IsFiniteMeasure μ]
    {M : ℕ → ℝ} (h : HasStieltjesMoments μ M) {C R : ℝ} (hR : 0 ≤ R)
    (hM : ∀ k, M k ≤ C * R ^ k) {R' : ℝ} (hR' : R < R') :
    μ (Ici R') = 0 := by
  have hR'pos : 0 < R' := lt_of_le_of_lt hR hR'
  have hnn := ae_nonneg_of_hasStieltjesMoments h
  -- μ.real (Ici R') ≤ C * (R/R')^k for every k
  have hbound : ∀ k : ℕ, μ.real (Ici R') ≤ C * (R / R') ^ k := by
    intro k
    have hmk := mul_meas_ge_le_integral_of_nonneg
      (f := fun s : ℝ => s ^ k) (hnn.mono fun s hs => pow_nonneg hs k)
      (h.2 k).1 (R' ^ k)
    rw [(h.2 k).2] at hmk
    have hsub : Ici R' ⊆ {x : ℝ | R' ^ k ≤ x ^ k} := by
      intro x hx
      exact pow_le_pow_left₀ hR'pos.le hx k
    have hmono : μ.real (Ici R') ≤ μ.real {x : ℝ | R' ^ k ≤ x ^ k} :=
      measureReal_mono hsub
    have hpk : 0 < R' ^ k := pow_pos hR'pos k
    have h1 : R' ^ k * μ.real (Ici R') ≤ C * R ^ k :=
      le_trans (mul_le_mul_of_nonneg_left hmono hpk.le) (le_trans hmk (hM k))
    rw [div_pow, ← mul_div_assoc, le_div_iff₀ hpk]
    linarith
  have hlim : Tendsto (fun k : ℕ => C * (R / R') ^ k) atTop (𝓝 0) := by
    have := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hR hR'pos.le)
      ((div_lt_one hR'pos).2 hR')
    simpa using this.const_mul C
  have hle : μ.real (Ici R') ≤ 0 :=
    ge_of_tendsto hlim (Eventually.of_forall hbound)
  have h0 : μ.real (Ici R') = 0 := le_antisymm hle measureReal_nonneg
  exact (measureReal_eq_zero_iff (measure_ne_top μ _)).1 h0
end QOU.MathlibExt.StieltjesCompactDeterminacy
