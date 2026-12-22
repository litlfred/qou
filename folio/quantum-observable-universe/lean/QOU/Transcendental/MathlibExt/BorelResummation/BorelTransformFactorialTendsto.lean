import QOU.Transcendental.MathlibExt.BorelResummation

/-!
# `BorelResummation`, step 2 of 11: `borelTransform_factorial_tendsto`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransform_factorial_tendsto
-/

namespace Borel

open scoped Nat
open Filter

/-- **The conditional class is genuinely inhabited** — a sorry-free witness.
    The Borel transform of the series `Σ n! zⁿ` (radius of convergence `0`;
    divergent for every `z ≠ 0`) is the geometric series `Σ zⁿ`, which
    converges on `|z| < 1` to `(1 − z)⁻¹`. This is the concrete analytic
    content that pins `BorelTransformConverges` down to a real convergence
    statement (as opposed to an empty marker): the partial Borel transforms
    of the factorial series tend to `(1 − z)⁻¹`. -/
theorem borelTransform_factorial_tendsto {z : ℝ} (hz : |z| < 1) :
    Filter.Tendsto (fun N => partialBorel (fun k => (k ! : ℝ)) N z) Filter.atTop
      (nhds (1 - z)⁻¹) := by
  have hsum : HasSum (fun n => z ^ n) (1 - z)⁻¹ :=
    hasSum_geometric_of_norm_lt_one (by rwa [Real.norm_eq_abs])
  have h1 : Filter.Tendsto (fun N => ∑ n ∈ Finset.range (N + 1), z ^ n)
      Filter.atTop (nhds (1 - z)⁻¹) :=
    hsum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  simpa only [partialBorel_factorial] using h1

end Borel
