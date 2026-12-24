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

/-! ## Round 7: the K-weight is fixed by one up and one down strand

Preregistration: `docs/audits/2026-12-03-c9-lambda-round7-core-and-scale-preregistration.md`.
The pivot of `U_q(sl₂)` is `K^{±1}` (Kassel XIV.4.1, XIV.6.4), acting as `q` on an up strand and
`q⁻¹` on a down strand. A weight that is multiplicative over sectors and takes those two values is
`kWeight`; so the core's `q²` (`kWeight_p_eq_sq_mul_n`) is forced, up to the global sign `q ↔ q⁻¹`. -/

theorem weight_eq_pow_of_mul (w : ℕ → ℕ → Rˣ) (q : Rˣ) (h0 : w 0 0 = 1)
    (hmul : ∀ a b c d : ℕ, w (a + c) (b + d) = w a b * w c d)
    (hup : w 1 1 = q) (hdn : w 0 1 = q⁻¹) (u d : ℕ) :
    w u (u + d) = q ^ u * q⁻¹ ^ d := by
  induction u with
  | zero =>
    induction d with
    | zero => simpa using h0
    | succ d ih =>
      have h := hmul 0 d 0 1
      simp only [Nat.add_zero, Nat.zero_add] at h ih ⊢
      rw [h, ih, hdn, pow_succ, mul_assoc]
  | succ u ih =>
    have h := hmul u (u + d) 1 1
    rw [show u + 1 + d = u + d + 1 by omega, h, ih, hup, pow_succ]
    rw [mul_right_comm]

/-- **The K-weight is unique.** -/
theorem kWeight_unique (w : ℕ → ℕ → Rˣ) (q : Rˣ) (h0 : w 0 0 = 1)
    (hmul : ∀ a b c d : ℕ, w (a + c) (b + d) = w a b * w c d)
    (hup : w 1 1 = q) (hdn : w 0 1 = q⁻¹) (u d : ℕ) :
    w u (u + d) = kWeight q u (u + d) := by
  rw [weight_eq_pow_of_mul w q h0 hmul hup hdn u d]
  unfold kWeight
  rw [two_mul, pow_add, pow_add]
  group

/-! ## Round 8: an anchor under R2

Preregistration: `docs/audits/2026-12-03-c9-lambda-round8-r2-anchor-preregistration.md`.
Under R2 the release is `Λ·(L t_L − L t_Ω)`. With an anchor `m_e = −Λ·L Z_X` the scale drops
out: `Q·L Z_X = −m_e·(L t_L − L t_Ω)`. So the anchor state alone decides `Q_β/m_e`. -/

theorem r2_anchor_release_ratio (L : UnitLog R K) (Λ me Q : K) (tL tΩ ZX : Rˣ)
    (hanchor : me = kmsEnergy L Λ ZX) (hQ : Q = Λ * (L tL - L tΩ)) :
    Q * L ZX = -(me * (L tL - L tΩ)) := by
  subst hanchor hQ
  unfold kmsEnergy
  ring

end QOU.Nuclear.NineStrandReleaseRule
