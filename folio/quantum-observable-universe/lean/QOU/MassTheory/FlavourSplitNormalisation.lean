/-
Copyright (c) 2026 litlfred. All rights reserved.

# The `1/4` in `t_pn = 1/2 − δ/4` is a normalisation Jacobian, not a constant

Bean `qou-qqm4`. The corpus defines the substrate flavour split
(`ident:flavor-split-aether-mass`, `_li_2_q_util.flavor_split_leading`) as

    δ  =  Δm / M_N        with   Δm = m_n − m_p   and   M_N = (m_p + m_n)/2

— normalised by the **mean** nucleon mass.  With that normalisation,
`1/2 − δ/4` is *identically* the proton's mass fraction of the pair
(`tPN_mean_normalised`), and the `4` is `2 × 2`: one factor because `M_N` is a
mean rather than a sum, one because `Δm` is a full difference rather than a
half-split.

§7c: pure commutative-ring identities over `[CommRing R] [Invertible (2 : R)]`
with total mass unit `s : Rˣ` witnessing `(s : R) = m_p + m_n`.  No ordering, no
`Real.sqrt`, no archimedean construct.  Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-06-29-color-weighting-coverage-and-flavor-split-closed-form.md
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

namespace QOU.Mass.FlavourSplitNormalisation

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- The substrate flavour split normalised by the **mean** nucleon mass
`(m_p + m_n)/2`, i.e. `2 (m_n − m_p) · s⁻¹` for `(s : R) = m_p + m_n`. -/
def deltaMean (mp mn : R) (s : Rˣ) : R := 2 * (mn - mp) * (↑s⁻¹ : R)

/-- The same split normalised by the **sum** `m_p + m_n` instead. -/
def deltaSum (mp mn : R) (s : Rˣ) : R := (mn - mp) * (↑s⁻¹ : R)

