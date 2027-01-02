import QOU.Nuclear.QuartetCellShareInvariant
import QOU.Nuclear.TwoEndedProjectorShare

/-!
# The size of the quartet cell follows from two bond-share rules and one closing rule

Bean `qou-h1e0`. Audit `docs/audits/2027-01-02-quartet-cell-two-ended.md`.

Three rules are taken as they stand on the pages and only combined here:

* a bond's occupancy at one end is the trace of the projector onto the bond channel (`ProjectorBondShare`), which
  gives `(q²+1)² s = q²` for an open bond;
* a bond's share is the sum of the occupancies at its two ends (`BondEnergyCountsBothEnds`);
* the bonds of a complete quartet are read on the four-strand vacuum module, with the same trace
  (`QuartetCellShareInvariant.tau`).

Results.

* `tau_bond12 … tau_bond14`: each of the six bonds has trace `d` on the vacuum module, and the full bond has `2 d`. So
  the occupancy at one end is `½` (`closed_occupancy`), at every `q`.
* `closed_share_one`: with two ends the share of a bond in a closed quartet is `1`, at every `q`. This is the full share
  that the port cap gives the lone quartet, here without the port cap.
* `cell_increment`: closing a quartet adds `(q²+1)² Δ = (q²+1)² − 2q²` per bond, and `half_le_increment`: `1 ≤ 2Δ`, with
  equality exactly at `q² = 1` (`increment_eq_half_iff`).
* `cell_term`: at the classical bulk share (`2 u = 1`) the six bonds, four of weight `b` and two of weight `w b`, gain
  `w₄` with `2 w₄ = (4 + 2w) b`. This is the equation of the quartet cell term.
* `no_cell_if_closed_everywhere`: if the bulk bonds were read closed too, the gain would be zero.

Ring-first, no division, no measured value.
-/

namespace QOU.Nuclear.QuartetCellTwoEnded

open QOU.Nuclear.QuartetBondSumHalf QOU.Nuclear.QuartetCellShareInvariant QOU.Nuclear.TwoEndedProjectorShare

section Ring

variable {R : Type*} [CommRing R] (q qi : R)

/-- The three bonds of strands that are not neighbours: a neighbouring bond carried across by the braid. -/
def e₁₃ (v : R × R) : R × R := br q (e₂ q qi) (e₁ q qi (bri qi (e₂ q qi) v))
def e₂₄ (v : R × R) : R × R := br q (e₃ q qi) (e₂ q qi (bri qi (e₃ q qi) v))
def e₁₄ (v : R × R) : R × R :=
  br q (e₃ q qi) (br q (e₂ q qi) (e₁ q qi (bri qi (e₂ q qi) (bri qi (e₃ q qi) v))))

/-- The six bonds of the quartet, in a list. -/
def bonds : List (R × R → R × R) := [e₁ q qi, e₂ q qi, e₃ q qi, e₁₃ q qi, e₂₄ q qi, e₁₄ q qi]

theorem tau_bond12 : tau (e₁ q qi) = d q qi := by simp [tau, e₁]

theorem tau_bond23 : tau (e₂ q qi) = d q qi := by simp [tau, e₂]

theorem tau_bond34 : tau (e₃ q qi) = d q qi := by simp [tau, e₃]

theorem tau_bond13 (hq : q * qi = 1) : tau (e₁₃ q qi) = d q qi := by
  simp only [tau, e₁₃, br, bri, e₁, e₂, d]
  linear_combination (q + qi) * hq

theorem tau_bond24 (hq : q * qi = 1) : tau (e₂₄ q qi) = d q qi := by
  simp only [tau, e₂₄, br, bri, e₃, e₂, d]
  linear_combination (q + qi) * hq

theorem tau_bond14 (hq : q * qi = 1) : tau (e₁₄ q qi) = d q qi := by
  simp only [tau, e₁₄, br, bri, e₁, e₂, e₃, d]
  linear_combination ((q + qi) * (1 + q * qi)) * hq

