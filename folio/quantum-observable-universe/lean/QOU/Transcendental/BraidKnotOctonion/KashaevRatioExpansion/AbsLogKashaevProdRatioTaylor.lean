import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioLe
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-!
# `KashaevRatioExpansion`, step 3 of 6: `abs_log_kashaevProd_ratio_taylor`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_kashaevProd_ratio_taylor
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **The Gaussian appears.**  Taylor-expanding `Λ` about `θ_k` turns the
main-term difference into `linear + quadratic`, with the cubic remainder paid
for by `M`, any bound on `1/sin²` between the two angles.

`u = k' − k` is a real number, not a natural: `k'` may sit on either side of
`k`, and the statement is the same in both directions.

The quadratic coefficient `π·cot θ_k/N` is the `a` of a Gaussian `e^{−a u²}`
once `cot θ_k < 0` — which holds throughout `(π/2, π)`, where the saddle
lives. -/
theorem abs_log_kashaevProd_ratio_taylor {N k k' : ℕ} (hk : 1 ≤ k) (hkN : k < N)
    (hk' : 1 ≤ k') (hk'N : k' < N) (hN : 4 ≤ N) {M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N), 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        1 / Real.sin x ^ 2 ≤ M) :
    |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
           + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
             * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
           + (Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
              - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N)))
           + (π / (6 * (N : ℝ)))
             * (Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
                - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)))|
      ≤ logKashaevErr N k + logKashaevErr N k'
        + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  have hNne : (N : ℝ) ≠ 0 := ne_of_gt hNpos
  have hpine : π ≠ 0 := ne_of_gt hpi
  have h1 := abs_log_kashaevProd_ratio_le hk hkN hk' hk'N hN
  have h2 := abs_Lob_taylor_two hmem hM
  -- `M ≥ 0`, needed for the cubic bound to be usable
  have hMnn : 0 ≤ M := by
    have hmem0 : ((k : ℝ) * π / N) ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N) :=
      Set.left_mem_uIcc
    have hx := (hmem _ hmem0).1
    have hxπ := (hmem _ hmem0).2
    have hspos : 0 < Real.sin ((k : ℝ) * π / N) :=
      Real.sin_pos_of_pos_of_lt_pi hx hxπ
    have := hM _ hmem0
    have hq : 0 < 1 / Real.sin ((k : ℝ) * π / N) ^ 2 := by positivity
    linarith
  -- the offset in angle is `u·π/N`
  have habs : |(k' : ℝ) * π / N - (k : ℝ) * π / N|
      = |(k' : ℝ) - (k : ℝ)| * (π / N) := by
    rw [show (k' : ℝ) * π / N - (k : ℝ) * π / N = ((k' : ℝ) - (k : ℝ)) * (π / N) by
      ring, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < π / N)]
  rw [habs] at h2
  -- The remainder `R`, written exactly as `abs_Lob_taylor_two` produces it so
  -- that `h2` applies to it verbatim.  No `set` here: `unfold logKashaevMain`
  -- below regenerates raw terms, and a `set` variable and its own body are
  -- distinct atoms to `ring`.
  have hkey : (Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
           + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
             * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
           + (Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
              - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N)))
           + (π / (6 * (N : ℝ)))
             * (Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
                - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)))
      = ((Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
          - (logKashaevMain N k' - logKashaevMain N k))
        + (-(2 * (N : ℝ) / π))
          * (Lob ((k' : ℝ) * π / N)
             - (Lob ((k : ℝ) * π / N)
                - Real.log (2 * Real.sin ((k : ℝ) * π / N))
                  * ((k' : ℝ) * π / N - (k : ℝ) * π / N)
                - (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
                  * (((k' : ℝ) * π / N - (k : ℝ) * π / N) ^ 2 / 2))) := by
    unfold logKashaevMain
    field_simp
    ring
  rw [hkey]
  refine le_trans (abs_add_le _ _) ?_
  have hR : |(-(2 * (N : ℝ) / π))
        * (Lob ((k' : ℝ) * π / N)
           - (Lob ((k : ℝ) * π / N)
              - Real.log (2 * Real.sin ((k : ℝ) * π / N))
                * ((k' : ℝ) * π / N - (k : ℝ) * π / N)
              - (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
                * (((k' : ℝ) * π / N - (k : ℝ) * π / N) ^ 2 / 2)))|
      ≤ M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2) := by
    rw [abs_mul, abs_neg, abs_of_pos (by positivity : (0 : ℝ) < 2 * (N : ℝ) / π)]
    refine le_trans (mul_le_mul_of_nonneg_left h2
      (by positivity : (0 : ℝ) ≤ 2 * (N : ℝ) / π)) (le_of_eq ?_)
    field_simp
    ring
  linarith


end QOU.Knot.FigureEightVolume
