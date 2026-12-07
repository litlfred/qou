import HeckeTemperleyLieb.HeckeColimitFamilyTrace

/-!
# `prop:level-sufficiency` — the Markov trace is preserved along an unfolding

An unfolding morphism `P → P↑` of the confinement category carries the class of
`K ∈ H_{n₀}(q)` to the class of `ι(K) ∈ H_{n₁}(q)`, where `ι` is the Hecke
inclusion that leaves the extra strands idle. The proposition is that the
Markov trace does not change: `tr(ι x) = tr x`.

* `markovTrace_unfold_eq` — for every Markov trace family, the trace at level
  `n₁` of the included element equals the trace at level `n₀`
  (the iterated inclusion `heckeInclLE`, composed one strand at a time).
* `markovTrace_unfold_eq_of_unique` — the value does not depend on which Markov
  trace family is used: by `markovTrace_unique`, any two families with the same
  parameter `z` agree level by level, so the trace computed after unfolding with
  one family equals the trace computed before unfolding with any other.

The coverage condition `k_max(P, q, n) ≤ n` is not a hypothesis: the equality
holds for every unfolding. Trace-class invariants are functions of the trace, so
they inherit the equality with no further argument.

## Base ring (§7c)

Generic `[CommRing K]`, `q qi : K`; no ordering, no `ℝ`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] nuclear-interactions/level-sufficiency
-/

namespace QOU.BraidsAndKnots.LevelSufficiencyTrace

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}

/-- **Level sufficiency (Hecke core).** The Markov trace is preserved by the
iterated Hecke inclusion `H_{n₀}(q) ↪ H_{n₁}(q)`, `n₀ ≤ n₁`. -/
theorem markovTrace_unfold_eq (T : HeckeCoset.MarkovTraceFamily K q qi z)
    (n₀ n₁ : ℕ) (h : n₀ ≤ n₁) (x : Hecke K q qi n₀) :
    T.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) = T.tr n₀ x :=
  trFam_inclLE T n₀ n₁ h x

/-- **Level sufficiency, trace-independent form.** For any two Markov trace
families with the same parameter `z`, the trace of the unfolded element under the
one equals the trace of the coarse element under the other. -/
theorem markovTrace_unfold_eq_of_unique (T S : HeckeCoset.MarkovTraceFamily K q qi z)
    (n₀ n₁ : ℕ) (h : n₀ ≤ n₁) (x : Hecke K q qi n₀) :
    S.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) = T.tr n₀ x := by
  rw [← HeckeCoset.markovTrace_unique T S n₁, markovTrace_unfold_eq T n₀ n₁ h x]

end QOU.BraidsAndKnots.LevelSufficiencyTrace
