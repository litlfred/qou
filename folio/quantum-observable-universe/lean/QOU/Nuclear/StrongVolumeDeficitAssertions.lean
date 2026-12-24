import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

/-!
# The three candidate assertions for the strong-volume deficit (stated, not proved)

Owner card 2026-12-05 (option A, "State all three, derive blind"), beans `qou-h1e0`, `qou-brng`.
Audit `docs/audits/2026-12-05-strong-volume-deficit-map.md`.

Production keeps, in the bulk, only the bonds inside each alpha quartet and gives the
contacts between different quartets zero weight. Each class below says what one route to the
missing weight must prove. None has an instance, so every row using one is Conditional on it
and must not be labelled Derived. No measured value appears in any statement: the fitted
constant lives only in the probe.

* `JunctionWeightFormula`: the junction of two vertex-disjoint quartets has a trace weight
  `junction`, and the strong volume is the capped-bond part plus `junction` per inter-quartet
  contact (route 1, Hafstad-Teller contact in braid form).
* `OctahedralCellFormula`: an octahedral cell with a repeated colour has a Turaev-Viro weight
  `oct`, and the strong volume is the capped-bond part plus `oct` per cell (route 2).
* Route 3 (a bond draws one fundamental port) is already stated as
  `QOU.Nuclear.BondFundamentalPortConjecture.BondUsesOneFundamentalPort`.

`junction_mul_eq_oct_mul` proves the two formulas cannot both hold unless the two extra terms
agree on every cluster: at most one route is the right one. Generic `CommRing` (§7c).
-/

namespace QOU.Nuclear.StrongVolumeDeficitAssertions

variable {Cl K : Type*} [CommRing K]

/-- Route 1 (primary conjecture, no instance): strong volume = capped part + a junction trace
weight per inter-quartet contact. -/
class JunctionWeightFormula (strong : Cl → K) (capped inter : Cl → ℕ) (b junction : K) :
    Prop where
  strong_eq : ∀ c : Cl, strong c = b * (capped c : K) + junction * (inter c : K)

/-- Route 2 (primary conjecture, no instance): strong volume = capped part + a Turaev-Viro
weight per octahedral cell. -/
class OctahedralCellFormula (strong : Cl → K) (capped cells : Cl → ℕ) (b oct : K) :
    Prop where
  strong_eq : ∀ c : Cl, strong c = b * (capped c : K) + oct * (cells c : K)

/-- Conditional on route 1, two clusters with equal capped part differ in strong volume by the
junction weight times the difference of their inter-quartet contact counts. -/
theorem strong_sub_of_junction {strong : Cl → K} {capped inter : Cl → ℕ} {b j : K}
    [h : JunctionWeightFormula strong capped inter b j] {c d : Cl}
    (hcd : capped c = capped d) :
    strong c - strong d = j * ((inter c : K) - (inter d : K)) := by
  rw [h.strong_eq c, h.strong_eq d, hcd]; ring

/-- At most one route: if both formulas hold with the same capped part, the two extra terms
agree on every cluster. -/
theorem junction_mul_eq_oct_mul {strong : Cl → K} {capped inter cells : Cl → ℕ} {b j o : K}
    [h1 : JunctionWeightFormula strong capped inter b j]
    [h2 : OctahedralCellFormula strong capped cells b o] (c : Cl) :
    j * (inter c : K) = o * (cells c : K) := by
  have e := (h1.strong_eq c).symm.trans (h2.strong_eq c)
  exact add_left_cancel e

end QOU.Nuclear.StrongVolumeDeficitAssertions
