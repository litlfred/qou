import Mathlib

/-!
# Three selected choices, cut down

Companion to `docs/audits/2027-01-01-three-selected-choices-cut.md`. Every statement is over a
commutative ring (a domain where a cancellation is needed); no measured value appears.

1. **Free-neutron sinh normaliser.** On the geometric grid `p = s⁻²` the Jackson cell
   `[p^(k+1), p^k]` has width `s^(-(2k+1)) · (s - s⁻¹)`: its weight relative to the geometric
   midpoint is `s - s⁻¹` in every cell. Sampling at `p^(k + m/2)` gives the weight
   `s^(m-1) · (s - s⁻¹)`; bar-oddness (`s ↦ s⁻¹` flips the sign) holds exactly at `m = 1`
   when `s` has infinite order.
2. **Pathway A1.** With the Sachs dipole radius `Λ_D² r² = 12` and `Λ_D = c · m_p`, the
   Foldy–Darwin denominator `D = 8 m_p² r²` satisfies `D · c² = 96`. The Reeb anchor `c q = 1`
   gives `D = 96 q²` (A1); `4 c² = 3` gives `D = 128` (A2). So choosing A1 over A2 is the
   choice of `c`, and the radius equation is met for every unit `Λ_D`.
-/

namespace QOU.Audit.SelectedChoiceCuts

section JacksonCell

variable {R : Type*} [CommRing R]

/-- Cell width on the grid `p = t²` with `t = s⁻¹` (`s t = 1`):
`t^(2k) - t^(2k+2) = t^(2k+1) · (s - t)`. -/
theorem cell_width {s t : R} (hst : s * t = 1) (k : ℕ) :
    (t ^ 2) ^ k - (t ^ 2) ^ (k + 1) = t ^ (2 * k + 1) * (s - t) := by
  rw [← pow_mul, ← pow_mul, mul_add, mul_one, pow_add, pow_add, pow_one]
  linear_combination (-(t ^ (2 * k))) * hst

/-- Jackson cell weight sampled at `p^(k + m/2)`. -/
def cellWeight (s : Rˣ) (m : ℤ) : R := ((s ^ (m - 1) : Rˣ) : R) * ((s : R) - ((s⁻¹ : Rˣ) : R))

/-- The midpoint weight is `s - s⁻¹`. -/
theorem cellWeight_one (s : Rˣ) : cellWeight s 1 = (s : R) - ((s⁻¹ : Rˣ) : R) := by
  simp [cellWeight]

/-- Bar-oddness singles out the geometric midpoint. -/
theorem cellWeight_barOdd_iff [IsDomain R] (s : Rˣ)
    (hnr : ∀ n : ℤ, s ^ n = 1 → n = 0) (m : ℤ) :
    cellWeight s⁻¹ m = - cellWeight s m ↔ m = 1 := by
  have hd : (s : R) - ((s⁻¹ : Rˣ) : R) ≠ 0 := by
    intro h
    have h2 : s = s⁻¹ := Units.ext (sub_eq_zero.mp h)
    have : s ^ (2 : ℤ) = 1 := by
      rw [zpow_two]; nth_rewrite 2 [h2]; exact mul_inv_cancel s
    exact absurd (hnr 2 this) (by norm_num)
  unfold cellWeight
  constructor
  · intro h
    have e : ((s⁻¹ ^ (m - 1) : Rˣ) : R) * (((s⁻¹ : Rˣ) : R) - ((s⁻¹⁻¹ : Rˣ) : R))
        = -(((s ^ (1 - m) : Rˣ) : R) * ((s : R) - ((s⁻¹ : Rˣ) : R))) := by
      rw [inv_inv, inv_zpow', neg_sub]; ring
    rw [e, neg_inj] at h
    have h' : s ^ (1 - m) = s ^ (m - 1) := Units.ext (mul_right_cancel₀ hd h)
    have h1 : s ^ ((m - 1) - (1 - m)) = 1 := by
      rw [zpow_sub, h', mul_inv_cancel]
    have := hnr _ h1
    omega
  · rintro rfl
    simp

end JacksonCell

section PathwayA

variable {R : Type*} [CommRing R]

/-- Foldy–Darwin denominator from the ratio `Λ_D = c · m_p`: `D · c² = 96`. -/
theorem denom_mul_ratio_sq {c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) :
    (8 * m_p ^ 2 * r_sq) * c ^ 2 = 96 := by
  subst hΛ; linear_combination 8 * hDip

/-- Pathway A1: the Reeb anchor `c q = 1` gives `D = 96 q²`. -/
theorem denom_A1 {q c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) (hReeb : c * q = 1) :
    8 * m_p ^ 2 * r_sq = 96 * q ^ 2 := by
  have h := denom_mul_ratio_sq hDip hΛ
  linear_combination (-(8 * m_p ^ 2 * r_sq) * (c * q + 1)) * hReeb + q ^ 2 * h

/-- Pathway A2: `4 c² = 3` gives `3 D = 384`, i.e. `D = 128`. -/
theorem denom_A2 {c m_p Λ_D r_sq : R}
    (hDip : Λ_D ^ 2 * r_sq = 12) (hΛ : Λ_D = c * m_p) (hc : 4 * c ^ 2 = 3) :
    3 * (8 * m_p ^ 2 * r_sq) = 3 * 128 := by
  have h := denom_mul_ratio_sq hDip hΛ
  linear_combination (-(8 * m_p ^ 2 * r_sq)) * hc + 4 * h

/-- Independence: the radius equation holds for every unit `Λ_D` with `r² = 12 Λ_D⁻²`. -/
theorem dipole_satisfiable (Λ_D : Rˣ) :
    (Λ_D : R) ^ 2 * (12 * ((Λ_D⁻¹ : Rˣ) : R) ^ 2) = 12 := by
  have h : (Λ_D : R) * ((Λ_D⁻¹ : Rˣ) : R) = 1 := Units.mul_inv Λ_D
  linear_combination (12 * ((Λ_D : R) * ((Λ_D⁻¹ : Rˣ) : R) + 1)) * h

end PathwayA

end QOU.Audit.SelectedChoiceCuts
