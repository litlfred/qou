/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandBetaAmplitude

/-!
# C9-Λ round 6: which release rule a single trace forces

Issue #10846. Preregistration:
`docs/audits/2026-12-03-c9-lambda-release-rule-preregistration.md`.

The nine-strand release is `Λ·(2·L q + L Z_L − L Z_Ω)` (`release_decomposition`). Which lepton
weights `Z_L`, `Z_Ω` enter depends on the functional that reads the saddle. Two functionals are
single and natural; each forces one rule.

* `release_of_split_trace` (rule R1): if the saddle is read by a trace that is multiplicative on
  split words, `tr (x · sh y) = tr x · tr y` (Wenzl 1988, eq. (3.1), for every Markov trace on the
  Hecke tower), and the lepton word is the same before and after, then the release is `2Λ·L q`.
* `uniform_release_eq_lepton_ratio` (rule R2, already in `NineStrandBetaAmplitude`): if one
  charge-resolved functional weights every sector by `kWeight`, the K-weights cancel and the
  release is `Λ·(L t_L − L t_Ω)`.
* `release_eq_iff_shift`: the release equals any target `Λ·r` exactly when the lepton
  log-ratio is `r − 2·L q`. So a rule that hits the target must supply that shift.

Generic commutative rings, division-free. Scope (a): the theorems say what each functional gives,
not which functional is right.
-/

namespace QOU.Nuclear.NineStrandReleaseRule

open QOU.Nuclear.NineStrandBetaAmplitude

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **R1 from a split-multiplicative trace.** `sh` places the lepton block on the strands after the
core; `tr` is multiplicative on such split products. With the same lepton word `w` in both sectors,
the lepton factor cancels and the release is `2Λ·L q`. -/
theorem release_of_split_trace {M : Type*} [Monoid M] (sh : M →* M) (tr : M → Rˣ)
    (hmul : ∀ x y : M, tr (x * sh y) = tr x * tr y)
    (L : UnitLog R K) (Λ : K) (q κ : Rˣ) (c w : M) :
    kmsEnergy L Λ (kWeight q 1 3 * tr (c * sh w) * κ) -
        kmsEnergy L Λ (kWeight q 2 3 * tr (c * sh w) * κ) = 2 * Λ * L q := by
  have e : ∀ u : ℕ, kWeight q u 3 * tr (c * sh w) * κ = (kWeight q u 3 * tr c) * tr w * κ := by
    intro u; rw [hmul]; simp only [mul_assoc]
  rw [e 1, e 2, release_decomposition]
  ring

/-- **The shift a rule must supply.** The release equals `Λ·r` exactly when
`Λ·(L Z_L − L Z_Ω) = Λ·(r − 2·L q)`; with `Λ` a unit, when the lepton log-ratio is `r − 2·L q`. -/
theorem release_eq_iff_shift (L : UnitLog R K) (Λ : K) (hΛ : IsUnit Λ) (q κ tc ZΩ ZL : Rˣ)
    (r : K) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * ZΩ * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * ZL * κ) = Λ * r ↔
      L ZL - L ZΩ = r - 2 * L q := by
  rw [release_decomposition]
  constructor
  · intro h
    have h' : Λ * (L ZL - L ZΩ) = Λ * (r - 2 * L q) := by linear_combination h
    exact hΛ.mul_left_cancel h'
  · intro h
    linear_combination Λ * h

end QOU.Nuclear.NineStrandReleaseRule