/-- **The production `pn` weight is the proton's mass fraction — and the `1/4`
is what the mean-normalisation costs.** -/
theorem tPN_mean_normalised (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    ⅟(2 : R) - deltaMean mp mn s * ⅟(2 : R) ^ 2 = mp * (↑s⁻¹ : R) := by
  unfold deltaMean
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have hss : (mp + mn) * (↑s⁻¹ : R) = 1 := by rw [← hs]; exact s.mul_inv
  calc ⅟(2 : R) - 2 * (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2
      = ⅟(2 : R) * ((mp + mn) * (↑s⁻¹ : R)) -
          2 * (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2 := by
          rw [hss]; ring
    _ = mp * (↑s⁻¹ : R) := by
          linear_combination
            (mp * (↑s⁻¹ : R) - (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R)) * h2

/-- **Under sum-normalisation the coefficient is `1/2`, not `1/4`.** -/
theorem tPN_sum_normalised (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    ⅟(2 : R) - deltaSum mp mn s * ⅟(2 : R) = mp * (↑s⁻¹ : R) := by
  unfold deltaSum
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have hss : (mp + mn) * (↑s⁻¹ : R) = 1 := by rw [← hs]; exact s.mul_inv
  calc ⅟(2 : R) - (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R)
      = ⅟(2 : R) * ((mp + mn) * (↑s⁻¹ : R)) - (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) := by
          rw [hss, mul_one]
    _ = mp * (↑s⁻¹ : R) * ((2 : R) * ⅟(2 : R)) := by ring
    _ = mp * (↑s⁻¹ : R) := by rw [h2, mul_one]

/-- **And `1/4` is positively WRONG under sum-normalisation**, by a residual that
vanishes only when the two masses agree. -/
theorem quarter_is_wrong_under_sum_normalisation (mp mn : R) (s : Rˣ)
    (hs : (s : R) = mp + mn) :
    ⅟(2 : R) - deltaSum mp mn s * ⅟(2 : R) ^ 2 - mp * (↑s⁻¹ : R) =
      (mn - mp) * ⅟(2 : R) ^ 2 * (↑s⁻¹ : R) := by
  unfold deltaSum
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have h4 : (4 : R) * ⅟(2 : R) ^ 2 = 1 := by
    calc (4 : R) * ⅟(2 : R) ^ 2 = ((2 : R) * ⅟(2 : R)) ^ 2 := by ring
      _ = 1 := by rw [h2, one_pow]
  have hss : (mp + mn) * (↑s⁻¹ : R) = 1 := by rw [← hs]; exact s.mul_inv
  calc ⅟(2 : R) - (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2 - mp * (↑s⁻¹ : R)
      = ⅟(2 : R) * ((2 : R) * ⅟(2 : R)) * ((mp + mn) * (↑s⁻¹ : R)) -
          (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2 -
          mp * (↑s⁻¹ : R) * ((4 : R) * ⅟(2 : R) ^ 2) := by
          rw [h2, hss, h4]; ring
    _ = (mn - mp) * ⅟(2 : R) ^ 2 * (↑s⁻¹ : R) := by ring

/-- **And the weight on the `pp` letter is the NEUTRON's mass fraction.** -/
theorem wPP_mean_normalised (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    ⅟(2 : R) + deltaMean mp mn s * ⅟(2 : R) ^ 2 = mn * (↑s⁻¹ : R) := by
  unfold deltaMean
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self (2 : R)
  have hss : (mp + mn) * (↑s⁻¹ : R) = 1 := by rw [← hs]; exact s.mul_inv
  calc ⅟(2 : R) + 2 * (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2
      = ⅟(2 : R) * ((mp + mn) * (↑s⁻¹ : R)) +
          2 * (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R) ^ 2 := by
          rw [hss]; ring
    _ = mn * (↑s⁻¹ : R) := by
          linear_combination
            (mn * (↑s⁻¹ : R) + (mn - mp) * (↑s⁻¹ : R) * ⅟(2 : R)) * h2

omit [Invertible (2 : R)] in
/-- The two weights are convex: they sum to `1` for any unit total mass. -/
theorem crossWeights_sum_one (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    mn * (↑s⁻¹ : R) + mp * (↑s⁻¹ : R) = 1 := by
  calc mn * (↑s⁻¹ : R) + mp * (↑s⁻¹ : R)
      = (mp + mn) * (↑s⁻¹ : R) := by ring
    _ = 1 := by rw [← hs, s.mul_inv]

/-- Direct mass-weighted interpolation `(ma·ta + mb·tb)·s⁻¹`. -/
def directInterp (ma mb ta tb : R) (s : Rˣ) : R := (ma * ta + mb * tb) * (↑s⁻¹ : R)

/-- Crossed mass-weighted interpolation `(mb·ta + ma·tb)·s⁻¹` (production `pn` letter). -/
def crossInterp (ma mb ta tb : R) (s : Rˣ) : R := (mb * ta + ma * tb) * (↑s⁻¹ : R)

/-- **The production `pn` weight is the CROSS interpolation**, identically. -/
theorem crossInterp_eq_tPN (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    crossInterp mp mn 0 1 s = ⅟(2 : R) - deltaMean mp mn s * ⅟(2 : R) ^ 2 := by
  rw [tPN_mean_normalised mp mn s hs]
  unfold crossInterp
  ring

/-- **The direct interpolation is the `δ ↦ −δ` reflection.** -/
theorem directInterp_eq_reflected (mp mn : R) (s : Rˣ) (hs : (s : R) = mp + mn) :
    directInterp mp mn 0 1 s = ⅟(2 : R) + deltaMean mp mn s * ⅟(2 : R) ^ 2 := by
  rw [wPP_mean_normalised mp mn s hs]
  unfold directInterp
  ring

/-- **The two differ by `δ/2`.** -/
theorem direct_sub_cross_eq_deltaMean_half (mp mn : R) (s : Rˣ)
    (hs : (s : R) = mp + mn) :
    directInterp mp mn 0 1 s - crossInterp mp mn 0 1 s = deltaMean mp mn s * ⅟(2 : R) := by
  rw [directInterp_eq_reflected mp mn s hs, crossInterp_eq_tPN mp mn s hs]
  linear_combination (deltaMean mp mn s * ⅟(2 : R)) * mul_invOf_self (2 : R)

/-- **Both interpolations fix a like pair**, for any unit mass `m` (with total
mass unit `2·m`) and any endpoint value `t`. -/
theorem crossInterp_like_pair (m : Rˣ) (t : R) :
    crossInterp (m : R) (m : R) t t (unitOfInvertible (2 : R) * m) = t := by
  unfold crossInterp
  have h2m : (↑((unitOfInvertible (2 : R) * m)⁻¹) : R) = (↑m⁻¹ : R) * ⅟(2 : R) := by
    rw [mul_inv_rev, Units.val_mul]
    rfl
  rw [h2m]
  calc ((m : R) * t + (m : R) * t) * ((↑m⁻¹ : R) * ⅟(2 : R))
      = t * ((2 : R) * ⅟(2 : R)) * ((m : R) * (↑m⁻¹ : R)) := by ring
    _ = t := by rw [mul_invOf_self, m.mul_inv, mul_one, mul_one]

/-- The same for `directInterp`. -/
theorem directInterp_like_pair (m : Rˣ) (t : R) :
    directInterp (m : R) (m : R) t t (unitOfInvertible (2 : R) * m) = t := by
  unfold directInterp
  have h2m : (↑((unitOfInvertible (2 : R) * m)⁻¹) : R) = (↑m⁻¹ : R) * ⅟(2 : R) := by
    rw [mul_inv_rev, Units.val_mul]
    rfl
  rw [h2m]
  calc ((m : R) * t + (m : R) * t) * ((↑m⁻¹ : R) * ⅟(2 : R))
      = t * ((2 : R) * ⅟(2 : R)) * ((m : R) * (↑m⁻¹ : R)) := by ring
    _ = t := by rw [mul_invOf_self, m.mul_inv, mul_one, mul_one]

/-- The residual under sum-normalisation is nonzero whenever `m_n ≠ m_p`. -/
theorem normalisations_distinguishable (mp mn : R) (s : Rˣ)
    (hs : (s : R) = mp + mn) (hne : mn ≠ mp) :
    ⅟(2 : R) - deltaSum mp mn s * ⅟(2 : R) ^ 2 - mp * (↑s⁻¹ : R) ≠ 0 := by
  rw [quarter_is_wrong_under_sum_normalisation mp mn s hs]
  intro hz
  have hdiff : mn - mp = 0 := by
    calc mn - mp
        = (mn - mp) * ((2 : R) * ⅟(2 : R)) ^ 2 * ((s : R) * (↑s⁻¹ : R)) := by
            rw [mul_invOf_self, s.mul_inv, one_pow, mul_one, mul_one]
      _ = ((mn - mp) * ⅟(2 : R) ^ 2 * (↑s⁻¹ : R)) * ((4 : R) * (s : R)) := by ring
      _ = 0 := by rw [hz, zero_mul]
  exact hne (sub_eq_zero.mp hdiff)

end QOU.Mass.FlavourSplitNormalisation
