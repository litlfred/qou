import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic


/-!
# QOU.Archimedean.HopfDiquark — Hopf-linked quark pair

A diquark is two quarks in distinct color tubes joined by the
Hopf link.  The antisymmetric color structure (color antitriplet)
arises from the linking number orientation.

## References

- [alford1999] https://doi.org/10.1016/S0550-3213(98)00668-3
- [leitner2026] Ch. 7, §Strangelet Stability

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

noncomputable section

namespace QOU.Archimedean

/-- Color index: one of three color tubes (r, g, b). -/
abbrev ColorIndex := Fin 3

/-- Flavor index: u, d, s. -/
inductive Flavor where
  | up : Flavor
  | down : Flavor
  | strange : Flavor
deriving DecidableEq, Repr

/-- Crossing orientation of a quark: +1 (positive) or -1 (negative). -/
def Flavor.orientation : Flavor → Int
  | .up => 1
  | .down => -1
  | .strange => -1

/-- Crossing count of a quark's torus knot representative. -/
def Flavor.crossingCount : Flavor → ℕ
  | .up => 3       -- T_{2,3} trefoil
  | .down => 3     -- mirror T_{2,3}
  | .strange => 5  -- mirror T_{2,5} cinquefoil

/-- A Hopf diquark: two quarks in distinct color tubes, Hopf-linked. -/
structure HopfDiquark where
  /-- First quark flavor -/
  flavor₁ : Flavor
  /-- Second quark flavor -/
  flavor₂ : Flavor
  /-- First quark color tube -/
  color₁ : ColorIndex
  /-- Second quark color tube -/
  color₂ : ColorIndex
  /-- Colors must be distinct (antisymmetric pairing) -/
  color_distinct : color₁ ≠ color₂
  /-- Flavors must be distinct (most attractive channel) -/
  flavor_distinct : flavor₁ ≠ flavor₂

/-- The spectator color: the tube not participating in the diquark. -/
def HopfDiquark.spectatorColor (D : HopfDiquark) : ColorIndex :=
  -- The unique color ≠ color₁ and ≠ color₂
  if D.color₁ = 0 then (if D.color₂ = 1 then 2 else 1)
  else if D.color₁ = 1 then (if D.color₂ = 0 then 2 else 0)
  else (if D.color₂ = 0 then 1 else 0)

/-- Linking number of the Hopf link: +1 for the canonical orientation. -/
def hopf_linking_number : Int :=
  1

/-- Hopf link volume is zero (torus link, not hyperbolic). -/
-- Ref: [leitner2026] Ch. 4
def hopf_link_volume : ℝ :=
  0

/-- Crossing energy of the Hopf link at substrate parameter q.
    The Hopf link T_{2,2} has braid word σ₁², contributing
    2 positive crossings. -/
-- Ref: [leitner2026] Ch. 7
def hopf_crossing_energy (q : ℝ) : ℝ := q + q⁻¹

/-- The CFL gap: energy to break a single Hopf diquark. -/
-- Ref: [alford1999]
def cfl_gap (q : ℝ) : ℝ := hopf_crossing_energy q

/-- The CFL gap exceeds the classical value `2` by exactly `(q − 1)²/q`; so it is at
    least `2` for every `q > 0`. Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows"): at the substrate
    `q₀ ≈ 1.10998` the excess is about `0.011` Skein units, which is prose. -/
-- Ref: [leitner2026] Ch. 7
theorem cfl_gap_approx (q : ℝ) (hq : 0 < q) :
    cfl_gap q - 2 = (q - 1) ^ 2 / q ∧ 2 ≤ cfl_gap q := by
  unfold cfl_gap hopf_crossing_energy
  have hq0 : q ≠ 0 := hq.ne'
  have key : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  refine ⟨key, ?_⟩
  have : 0 ≤ (q - 1) ^ 2 / q := div_nonneg (sq_nonneg _) hq.le
  linarith

/-- Borromean binding per baryon number at substrate parameter q.
    Uses the topological mass formula with V_B = 7.32772. -/
-- Ref: [leitner2026] Ch. 7
def borromean_binding_per_baryon (q : ℝ) (hq : q > 1) : ℝ :=
  7.32772 / ((q - 1) / q) ^ 2

/-- Hopf diquark binding per baryon number.
    Three diquark pairs per two baryon-number units. -/
-- Ref: [leitner2026] Ch. 7
def diquark_binding_per_baryon (q : ℝ) : ℝ :=
  (3 / 2) * (q + q⁻¹)

/-- Borromean binding exceeds diquark binding throughout `1 < q ≤ 2`, a band that
    contains the substrate: there `q/(q − 1) ≥ 2`, so the Borromean term is at least
    `4 · 7.32772`, while `(3/2)(q + q⁻¹) ≤ 15/4`. Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows");
    the evaluation at `q₀` is prose. -/
-- Ref: [leitner2026] Ch. 7
theorem borromean_dominates_diquark (q : ℝ) (hq : 1 < q) (hq2 : q ≤ 2) :
    diquark_binding_per_baryon q < borromean_binding_per_baryon q hq := by
  unfold diquark_binding_per_baryon borromean_binding_per_baryon
  have hq0 : 0 < q := by linarith
  have hd : 0 < q - 1 := by linarith
  have hB : 4 * 7.32772 ≤ 7.32772 / ((q - 1) / q) ^ 2 := by
    rw [div_pow, div_div_eq_mul_div, le_div_iff₀ (by positivity)]
    have h2 : 2 * (q - 1) ≤ q := by linarith
    nlinarith [mul_le_mul h2 h2 (by linarith) hq0.le]
  have hD : (3 / 2) * (q + q⁻¹) ≤ 15 / 4 := by
    have hmul : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
    have hinv0 : 0 < q⁻¹ := inv_pos.mpr hq0
    nlinarith [mul_le_mul_of_nonneg_left (show q - 2 ≤ 0 by linarith) hinv0.le]
  linarith

end QOU.Archimedean

end
