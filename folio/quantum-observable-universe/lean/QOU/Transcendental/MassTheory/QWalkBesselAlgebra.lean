import Mathlib.Tactic
import Mathlib.Data.Nat.Factorial.Basic

/-!
# q-walk heat kernel: the algebraic pieces

Moved out of `QOU.Transcendental.MassTheory.QWalkHeatKernel` by the per-theorem strangler
(names and namespace unchanged): `[2]_q = q + q⁻¹` and its mass identity
`[2]_q − 2 = (q − 1)²/q`, the Bessel term `t^{2k+n}/(k!(k+n)!)`, and the rewriting of the fibre
term as `qⁿ zⁿ` times the Bessel term. Finite ring and field identities over `ℝ` as a carrier;
no sum, limit or exponential occurs.
-/

open scoped Nat

namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- The `k`-th term of `I_n(2t)`: `t^{2k+n} / (k! (k+n)!)`. -/
noncomputable def besselTerm (n : ℕ) (t : ℝ) (k : ℕ) : ℝ :=
  t ^ (2 * k + n) / ((k ! : ℝ) * ((k + n) ! : ℝ))

/-- `[2]_q = q + q⁻¹`. -/
noncomputable def qTwo (q : ℝ) : ℝ := q + q⁻¹

/-- The fibre term equals `qⁿ zⁿ` times the Bessel term. -/
theorem fibre_term (q t z : ℝ) (hq : q ≠ 0) (hz : z ≠ 0) (n : ℤ) (m : ℕ) :
    (t * q * z) ^ (m + n.toNat) / ((m + n.toNat) ! : ℝ) *
        ((t * q⁻¹ * z⁻¹) ^ (m + (-n).toNat) / ((m + (-n).toNat) ! : ℝ)) =
      q ^ n * z ^ n * besselTerm n.natAbs t m := by
  unfold besselTerm
  have hm : ((m ! : ℝ)) ≠ 0 := by positivity
  cases n with
  | ofNat n =>
    have e1 : (Int.ofNat n).toNat = n := rfl
    have e2 : (-(Int.ofNat n)).toNat = 0 := by
      show (-(n : ℤ)).toNat = 0; simp
    have e3 : (Int.ofNat n).natAbs = n := rfl
    rw [e1, e2, e3, add_zero]
    simp only [Int.ofNat_eq_coe, zpow_natCast]
    have hk : (((m + n) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring
  | negSucc n =>
    have e1 : (Int.negSucc n).toNat = 0 := rfl
    have e2 : (-(Int.negSucc n)).toNat = n + 1 := by omega
    have e3 : (Int.negSucc n).natAbs = n + 1 := rfl
    rw [e1, e2, e3, add_zero, zpow_negSucc, zpow_negSucc]
    have hk : (((m + (n + 1)) ! : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [mul_pow, inv_pow]
    field_simp
    ring

/-- The mass is `[2]_q − 2 = (q − 1)²/q`, and vanishes at `q = 1`. -/
theorem qTwo_sub_two (q : ℝ) (hq : q ≠ 0) : qTwo q - 2 = (q - 1) ^ 2 / q := by
  unfold qTwo; field_simp; ring

end QOU.Transcendental.MassTheory.QWalkHeatKernel
