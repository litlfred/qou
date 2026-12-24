import QOU.Transcendental.MassTheory.DilogPartBRiemannTail.TailAbsLe

/-!
# Dilog Part B — B3.3 / B3.4 in their bean-stated forms

The analytic content of B3.3 (telescoping left-Riemann error) and B3.4 (tail
bound, `qⁿ ≤ e^{−n(1−q)}`) is proved in `DilogPartAConvergence.lean`
(`riemann_error_bound`, `tail_bound`, `pow_le_exp_neg_mul`).  This file
restates them exactly as the beans `qou-e86p` / `qou-8f2p` phrase them, with
`h(u) = −log(1 − x u)/u`, `0 < x < 1`, `0 < q < 1`:

* **B3.3** `|Σ_{k<n} h(qᵏ)(qᵏ−qᵏ⁺¹) − ∫_{qⁿ}^1 h| ≤ (1−q)(h(1)−h(qⁿ)) ≤ (1−q)(−log(1−x))`;
* **B3.4** `|∫₀^{qⁿ} h| ≤ qⁿ/(1−x)`, `qⁿ ≤ e^{−n(1−q)}`, and `qⁿ → 0` along any
  family with `n(1−q) → ∞`.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit

The earlier steps of this file are a chain of modules under `DilogPartBRiemannTail/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tendsto_pow_zero_of_mul_one_sub
-/

namespace QOU.Archimedean
open _root_.DilogReflection
open _root_.DilogPartAConvergence

open intervalIntegral MeasureTheory Filter Topology

/-- **B3.4 (decay).** Along any family with `n(1−q) → ∞` (and `q > 0`),
    `qⁿ → 0`, via `0 < qⁿ ≤ e^{−n(1−q)}` (`pow_le_exp_neg_mul`). -/
theorem tendsto_pow_zero_of_mul_one_sub {ι : Type*} {l : Filter ι}
    {q : ι → ℝ} {n : ι → ℕ} (hq0 : ∀ i, 0 < q i)
    (hn : Tendsto (fun i => (n i : ℝ) * (1 - q i)) l atTop) :
    Tendsto (fun i => q i ^ n i) l (𝓝 0) := by
  have hexp : Tendsto (fun i => Real.exp (-((n i : ℝ) * (1 - q i)))) l (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp hn
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hexp
    (fun i => (pow_pos (hq0 i) _).le) (fun i => pow_le_exp_neg_mul (hq0 i) (n i))

end QOU.Archimedean
