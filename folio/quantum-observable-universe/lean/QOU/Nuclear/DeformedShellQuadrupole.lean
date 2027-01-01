import Mathlib.Tactic
import QOU.Nuclear.BohrWheelerSpheroidShapeFactors

/-!
# Quadrupole-deformed shell well: what is proved, what is cited, what is assumed

Bean `qou-jn4w`, probe D18 (`computations/probes/shell_coulomb_attribution/`). The user asked
for a deformed (quadrupole) well test, Lean first, with nothing wired until a compiled
Conditional class exists. This file is that class plus the parts that can be proved.

Everything is over a generic strict linearly ordered commutative ring `R` (with `5` invertible
where division by `5` enters); no `ℝ`, no measured value.

## §1 Liquid-drop stiffness (cited: `[bohr-wheeler1939]`, proved here)

Bohr and Wheeler give the energy of a small quadrupole distortion `α` of a charged drop as
`(2/5)·E_s·α² − (1/5)·E_C·α²`, with `E_s`, `E_C` the spherical surface and Coulomb energies.
The formula was cited; it is now derived from the second-order surface and Coulomb shape
factors of `QOU.Nuclear.BohrWheelerSpheroidShapeFactors` (`bwDeformationEnergy_from_shape_factors`,
the Coulomb half conditional on the cited layer decomposition there), and the drop resists
deformation exactly when `E_C < 2·E_s` (`bwDeformationEnergy_pos_iff`). The corpus has **no derived** `E_s`, `E_C`
(`bw-mass-decomposition-dictionary`: the A^{-1/3} law is an import), so §3 takes the stiffness
as a premise, not as these coefficients.

## §2 Axial splitting and the zero-gap count (cited: `[nilsson1955]`, proved here)

In an axially symmetric well a spherical level of degeneracy `2k` (`k = j + 1/2`) splits into
`k` Kramers doublets labelled by `Ω`. Filling the level two by two, the gap above an even
filling `2i` (`1 ≤ i < k`) is the spacing between doublet `i` and doublet `i + 1`.
* Spherical (all doublets equal): every one of the `k − 1` inner even fillings has gap `0`
  (`spherical_inner_gap_zero`). This is the D17 zero-gap mechanism.
* Split (strictly increasing doublets): every inner even filling has a positive gap
  (`split_inner_gap_pos`).

## §3 Named hypothesis (premise, not derived)

`DeformedShellSelectionHypothesis`: the shell energy `shellE β` of the corpus folded-Yukawa
well with its sharp surface deformed by `β·Y₂₀` (same range, spin-orbit coefficient, depth),
plus a macroscopic stiffness `k ≥ 0`, selects the deformation `βstar` minimising
`k·β² + shellE β`. Proved from it (`deformed_of_shell_gain`): if some `β ≠ 0` gains more
shell energy than it costs in stiffness, the selected shape is deformed. Any compute row that
uses the deformed well may be wired only as **Conditional** on this class.
-/

namespace QOU.Nuclear.DeformedShellQuadrupole

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### §1 Liquid-drop stiffness -/

/-- Bohr–Wheeler quadrupole deformation energy `(2/5)·E_s·α² − (1/5)·E_C·α²` (formula cited from
`[bohr-wheeler1939]`, stated over `[CommRing R]` via `Ring.inverse 5`). -/
noncomputable def bwDeformationEnergy (Es Ec α : R) : R :=
  (2 * Ring.inverse 5) * Es * α ^ 2 - Ring.inverse 5 * Ec * α ^ 2

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The energy is the stiffness `(2E_s − E_C)/5` times `α²`. -/
theorem bwDeformationEnergy_eq (Es Ec α : R) :
    bwDeformationEnergy Es Ec α = (2 * Es - Ec) * Ring.inverse 5 * α ^ 2 := by
  unfold bwDeformationEnergy; ring

