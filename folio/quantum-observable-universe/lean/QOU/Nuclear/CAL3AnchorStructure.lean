/-
Copyright (c) 2026 litlfred. All rights reserved.

# The CAL-3 anchor structure for the Q_β c_3 coefficient

What it would mean to CAL-3-anchor `c_3` (the Q_β precision-ladder rung that is a
near-match, not a derivation — registry §3). The odd channel of `c_3` factors as

    c_3^odd  =  κ_(2,1)(q_0) · S ,

a **derived, pure-q, bar-odd fibre carrier** `κ_(2,1)(q) = (q−1)³(q+1)/q²`
(`ZBarParity.kappa21_bar_odd`, ZBarParity §3) times a **single archimedean scalar
`S`** — "the single archimedean leak" the whole ladder carries. Numerically (this
session): `κ_(2,1)(q_0) ≈ 0.00228` (anchor-rigid), `S ≈ −908` (proton) / `−887`
(muon), and the entire c_3 cross-anchor swing (2.42 %) lives in `S`, not `κ`.

**This file proves what is provable about that structure; it does NOT close the
keystone.** The open, un-formalized content is the identification `S = g(P_avg^π)` —
that `S` is fixed by the CAL-3 datum (the pion/meson scale) rather than read off
Q_β. That link is a conjecture; per the anti-laundering discipline (§"Conditional-
proved ≠ premise-established") it is deliberately **not** axiomatised as a Lean
class here — doing so would be vacuous (any `S` is trivially `g(P_avg^π)` for some
`g`). The genuine open question is cross-anchor rigidity of a single categorical
`g`, which no Lean scaffold establishes.

Provable pieces (all sorry-free, over `[CommRing R]` with unit carriers `Rˣ`):
1. `kappa21`, `kappa21_ne_zero` — the carrier is nonzero away from `q ∈ {1,−1}`
   for `q : Rˣ` in an integral domain, so the factorization `S := c_3^odd · κ⁻¹`
   is well-defined where `κ` is invertible.
2. `c3odd_bar_odd_of_factor` — `κ·S` with `κ` bar-odd and `S` bar-fixed (an
   archimedean constant) is bar-odd: the factorization sits in the odd channel
   (standing reading, KC6/KC10), inheriting its parity from `κ`, not `S`.
3. `c3_swing_factorization` — the cross-anchor ratio `(κa·Sa)·(κb·Sb)⁻¹` factors
   into the pure-q carrier ratio `κa·κb⁻¹` times the scalar ratio `Sa·Sb⁻¹`: the
   swing is isolated in `S`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

namespace QOU.QBeta.CAL3Anchor

variable {R : Type*}

/-- The derived bar-odd fibre carrier of the `c_3` odd channel:
    `κ_(2,1)(q) = (q−1)³(q+1)·q⁻²` over `[CommRing R]` for a unit `q : Rˣ`.
    (Same object as `ZBarParity.kappaNum/kappaDen`, packaged as a Laurent element.) -/
def kappa21 [CommRing R] (q : Rˣ) : R :=
  ((q : R) - 1) ^ 3 * ((q : R) + 1) * (↑q⁻¹ : R) ^ 2

/-- **The carrier is nonzero away from `q ∈ {1, −1}` for `q : Rˣ` in a domain.**
    Hence `S := c_3^odd · κ_(2,1)(q_0)⁻¹` is well-defined whenever `κ` is a unit
    (in particular over a field at `q_0 ≈ 1.11 ∉ {0,1,−1}`). -/
theorem kappa21_ne_zero [CommRing R] [IsDomain R] (q : Rˣ)
    (h1 : (q : R) ≠ 1) (hm1 : (q : R) ≠ -1) : kappa21 q ≠ 0 := by
  unfold kappa21
  have hqi2 : (↑q⁻¹ : R) ^ 2 ≠ 0 := pow_ne_zero 2 (Units.ne_zero q⁻¹)
  refine mul_ne_zero (mul_ne_zero (pow_ne_zero 3 ?_) ?_) hqi2
  · exact sub_ne_zero.mpr h1
  · intro hcontra
    exact hm1 (add_eq_zero_iff_eq_neg.mp hcontra)

/-- **The odd-channel factorization sits in the bar-odd part.** If the `c_3` odd
    channel is `κ·S` with `κ` bar-odd (`σ κ = −κ`, the carrier) and `S` bar-fixed
    (`σ S = S`, an archimedean constant), then it is bar-odd. The parity is
    inherited from the carrier `κ`, NOT from the archimedean scalar `S` — so
    anchoring `S` cannot change the channel's parity (consistent with the
    standing reading KC6/KC10: parity gates test the odd part). -/
theorem c3odd_bar_odd_of_factor [CommRing R] (σ : R →+* R) (κ S : R)
    (hκ : σ κ = -κ) (hS : σ S = S) : σ (κ * S) = -(κ * S) := by
  rw [map_mul, hκ, hS]; ring

/-- **The cross-anchor swing is isolated in `S`.** For invertible carriers
    `κb, Sb : Rˣ`, the ratio of the factorized odd channel at two anchors factors
    into the pure-q carrier ratio times the scalar ratio:
    `(κa·Sa)·(κb·Sb)⁻¹ = (κa·κb⁻¹)·(Sa·Sb⁻¹)`. Since `κ` is a pure-q function
    (anchor-rigid to the ppb the anchors differ by), the entire c_3 cross-anchor
    swing lives in `Sa·Sb⁻¹`. -/
theorem c3_swing_factorization [CommRing R] (κa Sa : R) (κb Sb : Rˣ) :
    (κa * Sa) * (↑(κb * Sb)⁻¹ : R) = (κa * (↑κb⁻¹ : R)) * (Sa * (↑Sb⁻¹ : R)) := by
  rw [mul_inv_rev, Units.val_mul]
  ring

/-- **`S` is the single archimedean leak (not derived).** The identity
    `S = c_3^odd · κ_(2,1)(q_0)⁻¹` merely *defines* `S`; it carries no content until
    `S` is fixed independently. The open keystone is the identification of `S`
    with a CAL-3-class quantity `g(P_avg^π)` — deliberately not axiomatised (a class
    `S = g P_avg^π` is vacuously satisfiable; the real content is cross-anchor
    rigidity of a single categorical `g`, which is unproved). This lemma records
    only the unit cancellation of the defining ratio over `[CommRing R]`. -/
theorem S_welldefined [CommRing R] (c3odd : R) (κ : Rˣ) :
    (κ : R) * (c3odd * (↑κ⁻¹ : R)) = c3odd := by
  calc (κ : R) * (c3odd * (↑κ⁻¹ : R))
      = c3odd * ((κ : R) * (↑κ⁻¹ : R)) := by ring
    _ = c3odd := by rw [Units.mul_inv, mul_one]

end QOU.QBeta.CAL3Anchor
