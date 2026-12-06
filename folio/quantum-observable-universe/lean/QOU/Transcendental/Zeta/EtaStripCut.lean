import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import QOU.Core.CutLimit

/-!
# The Dirichlet eta partial sums on the strip as a located cut

For every real `s > 0` the partial sums `Σ_{k ≤ n} (−1)^k (k+1)^(−s)` form a located cut: the
terms `(k+1)^(−s)` decrease to `0`, so the alternating series converges (Leibniz). This is the
cut-form half of `CriticalStripInputs.EtaStripContinuation`: it produces the point `η(s)`. What
stays admitted there is the identification `η(s) = (1 − 2^(1−s)) ζ(s)` on `0 < s < 1`
(the Hasse/Dirichlet step, `ContinuationInputs` H4), because `ζ` there is Mathlib's continuation.

Literature: Leibniz; Titchmarsh §2.1; Mathlib `Antitone.tendsto_alternating_series_of_tendsto_zero`.
Archimedean step: T2 `eta_partial_sums_cut`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.EtaStripCut

open Filter Topology QOU.Core.CutLimit

/-- **Eta partial sums are a located cut** for every `s > 0`. -/
theorem eta_partial_sums_cut {s : ℝ} (hs : 0 < s) :
    ∃ L : ℝ, ConvergesTo
      (fun n : ℕ => ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k * Real.rpow ((k : ℝ) + 1) (-s)) L := by
  have hanti : Antitone (fun k : ℕ => ((k : ℝ) + 1) ^ (-s)) := by
    intro a b hab
    exact Real.rpow_le_rpow_of_nonpos (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hab 1) (by linarith)
  have hzero : Tendsto (fun k : ℕ => ((k : ℝ) + 1) ^ (-s)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun x : ℝ => x ^ (-s)) atTop (𝓝 0) := tendsto_rpow_neg_atTop hs
    have h2 : Tendsto (fun k : ℕ => (k : ℝ) + 1) atTop atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    exact h1.comp h2
  obtain ⟨L, hL⟩ := hanti.tendsto_alternating_series_of_tendsto_zero hzero
  have h := (tendsto_add_atTop_iff_nat 1).2 hL
  refine ⟨L, convergesTo_of_tendstoEps fun ε hε => ?_⟩
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
  exact ⟨N, fun n hn => by simpa [Real.dist_eq] using hN n hn⟩

end QOU.Transcendental.Zeta.EtaStripCut