/-- For a genuine distortion (`α ≠ 0`) with `5` invertible, the drop resists deformation iff
`E_C < 2·E_s`. -/
theorem bwDeformationEnergy_pos_iff (h5 : IsUnit (5 : R)) (Es Ec α : R) (hα : α ≠ 0) :
    0 < bwDeformationEnergy Es Ec α ↔ Ec < 2 * Es := by
  rw [bwDeformationEnergy_eq]
  have h5pos : (0 : R) < Ring.inverse 5 := by
    by_contra hle
    push Not at hle
    have h05 : (0 : R) < 5 := by norm_num
    have hmul : (5 : R) * Ring.inverse 5 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h05.le hle
    rw [Ring.mul_inverse_cancel (5 : R) h5] at hmul
    exact not_le.mpr zero_lt_one hmul
  have h2 : 0 < Ring.inverse 5 * α ^ 2 := mul_pos h5pos (sq_pos_of_ne_zero hα)
  rw [mul_assoc]
  constructor
  · intro h
    have : 0 < 2 * Es - Ec := pos_of_mul_pos_left h h2.le
    linarith
  · intro h
    have : 0 < 2 * Es - Ec := by linarith
    exact mul_pos this h2

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The cited formula is derived.** `5 · bwDeformationEnergy` at `α = 2b` is exactly the
deformation energy assembled from the shape factors proved in
`QOU.Nuclear.BohrWheelerSpheroidShapeFactors` (`5 B_s = 5 + 8b²`, `5 B_C = 5 − 4b²`;
`BohrWheelerSpheroid.deformation_energy_b2`). -/
theorem bwDeformationEnergy_from_shape_factors (h5 : IsUnit (5 : R)) (Es Ec b : R) :
    5 * bwDeformationEnergy Es Ec (2 * b)
      = (Es * (5 + 8 * b ^ 2) + Ec * (5 - 4 * b ^ 2)) - 5 * (Es + Ec) := by
  unfold bwDeformationEnergy
  linear_combination (8 * Es * b ^ 2 - 4 * Ec * b ^ 2) * Ring.mul_inverse_cancel (5 : R) h5

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The same energy as the ring-level stiffness law: `5 E(2b) = 4 (2E_s − E_C) b²`. -/
theorem bwDeformationEnergy_two_mul (h5 : IsUnit (5 : R)) (Es Ec b : R) :
    5 * bwDeformationEnergy Es Ec (2 * b) = 4 * (2 * Es - Ec) * b ^ 2 := by
  rw [bwDeformationEnergy_from_shape_factors h5,
    QOU.Nuclear.BohrWheelerSpheroid.deformation_energy_b2]

/-! ### §2 Axial splitting -/

/-- Gap above the even filling `2 i` of a level split into doublets `e : ℕ → R`. -/
def innerGap (e : ℕ → R) (i : ℕ) : R := e (i + 1) - e i

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Spherical level (all doublets at one energy): every inner even filling has zero gap. -/
theorem spherical_inner_gap_zero (c : R) (i : ℕ) : innerGap (fun _ => c) i = 0 := by
  simp [innerGap]

/-- Split level (strictly increasing doublets, as in an axial well): every even filling has a
positive gap. -/
theorem split_inner_gap_pos (e : ℕ → R) (he : StrictMono e) (i : ℕ) : 0 < innerGap e i := by
  unfold innerGap; exact sub_pos.mpr (he (Nat.lt_succ_self i))

omit [IsStrictOrderedRing R] in
/-- In a spherical level of `2k` states, the inner even fillings `2, 4, …, 2k − 2` number
`k − 1`, and all of them have zero gap. -/
theorem spherical_zero_gap_count (c : R) (k : ℕ) :
    ((Finset.Ico 1 k).filter (fun i => innerGap (fun _ => c) i = 0)).card = k - 1 := by
  simp [spherical_inner_gap_zero]

/-! ### §3 Named hypothesis and its consequence -/

/-- **Named hypothesis (premise for D18).** The deformed-well shell energy `shellE` and a
non-negative macroscopic stiffness `k` select the shape `βstar` that minimises
`k·β² + shellE β`. -/
class DeformedShellSelectionHypothesis (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Strutinsky shell energy of the `β·Y₂₀`-deformed corpus well. -/
  shellE : R → R
  /-- Macroscopic stiffness against deformation (a premise: not derived in the corpus). -/
  k : R
  k_nonneg : 0 ≤ k
  /-- The selected deformation. -/
  βstar : R
  /-- It minimises total deformation energy. -/
  βstar_min : ∀ β, k * βstar ^ 2 + shellE βstar ≤ k * β ^ 2 + shellE β

variable [h : DeformedShellSelectionHypothesis R]

/-- If a nonzero deformation gains more shell energy than its stiffness cost, the selected
shape is deformed. -/
theorem deformed_of_shell_gain (β : R) (hgain : h.k * β ^ 2 + h.shellE β < h.shellE 0) :
    h.βstar ≠ 0 := by
  intro h0
  have := h.βstar_min β
  rw [h0] at this
  simp at this
  linarith

/-- With zero stiffness (selection by shell energy alone, the D18 primary arm), the selected
shape has shell energy no higher than the spherical one. -/
theorem shell_le_spherical_of_k_zero (hk : h.k = 0) : h.shellE h.βstar ≤ h.shellE 0 := by
  have := h.βstar_min 0
  rw [hk] at this
  simpa using this


end QOU.Nuclear.DeformedShellQuadrupole
