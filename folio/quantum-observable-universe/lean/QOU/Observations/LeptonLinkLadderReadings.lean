/-
# Ring masses of the least-crossing link ladder (Hopf, T(2,4), Whitehead)

Thread "Derive the electron's categorical weight" (2026-11-28). The least-crossing non-split prime
two-component closures of odd 3-braids, `e = σ₁σ₂σ₁` (Hopf, lk 1), `μ = σ₁⁴σ₂⁻¹` (T(2,4), lk 2)
and the Whitehead word `C0 = σ₁²σ₂⁻¹σ₁σ₂⁻¹` (Whitehead link, lk 0). Audit §19.

Read under `def:mass-identity` as it stands (N = 2, ring trace, braid class; §18), over any field:
* `mass_e`, `mass_mu`, `mass_c0`: the three ring masses
  `(q²+1)(q⁴+1)/q⁶`, `(q²+1)(q⁸+q⁴−q²+1)/q¹²`, `(q²+1)(q¹⁰−q⁸+2q⁶−q⁴+2q²−1)/q⁸`.
* `mass_at_one`: all three equal `4 = 2^c` at `q = 1` (two components each).
The energy readings `U(1) = 3·lk` are 3, 6, 0 (general theorem, `RingMassLinkingThreeStrand`).
The values are not compared with any measurement.
-/
import QOU.Observations.MassReadingForced
import Mathlib.Tactic

namespace QOU.Observations.LeptonLinkLadderReadings

open QOU.QBeta.WeightSpaceMarkov QOU.Observations.MassReadingForced

variable {R : Type*} [Field R]

