import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import QOU.BraidsAndKnots.ConfinedParticle

/-!
# Level Sufficiency (`prop:level-sufficiency`, de-vacuated — `qou-z3k1`)

For any Markov trace family `T : HeckeCoset.MarkovTraceFamily K q qi z` over an
arbitrary commutative ring `[CommRing K]` (`q * qi = 1`), the iterated Hecke
inclusion `heckeInclLE K q qi n₀ n₁ h : H_{n₀}(q) ↪ H_{n₁}(q)` (`n₀ ≤ n₁`)
preserves the Markov trace identically:

  `T.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) = T.tr n₀ x`.

By uniqueness of Markov trace families at fixed parameter `z`
(`HeckeCoset.markovTrace_unique`), any second family `S` at the same `z` yields
the identical trace on the unfolded element.

This replaces the superseded self-assuming `LevelSufficient` typeclass projection
(`def LevelSufficiency ... := hi.trace_eq`, bean `qou-z3k1`) with the constructive
Hecke-tower proof from `HeckeTemperleyLieb.HeckeColimitFamilyTrace`.

## References

- [prop:level-sufficiency]
- [jones1987] https://doi.org/10.2307/1971403
- [leitner2026] nuclear-interactions/level-sufficiency
-/

namespace QOU.BraidKnot

open QOU.Archimedean
open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.HeckeColimitFamilyTrace

/-- Coarse strand upper bound on the active Wedderburn support `k_max(P, q)` of a
    confined particle `P`. -/
-- Ref: [leitner2026] braids-and-knots/confinement-level
def kMax (P : ConfinedParticle) (_q : R_q) : ℕ :=
  P.markovClass.strandCount

section HeckeTowerTrace

variable {K : Type*} [CommRing K] {q qi z : K}

/-- **Level sufficiency (constructive Hecke-tower proof).**
    For every Markov trace family `T` over `[CommRing K]`, unfolding along the
    iterated Hecke inclusion `H_{n₀}(q) ↪ H_{n₁}(q)` (`n₀ ≤ n₁`) preserves the
    Markov trace identically. -/
-- Ref: [jones1987] §3 (The Markov trace)
-- Ref: [leitner2026] nuclear-interactions/level-sufficiency
theorem level_sufficiency
    (T : HeckeCoset.MarkovTraceFamily K q qi z)
    (n₀ n₁ : ℕ) (h : n₀ ≤ n₁) (x : Hecke K q qi n₀) :
    T.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) = T.tr n₀ x :=
  trFam_inclLE T n₀ n₁ h x

/-- **Level sufficiency (trace-family-independent form).**
    By uniqueness of Markov trace families at fixed `z` (`HeckeCoset.markovTrace_unique`),
    computing the unfolded trace with any family `S` agrees with the coarse trace
    under `T`. -/
-- Ref: [jones1987] §3 (The Markov trace)
-- Ref: [leitner2026] nuclear-interactions/level-sufficiency
theorem level_sufficiency_trace_independent
    (T S : HeckeCoset.MarkovTraceFamily K q qi z)
    (n₀ n₁ : ℕ) (h : n₀ ≤ n₁) (x : Hecke K q qi n₀) :
    S.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) = T.tr n₀ x := by
  rw [← HeckeCoset.markovTrace_unique T S n₁, level_sufficiency T n₀ n₁ h x]

/-- **Default-coarse corollary.** Computing the Markov trace at the coarsest
    level `n₀` equals the trace at any deeper unfolded level `n₁ ≥ n₀`. -/
-- Ref: [leitner2026] nuclear-interactions/level-sufficiency
theorem default_coarse_exact
    (T : HeckeCoset.MarkovTraceFamily K q qi z)
    (n₀ n₁ : ℕ) (h : n₀ ≤ n₁) (x : Hecke K q qi n₀) :
    T.tr n₀ x = T.tr n₁ (heckeInclLE K q qi n₀ n₁ h x) :=
  (level_sufficiency T n₀ n₁ h x).symm

end HeckeTowerTrace

end QOU.BraidKnot
