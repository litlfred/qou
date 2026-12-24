/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.SectorWeightKink

/-!
# The sector weights of the decay functional are fixed by the first Markov move

The β-decay functional compares the traces of a neutron element and a proton element on two weight
spaces of three strands. A functional that is cyclic on each weight space is a multiple `c k` of
the trace on the space with `k` strands of the second letter, so the functional is given by its
sector weights `c 1` (letters `uud`) and `c 2` (letters `udd`). This file asks what fixes them.

Let `R` be a commutative ring, `q · qi = 1`, and let `Ř` be the braid generator on the last two of
`n + 2` strands. The condition is `KinkInvariant`: closing the last strand after one crossing `Ř`
gives a functional of the other `n + 1` strands that again depends only on the sector. It is the first
Markov move, up to an arbitrary factor in each sector, which covers a framing factor.

## Results

* `nucleon_ratio`: on three strands the condition concerns exactly the neutron and proton sectors, and
  it forces `c 2 = q² c 1`. The statement for any number of strands is `SectorKink.ratio_forced`, and
  `SectorKink.kinkInvariant_geometric` shows that the weights `s · q^{2k}` do satisfy the condition.
* `equal_weights`: equal weights on the two nucleon sectors are possible only if `(q² − 1) c = 0`. So
  the reading in which each sector trace is divided by its own total weight is excluded for `q² ≠ 1`.
* `exists_normaliser`: if a bar involution `q ↦ q⁻¹` exchanges the two sectors, then `c 1 = q⁻¹ s` and
  `c 2 = q s` with `s` invariant under the involution. One invariant factor `s` stays free.
* `decay_eq`: the functional is `s (q tr M_n − q⁻¹ tr M_p)`.

## What is not claimed

That the physical decay functional satisfies the two conditions; they are hypotheses. The factor `s` is not
fixed here: `s = 1/3` is the value per state and `s = 1/[2]³` is the share in the Markov trace. The functional
enters a mass difference only in a product with an energy scale, so `s` and that scale are one unknown.
-/

namespace QOU.Nuclear.DecayFunctionalKink

open QOU.SchurWeyl.SectorKink

variable {R : Type*} [CommRing R]

/-- **On three strands the condition concerns exactly the two nucleon sectors.** -/
theorem nucleon_ratio {q qi : R} (hq : q * qi = 1) {c : ℕ → R} (h : KinkInvariant q qi 1 c) :
    c 2 = q ^ 2 * c 1 := ratio_forced hq h le_rfl le_rfl

/-- **Equal weights on the two nucleon sectors** leave only `(q² − 1) c = 0`. -/
theorem equal_weights {q qi : R} (hq : q * qi = 1) {c : ℕ → R} (h : KinkInvariant q qi 1 c)
    (he : c 2 = c 1) : (q ^ 2 - 1) * c 1 = 0 := by
  linear_combination he - nucleon_ratio hq h

/-- **One invariant factor stays free** when an involution `q ↦ q⁻¹` exchanges the two sectors. -/
theorem exists_normaliser {q qi : R} (hq : q * qi = 1) (bar : R →+* R) (hbar : bar q = qi)
    {c : ℕ → R} (h : KinkInvariant q qi 1 c) (hc : bar (c 2) = c 1) :
    ∃ s, bar s = s ∧ c 1 = qi * s ∧ c 2 = q * s := by
  have hr := nucleon_ratio hq h
  have hs : bar (q * c 1) = q * c 1 := by
    have h1 : c 2 * qi = q * c 1 := by linear_combination qi * hr + q * c 1 * hq
    have h2 : qi * bar (c 1) = q * c 1 := by
      have h3 := congrArg bar hr
      rw [hc, map_mul, map_pow, hbar] at h3
      linear_combination (-q) * h3 - qi * bar (c 1) * hq
    rw [map_mul, hbar, h2]
  exact ⟨q * c 1, hs, by linear_combination (-c 1) * hq, by rw [hr]; ring⟩

/-- The converse: weights `q⁻¹ s` and `q s` with an invariant `s` are exchanged by the involution. -/
theorem bar_of_normaliser {q qi : R} (bar : R →+* R) (hbar : bar q = qi) {s : R} (hs : bar s = s) :
    bar (q * s) = qi * s := by rw [map_mul, hbar, hs]

/-- **The decay functional** of elements with sector traces `tp` and `tn`. -/
theorem decay_eq {q qi : R} (hq : q * qi = 1) (bar : R →+* R) (hbar : bar q = qi) {c : ℕ → R}
    (h : KinkInvariant q qi 1 c) (hc : bar (c 2) = c 1) :
    ∃ s, bar s = s ∧ ∀ tp tn : R, c 2 * tn - c 1 * tp = s * (q * tn - qi * tp) := by
  obtain ⟨s, hs, h1, h2⟩ := exists_normaliser hq bar hbar h hc
  exact ⟨s, hs, fun tp tn => by rw [h1, h2]; ring⟩

end QOU.Nuclear.DecayFunctionalKink
