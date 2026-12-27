/-
-- Scope (c₃): `c₃ = 0.297 MeV` in this file is the retired value on the `grouped` intra-nucleon word (convention C). The computed A=3 cluster energy on the canonical `borromean` word at convention D is `0.1915 MeV` (witness computations/deltalambda/borromean-h9-magnitude-lift.witness.json, read by computations/a3_cluster_c3.py; bean qou-cds5). No theorem here uses the number.
# The "1.6× A=3 magnitude near-miss" is dimensionally ill-posed AND scale-ambiguous

The corpus (#4364 / three-walls) compares the 3-body cluster `c₃ = 0.297` — a genuine ENERGY in MeV
(`E₀·(1−τ_Borr)`) — directly to the DIMENSIONLESS simplex coefficient `μ₃ = 0.4708`
(`ρ_strong(3) − ρ_grad(3)`). `borromean_h9_magnitude_lift_probe.py:188` admits the pun: *"target
μ₃ = 0.4708 (dimensionless, read as MeV)."* But repairing it does **not** give a single honest gap: the
categorical binding scale is UNPINNED — the master formula `B = m_e·|Σ y_λ χ^λ sgn f^λ|` undershoots
the DEUTERON itself by `C_knot = B_AME/B_cat = 2.2246/0.3801 ≈ 5.85×`, an explicitly FITTED (not
derived) deficit ratio = the open Δ_λ gate. Normalizing `c₃` by the AME deuteron gives a 3.53×
UNDERSHOOT; by the categorical deuteron (scale-consistent, `E₀/m_e` cancels) a 1.66× OVERSHOOT — the
two differ by exactly `C_knot`. So the "1.6× near-miss" is an artifact of the unpinned scale, spanning
overshoot-to-undershoot; the one unambiguous object is `C_knot`, the open gate. **Self-correction:** an
earlier version of this file asserted "the honest gap is 3.53×" — that picked one normalization and
over-claimed; corrected here. scope-(a) calibration; no fit; nothing wired. The numbers in this
header are a comparison with data; no theorem below contains one.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring

namespace QOU.MassTheory.A3UnitsConsistency

variable {R : Type*} [CommRing R]

/-- **The correction factor is exactly `B`.** Over any commutative ring `R`, for invertible scale
units `μ, c, B : Rˣ`, comparing `c` to `μ` gives `μ / c` while normalizing `c ↦ c / B` gives
`μ / (c / B)`, and their ratio in `Rˣ` is identically `B`:
`(μ / (c / B)) / (μ / c) = B`. Here `B = B(²H)`. -/
theorem units_correction_is_scale (μ c B : Rˣ) :
    (μ / (c / B)) / (μ / c) = B := by
  calc (μ / (c / B)) / (μ / c)
      = (μ * μ⁻¹) * (c * c⁻¹) * B := by
        simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, mul_comm, mul_left_comm, mul_assoc]
    _ = B := by rw [mul_inv_cancel, mul_inv_cancel, one_mul, one_mul]

/-- **The two normalizations differ by exactly `C_knot`** (`(c₃/B_cat)/(c₃/B_AME) = B_AME/B_cat`), so
the A=3 gap swings across the whole open-gate factor. The near-miss is therefore an artifact of the
unpinned categorical binding scale, not a robust proximity. -/
theorem normalizations_differ_by_c_knot (c b1 b2 : Rˣ) :
    (c / b2) / (c / b1) = b1 / b2 := by
  calc (c / b2) / (c / b1)
      = (c * c⁻¹) * (b1 / b2) := by
        simp only [div_eq_mul_inv, mul_inv_rev, inv_inv, mul_comm, mul_left_comm, mul_assoc]
    _ = b1 / b2 := by rw [mul_inv_cancel, one_mul]

/-- **The sign of the gap depends on the scale.** If the cluster energy `c` falls short of the
target `μ > 0` in units of `b1` and exceeds it in units of `b2`, then `b2 < b1`. The two verdicts
together say only that the scales differ, so neither is a property of `c` alone. -/
theorem gap_sign_change_forces_scale_gap {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] {μ c b1 b2 : S} (hμ : 0 < μ)
    (hunder : c < μ * b1) (hover : μ * b2 < c) : b2 < b1 :=
  lt_of_mul_lt_mul_left (hover.trans hunder) hμ.le

/-- **Transitive chain rule for three binding scale normalizations (`qou-j0j8`).**
For any unit cluster energy `c` and three unit normalization scales `b1, b2, b3 : Rˣ`,
the product of the pairwise relative normalization ratios equals `b1 / b3`. -/
theorem normalizations_chain_rule (c b1 b2 b3 : Rˣ) :
    ((c / b2) / (c / b1)) * ((c / b3) / (c / b2)) = b1 / b3 := by
  rw [normalizations_differ_by_c_knot c b1 b2, normalizations_differ_by_c_knot c b2 b3]
  simp only [div_eq_mul_inv]
  have h : b1 * b2⁻¹ * (b2 * b3⁻¹) = b1 * (b2⁻¹ * b2) * b3⁻¹ := by
    simp only [mul_comm, mul_left_comm, mul_assoc]
  rw [h, inv_mul_cancel, mul_one]

end QOU.MassTheory.A3UnitsConsistency