/-- `e = σ₁σ₂σ₁` (Hopf link). -/
def mE (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 6

/-- `μ = σ₁⁴σ₂⁻¹` (`T(2,4)`). -/
def mMu (q : R) : R := (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) / q ^ 12

/-- The Whitehead word `C0 = σ₁²σ₂⁻¹σ₁σ₂⁻¹` (Whitehead link). -/
def mC0 (q : R) : R :=
  (q ^ 2 + 1) * (q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1) / q ^ 8

theorem mass_e (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    massWord q 3 (r21a q * r21b q * r21a q) = mE q :=
  massWord_e q hq h2

theorem mass_mu (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    massWord q 3 (r21a q * r21a q * r21a q * r21a q * r21bInv q) = mMu q :=
  massWord_tau q hq h2

theorem mass_c0 (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    massWord q 1 (r21a q * r21a q * r21bInv q * r21a q * r21bInv q) = mC0 q := by
  simp [massWord, mC0, MassReadingForced.y3, MassReadingForced.y21, r21a, r21bInv_eq, Matrix.trace_fin_two]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q⁻¹^2*(q^25*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 + q^24*q⁻¹^14*(q ^ 2 + 1)⁻¹^2
      + 2*q^23*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 + q^23*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 + 2*q^22*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 + q^22*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 + 2*q^21*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 - q^21*q⁻¹^15
      + 2*q^21*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 + q^21*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 + 2*q^20*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 - q^20*q⁻¹^14 + 2*q^20*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 + q^20*q⁻¹^10*(q ^ 2 + 1)⁻¹^2
      + 3*q^19*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 + 2*q^19*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 - q^19*q⁻¹^13
      + 2*q^19*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 + q^19*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 + 3*q^18*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 + 2*q^18*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 - q^18*q⁻¹^12 + 2*q^18*q⁻¹^10*(q ^ 2 + 1)⁻¹^2
      + q^18*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 + 4*q^17*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 - q^17*q⁻¹^15
      + 3*q^17*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 + 2*q^17*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 - q^17*q⁻¹^11
      + 2*q^17*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 + q^17*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 + 4*q^16*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 - q^16*q⁻¹^14 + 3*q^16*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 + 2*q^16*q⁻¹^10*(q ^ 2
      + 1)⁻¹^2 - q^16*q⁻¹^10 + 2*q^16*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 + q^16*q⁻¹^6*(q ^ 2 + 1)⁻¹^2
      + 4*q^15*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 - q^15*q⁻¹^15 + 4*q^15*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 - q^15*q⁻¹^13
      + 3*q^15*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 + 2*q^15*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^15*q⁻¹^9
      + 2*q^15*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 + q^15*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + 4*q^14*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 - q^14*q⁻¹^14 + 4*q^14*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 - q^14*q⁻¹^12 + 3*q^14*q⁻¹^10*(q ^ 2
      + 1)⁻¹^2 + 2*q^14*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^14*q⁻¹^8 + 2*q^14*q⁻¹^6*(q ^ 2 + 1)⁻¹^2
      + q^14*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + 2*q^13*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^15
      + 4*q^13*q⁻¹^13*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^13 + 4*q^13*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^11
      + 3*q^13*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 + 2*q^13*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^7
      + 2*q^13*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + q^13*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + 2*q^12*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 - q^12*q⁻¹^14 + 4*q^12*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 - q^12*q⁻¹^12 + 4*q^12*q⁻¹^10*(q ^ 2
      + 1)⁻¹^2 - q^12*q⁻¹^10 + 3*q^12*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 + 2*q^12*q⁻¹^6*(q ^ 2
      + 1)⁻¹^2 - q^12*q⁻¹^6 + 2*q^12*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + q^12*q⁻¹^2*(q ^ 2
      + 1)⁻¹^2 - q^11*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 - q^11*q⁻¹^15 + 2*q^11*q⁻¹^13*(q ^ 2
      + 1)⁻¹^2 - q^11*q⁻¹^13 + 4*q^11*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 - q^11*q⁻¹^11 + 4*q^11*q⁻¹^9*(q ^ 2
      + 1)⁻¹^2 - q^11*q⁻¹^9 + 3*q^11*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 + 2*q^11*q⁻¹^5*(q ^ 2 + 1)⁻¹^2
      + 2*q^11*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + q^11*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 - q^10*q⁻¹^14 + 2*q^10*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^12 + 4*q^10*q⁻¹^10*(q ^ 2
      + 1)⁻¹^2 - q^10*q⁻¹^10 + 4*q^10*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^8 + 3*q^10*q⁻¹^6*(q ^ 2
      + 1)⁻¹^2 + 2*q^10*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + 2*q^10*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q^10*(q ^ 2
      + 1)⁻¹^2 - q^9*q⁻¹^15*(q ^ 2 + 1)⁻¹^2 + q^9*q⁻¹^15 - q^9*q⁻¹^13*(q ^ 2
      + 1)⁻¹^2 - q^9*q⁻¹^13 + 2*q^9*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^11 + 4*q^9*q⁻¹^9*(q ^ 2
      + 1)⁻¹^2 - q^9*q⁻¹^9 + 4*q^9*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^7 + 3*q^9*q⁻¹^5*(q ^ 2
      + 1)⁻¹^2 + 2*q^9*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + 2*q^9*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^14*(q ^ 2
      + 1)⁻¹^2 + q^8*q⁻¹^14 - q^8*q⁻¹^12*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^12 + 2*q^8*q⁻¹^10*(q ^ 2
      + 1)⁻¹^2 - q^8*q⁻¹^10 + 4*q^8*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^8 + 4*q^8*q⁻¹^6*(q ^ 2
      + 1)⁻¹^2 - q^8*q⁻¹^6 + 3*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + 2*q^8*q⁻¹^2*(q ^ 2
      + 1)⁻¹^2 - q^8*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^13*(q ^ 2 + 1)⁻¹^2
      + q^7*q⁻¹^13 - q^7*q⁻¹^11*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^11 + 2*q^7*q⁻¹^9*(q ^ 2
      + 1)⁻¹^2 - q^7*q⁻¹^9 + 4*q^7*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^7 + 4*q^7*q⁻¹^5*(q ^ 2
      + 1)⁻¹^2 + 3*q^7*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^12*(q ^ 2
      + 1)⁻¹^2 + q^6*q⁻¹^12 - q^6*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^10 + 2*q^6*q⁻¹^8*(q ^ 2
      + 1)⁻¹^2 - q^6*q⁻¹^8 + 4*q^6*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^6 + 4*q^6*q⁻¹^4*(q ^ 2
      + 1)⁻¹^2 + 2*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q^6*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹^11*(q ^ 2 + 1)⁻¹^2
      + q^5*q⁻¹^11 - q^5*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹^9 + 2*q^5*q⁻¹^7*(q ^ 2
      + 1)⁻¹^2 - q^5*q⁻¹^7 + 4*q^5*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + 4*q^5*q⁻¹^3*(q ^ 2 + 1)⁻¹^2
      + 3*q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^4*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 + q^4*q⁻¹^10 - q^4*q⁻¹^8*(q ^ 2
      + 1)⁻¹^2 - q^4*q⁻¹^8 + 2*q^4*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^4*q⁻¹^6 + 5*q^4*q⁻¹^4*(q ^ 2
      + 1)⁻¹^2 + 3*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q^4*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹^9*(q ^ 2 + 1)⁻¹^2
      + q^3*q⁻¹^9 - q^3*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹^7 + 5*q^3*q⁻¹^5*(q ^ 2 + 1)⁻¹^2
      + q^3*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + 3*q^3*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^8*(q ^ 2 + 1)⁻¹^2
      + q^2*q⁻¹^8 + 2*q^2*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^6 + 3*q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹^2
      + q*q⁻¹^7 + q*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + q⁻¹^6)) * (mul_inv_cancel₀ hq) + (q^10*q⁻¹^18*(q^2
      + 1)*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)*(q^10 - q^8 + 2*q^6 - q^4
      + 2*q^2 - 1)) * (mul_inv_cancel₀ h2)

/-- At `q = 1` each mass is `4 = 2²` (two components). -/
theorem mass_at_one : mE (1 : R) = 4 ∧ mMu (1 : R) = 4 ∧ mC0 (1 : R) = 4 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [mE, mMu, mC0] <;> norm_num

end QOU.Observations.LeptonLinkLadderReadings
