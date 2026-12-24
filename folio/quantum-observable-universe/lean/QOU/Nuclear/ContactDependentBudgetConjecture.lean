import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.Linarith

/-!
# Route A: a bond's share is fixed by the saturated budget, not by its endpoints' degrees

Owner card 2026-12-05 09:41Z ("A. Contact-dependent budget + FRDM base"), beans `qou-h1e0`,
`qou-brng`. Audit `docs/audits/2026-12-05-binding-scale-u1-kinetic-term.md`.

Production gives each bond of a degree-`d` nucleon the share `min(1, 3/d)`
(`ProductionBindingHypotheses.ThreeStrandPortCap`), so a nucleon of degree `d ≥ 3` always hands
out total share `3`: the pair part of the strong binding has no surface term. Route A replaces
this by one share `s` fixed by the saturated (bulk) budget, `s · zBulk = budget`; then a
nucleon's total share is `d · s`, equal to `budget` in the bulk (`totalShare_bulk`) and strictly
smaller for every nucleon with fewer contacts (`totalShare_lt_budget`).

`BondShareIsContactCount` is a primary conjecture with no instance. The corpus fixes the bulk
budget (`3` per strand-pair reading, `6` under W6) but does not derive that a surface bond keeps
the bulk share. Any scorecard row using it is Conditional on this class and must not be labelled
Derived. Stated over an ordered commutative ring, division-free (§7c).
-/

namespace QOU.Nuclear.ContactDependentBudgetConjecture

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (route A, no instance): every bond carries the same share `s`, whatever
the degrees of its endpoints. -/
class BondShareIsContactCount (share : K → K) (s : K) : Prop where
  share_eq : ∀ d : K, share d = s

/-- Total share handed out by a nucleon of degree `d`. -/
def totalShare (share : K → K) (d : K) : K := d * share d

section Conditional

variable {share : K → K} {s : K} [h : BondShareIsContactCount share s]
include h

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem totalShare_eq (d : K) : totalShare share d = d * s := by
  unfold totalShare
  rw [h.share_eq d]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A fully surrounded nucleon (degree `zBulk`, with `s · zBulk = budget`) hands out exactly the
saturated budget. -/
theorem totalShare_bulk {budget zBulk : K} (hs : s * zBulk = budget) :
    totalShare share zBulk = budget := by
  rw [totalShare_eq (s := s), mul_comm]
  exact hs

/-- A nucleon with fewer contacts than the bulk hands out strictly less: a surface term. -/
theorem totalShare_lt_budget {budget zBulk d : K} (hs : s * zBulk = budget) (hpos : 0 < s)
    (hd : d < zBulk) : totalShare share d < budget := by
  rw [totalShare_eq (s := s), ← hs]
  nlinarith

/-- The total share grows strictly with the number of contacts. -/
theorem totalShare_strictMono (hpos : 0 < s) : StrictMono (totalShare share) := by
  intro a b hab
  rw [totalShare_eq (s := s) a, totalShare_eq (s := s) b]
  nlinarith

end Conditional

end QOU.Nuclear.ContactDependentBudgetConjecture
