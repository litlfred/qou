import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

/-!
# Convention D is the `U_q(𝔰𝔩₂)` fundamental quantum trace — and `𝔰𝔩₃` is not it

Bean `qou-d0qq`, prune P2 of
`docs/audits/2026-09-07-route-c-step3-and-kz-level-plans.md` §B.

Proved over any generic `[CommRing K]` with unit denominators (§7c):
* `zSL2_eq_zD` — `N = 2`: `(q[3]_q − q⁻¹) · [2]_q⁻² = q³ · (q²+1)⁻¹ = z_D`.
* `zSL3_eq` — `N = 3`: `(q([3]_q[4]_q · [2]_q⁻¹) − q⁻¹[3]_q) · [3]_q⁻² = q⁵ · (q⁴+q²+1)⁻¹`.
* `zSL3_ne_zD` / `zSL3_ne_zSL2` — over any `[Nontrivial K]`, `z_3 ≠ z_2` (equality forces `0 = 1`).
-/

namespace QOU.Mass.SL2QuantumTraceIsZD

variable {K : Type*} [CommRing K]

/-- Symmetric quantum integer `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{-(n-1)}`, the cases used. -/
def qint2 (q : Kˣ) : K := (q : K) + (↑q⁻¹ : K)
def qint3 (q : Kˣ) : K := (q : K) ^ 2 + 1 + (↑q⁻¹ : K) ^ 2
def qint4 (q : Kˣ) : K := (q : K) ^ 3 + (q : K) + (↑q⁻¹ : K) + (↑q⁻¹ : K) ^ 3

/-- `U_q(𝔰𝔩₂)`: `dim_q Sym² V = [3]_q`, `dim_q Λ² V = 1`, for `(s2 : K) = [2]_q`. -/
def zSL2 (q s2 : Kˣ) : K := ((q : K) * qint3 q - (↑q⁻¹ : K) * 1) * (↑s2⁻¹ : K) ^ 2

/-- `U_q(𝔰𝔩₃)`: `dim_q Sym² V = [3]_q[4]_q · [2]_q⁻¹`, `dim_q Λ² V = [3]_q`. -/
def zSL3 (q s2 s3 : Kˣ) : K :=
  ((q : K) * (qint3 q * qint4 q * (↑s2⁻¹ : K)) - (↑q⁻¹ : K) * qint3 q) * (↑s3⁻¹ : K) ^ 2

/-- Convention D, `q³ · (q² + 1)⁻¹`. -/
def zD (q u2 : Kˣ) : K := (q : K) ^ 3 * (↑u2⁻¹ : K)

private theorem s2_inv_eq (q u2 s2 : Kˣ) (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
    (hs2 : (s2 : K) = qint2 q) :
    (↑s2⁻¹ : K) = (q : K) * (↑u2⁻¹ : K) := by
  have hsu : (s2 : K) * (q : K) = (u2 : K) := by
    rw [hs2, hu2]; unfold qint2; linear_combination q.mul_inv
  calc (↑s2⁻¹ : K) = (↑s2⁻¹ : K) * ((u2 : K) * (↑u2⁻¹ : K)) := by rw [u2.mul_inv, mul_one]
    _ = ((↑s2⁻¹ : K) * (s2 : K)) * ((q : K) * (↑u2⁻¹ : K)) := by rw [← hsu]; ring
    _ = (q : K) * (↑u2⁻¹ : K) := by rw [s2.inv_mul, one_mul]

private theorem s3_inv_eq (q u3 s3 : Kˣ) (hu3 : (u3 : K) = (q : K) ^ 4 + (q : K) ^ 2 + 1)
    (hs3 : (s3 : K) = qint3 q) :
    (↑s3⁻¹ : K) = (q : K) ^ 2 * (↑u3⁻¹ : K) := by
  have hsu : (s3 : K) * (q : K) ^ 2 = (u3 : K) := by
    rw [hs3, hu3]; unfold qint3
    linear_combination ((q : K) * (↑q⁻¹ : K) + 1) * q.mul_inv
  calc (↑s3⁻¹ : K) = (↑s3⁻¹ : K) * ((u3 : K) * (↑u3⁻¹ : K)) := by rw [u3.mul_inv, mul_one]
    _ = ((↑s3⁻¹ : K) * (s3 : K)) * ((q : K) ^ 2 * (↑u3⁻¹ : K)) := by rw [← hsu]; ring
    _ = (q : K) ^ 2 * (↑u3⁻¹ : K) := by rw [s3.inv_mul, one_mul]

theorem zSL2_eq_zD (q u2 s2 : Kˣ) (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
    (hs2 : (s2 : K) = qint2 q) :
    zSL2 q s2 = zD q u2 := by
  unfold zSL2 zD
  rw [s2_inv_eq q u2 s2 hu2 hs2]
  have hnum : (q : K) * qint3 q - (↑q⁻¹ : K) * 1 = (q : K) * (u2 : K) := by
    rw [hu2]; unfold qint3; linear_combination (↑q⁻¹ : K) * q.mul_inv
  rw [hnum]
  calc ((q : K) * (u2 : K)) * ((q : K) * (↑u2⁻¹ : K)) ^ 2
      = (q : K) ^ 3 * ((u2 : K) * (↑u2⁻¹ : K)) * (↑u2⁻¹ : K) := by ring
    _ = (q : K) ^ 3 * (↑u2⁻¹ : K) := by rw [u2.mul_inv, mul_one]

theorem zSL3_eq (q u3 s2 s3 : Kˣ) (hu3 : (u3 : K) = (q : K) ^ 4 + (q : K) ^ 2 + 1)
    (hs2 : (s2 : K) = qint2 q) (hs3 : (s3 : K) = qint3 q) :
    zSL3 q s2 s3 = (q : K) ^ 5 * (↑u3⁻¹ : K) := by
  unfold zSL3
  have hq4 : qint4 q = ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) * (s2 : K) := by
    rw [hs2]; unfold qint4 qint2
    linear_combination (-((q : K) + (↑q⁻¹ : K))) * q.mul_inv
  have hq4_cancel : qint3 q * qint4 q * (↑s2⁻¹ : K) = (s3 : K) * ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) := by
    rw [hq4, ← hs3]
    calc (s3 : K) * (((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) * (s2 : K)) * (↑s2⁻¹ : K)
        = (s3 : K) * ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) * ((s2 : K) * (↑s2⁻¹ : K)) := by ring
      _ = (s3 : K) * ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2) := by rw [s2.mul_inv, mul_one]
  rw [hq4_cancel, ← hs3]
  have hnum : (q : K) * ((s3 : K) * ((q : K) ^ 2 + (↑q⁻¹ : K) ^ 2)) - (↑q⁻¹ : K) * (s3 : K)
      = (q : K) ^ 3 * (s3 : K) := by
    linear_combination ((↑q⁻¹ : K) * (s3 : K)) * q.mul_inv
  rw [hnum]
  calc ((q : K) ^ 3 * (s3 : K)) * (↑s3⁻¹ : K) ^ 2
      = (q : K) ^ 3 * ((s3 : K) * (↑s3⁻¹ : K)) * (↑s3⁻¹ : K) := by ring
    _ = (q : K) ^ 3 * (↑s3⁻¹ : K) := by rw [s3.mul_inv, mul_one]
    _ = (q : K) ^ 5 * (↑u3⁻¹ : K) := by rw [s3_inv_eq q u3 s3 hu3 hs3]; ring