/-- Every one of the six bonds has the trace `d` on the vacuum module. -/
theorem tau_bond (hq : q * qi = 1) : ∀ e ∈ bonds q qi, tau e = d q qi := by
  simp [bonds, tau_bond12, tau_bond23, tau_bond34, tau_bond13 q qi hq, tau_bond24 q qi hq, tau_bond14 q qi hq]

/-- The full bond, `d` times the identity, has the trace `2 d`. -/
theorem tau_full_bond : tau (fun v : R × R => (d q qi * v.1, d q qi * v.2)) = 2 * d q qi := by
  simp only [tau]; ring

/-- The occupancy `s` of a bond in a closed quartet, defined by `τ(e) = s · τ(full bond)`, is one half at every `q`. -/
theorem closed_occupancy (hq : q * qi = 1) (hd : ∀ x : R, d q qi * x = 0 → x = 0) {e : R × R → R × R}
    (he : e ∈ bonds q qi) {s : R} (hs : tau e = s * tau (fun v : R × R => (d q qi * v.1, d q qi * v.2))) :
    2 * s = 1 := by
  rw [tau_bond q qi hq e he, tau_full_bond] at hs
  have := hd (2 * s - 1) (by linear_combination -hs)
  linear_combination this

/-- With two ends the share of a bond in a closed quartet is the full share `1`, at every `q`. -/
theorem closed_share_one (hq : q * qi = 1) (hd : ∀ x : R, d q qi * x = 0 → x = 0) {e : R × R → R × R}
    (he : e ∈ bonds q qi) {s u : R} [h : BondEnergyCountsBothEnds s s u]
    (hs : tau e = s * tau (fun v : R × R => (d q qi * v.1, d q qi * v.2))) : u = 1 := by
  rw [h.share]; linear_combination closed_occupancy q qi hq hd he hs

variable {q}

/-- What closing adds to the share of one bond: the closed share `1` less the open two-ended share `u`. -/
theorem cell_increment {s u : R} [BondEnergyCountsBothEnds s s u] (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) :
    (q ^ 2 + 1) ^ 2 * (1 - u) = (q ^ 2 + 1) ^ 2 - 2 * q ^ 2 := by
  linear_combination -two_ended_projector_share (s := s) (u := u) hs

/-- At the bulk share one half, closing the six bonds (four of weight `b`, two of weight `w b`) gains `w₄` with
`2 w₄ = (4 + 2w) b`, the equation of the quartet cell term. -/
theorem cell_term {u b w w₄ : R} (hu : 2 * u = 1) (h : w₄ = (1 - u) * (4 * b + 2 * (w * b))) :
    2 * w₄ = (4 + 2 * w) * b := by
  rw [h]; linear_combination (-(4 * b + 2 * (w * b))) * hu

/-- If the bulk bonds were read on closed quartets too, closing a quartet would gain nothing. -/
theorem no_cell_if_closed_everywhere {u W w₄ : R} (hu : u = 1) (h : w₄ = (1 - u) * W) : w₄ = 0 := by
  rw [h, hu]; ring

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : R}

/-- Closing a quartet adds at least one half to the share of each bond. -/
theorem half_le_increment {s u : R} [BondEnergyCountsBothEnds s s u] (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) :
    1 ≤ 2 * (1 - u) := by
  linarith [two_ended_share_le_half (s := s) (u := u) hs]

/-- It adds exactly one half only at the classical point. -/
theorem increment_eq_half_iff {s u : R} [BondEnergyCountsBothEnds s s u] (hs : (q ^ 2 + 1) ^ 2 * s = q ^ 2) :
    2 * (1 - u) = 1 ↔ q ^ 2 = 1 := by
  rw [← two_ended_share_eq_half_iff (s := s) (u := u) hs]
  constructor <;> intro h <;> linarith

end Ordered

end QOU.Nuclear.QuartetCellTwoEnded
