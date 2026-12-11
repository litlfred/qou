import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.StrandPairCapHalfBudget

/-!
# Conjecture W6: a nuclear bond uses one fundamental port

The baryon density web has `6` fundamental ports (`ckm_ket_vs_density_port_cap`). A bond rule
fixes how many of them one inter-nucleon bond uses, `p`; a nucleon of degree `d` then gives each
of its bonds the share `portCap p d = min(1, 6/(p·d))`.

* `p = 2` (one conjugate strand pair per bond) is production: `portCap 2 = cap3Strand`.
* `p = 1` (one fundamental port per bond) is reading W6 (audit
  `docs/audits/2026-12-04-extensive-term-per-contact-shape.md`).

`BondUsesOneFundamentalPort` states W6 as a primary conjecture. It has no instance: the
corpus does not derive which `p` a bond uses (bean `qou-brng`). Scorecard rows that use W6 are
Conditional on this class and must not be labelled Derived.
-/

namespace QOU.Nuclear.BondFundamentalPortConjecture

open QOU.Nuclear.CKMWebPortCapAndModeSum

/-- Share of a degree-`d` nucleon's `6` density-web ports given to each bond when every bond uses
`p` ports: `min(1, 6 · (p·d)⁻¹)`, with `Ring.inverse`, over an ordered commutative ring (owner
ruling 2026-12-07: no fractions). -/
noncomputable def portCap {K : Type*} [CommRing K] [LinearOrder K] (p : ℕ) (d : K) : K :=
  if d ≤ 0 then 1 else min 1 (6 * Ring.inverse ((p : K) * d))

/-- Production's strand-pair rule is the case `p = 2` (where `2` is a unit). -/
theorem portCap_two_eq_cap3Strand {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hu2 : IsUnit (2 : K)) (d : K) : portCap 2 d = cap3Strand d := by
  unfold portCap cap3Strand
  split_ifs with h
  · rfl
  · congr 1
    have e := Ring.mul_inverse_cancel (2 : K) hu2
    push_cast
    rw [Ring.mul_inverse_rev]
    linear_combination (3 * Ring.inverse d) * e

/-- Primary conjecture W6 (no instance). `share d` is the nuclear bond rule: the share of a
degree-`d` nucleon's binding budget that each of its bonds receives. W6 says it is the port cap
for one fundamental port per bond, not for a strand pair. -/
class BondUsesOneFundamentalPort (K : Type*) [CommRing K] [LinearOrder K] (share : K → K) :
    Prop where
  share_eq : ∀ d : K, share d = portCap 1 d

/-- Conditional on W6, a bond's share at degree `d > 0` is `min(1, 6 · d⁻¹)`. -/
theorem share_of_W6 {K : Type*} [CommRing K] [LinearOrder K] {share : K → K}
    [h : BondUsesOneFundamentalPort K share] {d : K} (hd : 0 < d) :
    share d = min 1 (6 * Ring.inverse d) := by
  rw [h.share_eq d]
  unfold portCap
  rw [if_neg (not_le.mpr hd)]
  simp

/-- Conditional on W6, at degree `d ≥ 6` (a unit) each bond gets exactly twice the strand-pair
share `cap3Strand d`: the bulk bond weight doubles, while nucleons of degree `≤ 3` are unchanged. -/
theorem share_eq_two_mul_cap3Strand_of_W6 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {share : K → K} [BondUsesOneFundamentalPort K share]
    {d : K} (hu : IsUnit d) (hd : 6 ≤ d) : share d = 2 * cap3Strand d := by
  have hd0 : 0 < d := by linarith
  rw [share_of_W6 (share := share) hd0]
  unfold cap3Strand
  rw [if_neg (not_le.mpr hd0)]
  have e : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  have hi := ring_inverse_pos hu hd0
  have h1 : 6 * Ring.inverse d ≤ 1 := by nlinarith
  have h2 : 3 * Ring.inverse d ≤ 1 := by nlinarith
  rw [min_eq_right h1, min_eq_right h2]
  ring

end QOU.Nuclear.BondFundamentalPortConjecture
