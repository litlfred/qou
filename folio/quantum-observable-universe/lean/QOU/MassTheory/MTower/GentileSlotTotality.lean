import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.MassTheory.MTower.SlotTotality

/-!
# QOU.MassTheory.MTower.GentileSlotTotality

**N20: totality in the fugacity does not select the exclusion statistic** (2026-12-13).

`SlotTotality.totality_iff` shows that the totality principle `MassTotality` selects the
exclusion slot `1 + x·p` *within the two-letter alphabet* `Statistic = {exclusion, boson}`. This
file asks whether the fugacity direction of totality still selects exclusion once the alphabet is
widened to Gentile's intermediate statistics (G. Gentile, *Nuovo Cimento* 17 (1940) 493), where a
level holds at most `r` quanta and the slot factor is the truncated geometric series

  `gentileFactor r p x = ∑_{n=0}^{r} (x·p)^n`.

`r = 1` is the exclusion factor (`gentileFactor_one`), and the bosonic factor is the untruncated
series, whose real form `(1 − x·p)⁻¹` has a pole at `x = 1/p`.

Results:

* `one_le_gentileFactor`: for every finite order `r`, every level weight `p ≥ 0` and every
  fugacity `x ≥ 0`, the factor is at least `1`; so `gentileFactor_ne_zero`.
* `gentile_fugacityTotal`: every finite order passes the fugacity direction of totality.
* `gentileFactor_two_ne_exclusion`: order two is a different slot from exclusion (at `x = p = 1`
  the factors are `3` and `2`), so the passing orders are not one statistic in disguise.

Consequence (scope (a)): the fugacity direction of N20 excludes only *unbounded occupation*. That
the slot is the exclusion slot (`r = 1`) is carried by the restriction of the alphabet to
`{exclusion, boson}`, not by totality. The cited exclusion principle (a matter strand pair lies in
the `−q⁻¹` channel, `HeckeSignChannelIsFermi.sign_iff`) would give `r = 1` if slot levels are
labels of matter-strand states (identification I1 of the 2026-12-05 attack); that identification is
not proved here.

Ordered commutative ring, division-free. No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.GentileSlotTotality

open Finset QOU.MTower.SlotTotality

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- Gentile slot factor of order `r`: at most `r` quanta on a level of weight `p`, fugacity `x`. -/
def gentileFactor (r : ℕ) (p x : S) : S :=
  ∑ n ∈ range (r + 1), (x * p) ^ n

omit [LinearOrder S] [IsStrictOrderedRing S] in
/-- Order one is the exclusion factor `1 + x·p`. -/
theorem gentileFactor_one (p x : S) :
    gentileFactor 1 p x = slotFactor .exclusion p x := by
  simp [gentileFactor, slotFactor, Finset.sum_range_succ]

omit [LinearOrder S] [IsStrictOrderedRing S] in
/-- Order zero is the empty slot (factor `1`). -/
theorem gentileFactor_zero (p x : S) : gentileFactor 0 p x = 1 := by
  simp [gentileFactor]

/-- Every finite order gives a factor at least `1` on nonnegative weights and fugacities. -/
theorem one_le_gentileFactor (r : ℕ) {p x : S} (hp : 0 ≤ p) (hx : 0 ≤ x) :
    1 ≤ gentileFactor r p x := by
  unfold gentileFactor
  rw [Finset.sum_range_succ']
  have hxp : 0 ≤ x * p := mul_nonneg hx hp
  have hs : 0 ≤ ∑ n ∈ range r, (x * p) ^ (n + 1) :=
    Finset.sum_nonneg fun n _ => pow_nonneg hxp _
  simp only [pow_zero]
  linarith

theorem gentileFactor_ne_zero (r : ℕ) {p x : S} (hp : 0 ≤ p) (hx : 0 ≤ x) :
    gentileFactor r p x ≠ 0 :=
  (lt_of_lt_of_le one_pos (one_le_gentileFactor r hp hx)).ne'

/-- **Every finite Gentile order passes the fugacity direction of totality**, in the same form as
`SlotTotality.FugacityTotal`: no factor vanishes for a level weight in `(0, 1]` and `x ≥ 0`. -/
theorem gentile_fugacityTotal (r : ℕ) :
    ∀ p : S, 0 < p → p ≤ 1 → ∀ x : S, 0 ≤ x → gentileFactor r p x ≠ 0 :=
  fun _ hp _ _ hx => gentileFactor_ne_zero r hp.le hx

/-- Order two is not the exclusion slot: at `x = p = 1` the factors are `3` and `2`. -/
theorem gentileFactor_two_ne_exclusion :
    gentileFactor 2 (1 : S) 1 ≠ slotFactor .exclusion (1 : S) 1 := by
  simp [gentileFactor, slotFactor]
  norm_num

/-- The bosonic factor `1 − x·p` (the `SlotTotality` alphabet) fails where every Gentile order
passes: at `x = p = 1`. So within the widened family the fugacity direction separates only
"bounded occupation" from "unbounded occupation". -/
theorem boson_fails_gentile_passes (r : ℕ) :
    slotFactor .boson (1 : S) 1 = 0 ∧ gentileFactor r (1 : S) 1 ≠ 0 :=
  ⟨by simp [slotFactor], gentileFactor_ne_zero r zero_le_one zero_le_one⟩

end QOU.MTower.GentileSlotTotality