/-- `z_3 ≠ z_2` over every nontrivial commutative ring: cross-multiplying forces `0 = 1`. -/
theorem zSL3_ne_zD [Nontrivial K] (q u2 u3 s2 s3 : Kˣ)
    (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
    (hu3 : (u3 : K) = (q : K) ^ 4 + (q : K) ^ 2 + 1)
    (hs2 : (s2 : K) = qint2 q) (hs3 : (s3 : K) = qint3 q) :
    zSL3 q s2 s3 ≠ zD q u2 := by
  rw [zSL3_eq q u3 s2 s3 hu3 hs2 hs3]
  unfold zD
  intro h
  have hcross : (q : K) ^ 2 * (u2 : K) = (u3 : K) := by
    have hq3 : (↑q⁻¹ : K) ^ 3 * (q : K) ^ 3 = 1 := by
      calc (↑q⁻¹ : K) ^ 3 * (q : K) ^ 3 = ((↑q⁻¹ : K) * (q : K)) ^ 3 := by ring
        _ = 1 := by rw [q.inv_mul, one_pow]
    calc (q : K) ^ 2 * (u2 : K)
        = ((↑q⁻¹ : K) ^ 3 * (q : K) ^ 3) * (q : K) ^ 2 * ((u3 : K) * (↑u3⁻¹ : K)) * (u2 : K) := by
            rw [hq3, u3.mul_inv]; ring
      _ = (↑q⁻¹ : K) ^ 3 * ((q : K) ^ 5 * (↑u3⁻¹ : K)) * (u3 : K) * (u2 : K) := by ring
      _ = (↑q⁻¹ : K) ^ 3 * ((q : K) ^ 3 * (↑u2⁻¹ : K)) * (u3 : K) * (u2 : K) := by rw [h]
      _ = ((↑q⁻¹ : K) ^ 3 * (q : K) ^ 3) * ((u2 : K) * (↑u2⁻¹ : K)) * (u3 : K) := by ring
      _ = (u3 : K) := by rw [hq3, u2.mul_inv, one_mul, one_mul]
  rw [hu2, hu3] at hcross
  have h01 : (0 : K) = 1 := by linear_combination hcross
  exact zero_ne_one h01

/-- **Non-equality of `zSL3` and `zSL2` (`qou-8du0`).** -/
theorem zSL3_ne_zSL2 [Nontrivial K] (q u2 u3 s2 s3 : Kˣ)
    (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
    (hu3 : (u3 : K) = (q : K) ^ 4 + (q : K) ^ 2 + 1)
    (hs2 : (s2 : K) = qint2 q) (hs3 : (s3 : K) = qint3 q) :
    zSL3 q s2 s3 ≠ zSL2 q s2 := by
  rw [zSL2_eq_zD q u2 s2 hu2 hs2]
  exact zSL3_ne_zD q u2 u3 s2 s3 hu2 hu3 hs2 hs3

end QOU.Mass.SL2QuantumTraceIsZD
