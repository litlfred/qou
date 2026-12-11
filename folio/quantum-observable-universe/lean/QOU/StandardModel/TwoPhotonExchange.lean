import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic

set_option autoImplicit false
set_option maxHeartbeats 1000000

/-!
# Photon exchange forces neutrality: the Gröbner membership, checked in Lean

Let `γ(φ) = 1 + φ0σ0 + φ1σ1 + φ01 σ0σ1⁻¹` and `γ(ψ)` be two photons in `H₃(q)` with
`γ(φ)γ(ψ) = V³`, `V = σ0σ1⁻¹`, and `γ(φ)γ(ψ) = γ(ψ)γ(φ)` (photon exchange). Written in the
trivial, sign and 2-dimensional representations of `H₃(q)` and with the cleared constant
factors `q(q²+1)(q⁴+q²+1)` removed (they are units for `q⁴+q²+1 ≠ 0`, the same condition as
linear independence of `1, V, V²`), this is the polynomial system `e1 … e10` below in the six
unknowns `f0 f1 f01 p0 p1 p01` (= `φ0 φ1 φ01 ψ0 ψ1 ψ01`).

The theorem `exchange_forces_neutral` derives, by explicit `linear_combination` certificates
(degree-1 cofactors found by exact linear algebra over `ℚ(q)`, then checked here), that
`φ0 = φ1 = ψ0 = ψ1 = 0`, `q²(φ01 + ψ01) = (q²−1)²`, and `(ψ01 − q² + 1)(q²ψ01 + q² − 1) = 0`.
The hypotheses are the extracted equations: that they are the entries of the matrix equations
is a computer-algebra step (`computations/probes/named-choices/two_photon_exchange_groebner_Qq.py`),
not re-derived in Lean. No measured value enters.

Ref: [leitner2026] `def:photon`, `thm:borromean-word-minimal`.
-/

namespace QOU.TwoPhotonExchange

theorem exchange_forces_neutral {R : Type*} [CommRing R] [IsDomain R]
    (q f0 f1 f01 p0 p1 p01 : R)
    (hq : q ≠ 0) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + 1 ≠ 0)
    (h5 : q ^ 2 - q + 1 ≠ 0) (h6 : q ^ 2 + q + 1 ≠ 0)
  (e1 : f0*p0*q^2 + f0*p01*q + f0*p1*q^2 + f0*q + f01*p0*q + f01*p01 + f01*p1*q + f01 + f1*p0*q^2 + f1*p01*q + f1*p1*q^2 + f1*q + p0*q + p01 + p1*q = 0)
  (e2 : f0*p0 - f0*p01*q + f0*p1 - f0*q - f01*p0*q + f01*p01*q^2 - f01*p1*q + f01*q^2 + f1*p0 - f1*p01*q + f1*p1 - f1*q - p0*q + p01*q^2 - p1*q = 0)
  (e3 : f0*p0*q^6 + f0*p0*q^4 - f0*p01*q^7 - f0*p1*q^2 + f0*q^5 + f0*q^3 - f01*p0*q^7 + f01*p01*q^8 - f01*p01*q^6 - f01*p01*q^2 + f01*p1*q^5 + f01*p1*q^3 - f01*q^6 - f1*p0*q^2 - f1*p01*q + f1*p1*q^4 + f1*p1 - f1*q + p0*q^5 + p0*q^3 - p01*q^6 - p1*q + q^10 - 2*q^8 + q^6 - q^4 + 2*q^2 - 1 = 0)
  (e4 : f0*p01*q^5 + f0*p1*q^4 - f01*p0*q^3 - f01*p01*q^6 + f01*p01*q^4 - f01*p01*q^2 + f01*q^4 - f1*p0*q^2 - f1*p01*q + f1*p1*q^4 - f1*p1*q^2 + f1*q^3 + p01*q^4 + p1*q^3 - q^8 + 2*q^6 - 2*q^4 + 2*q^2 - 1 = 0)
  (e5 : -f0*p01*q^3 + f0*p1*q^4 + f01*p0*q^5 - f01*p01*q^6 + f01*p01*q^4 - f01*p01*q^2 + f01*q^4 - f1*p0*q^6 + f1*p01*q^7 - f1*p1*q^6 + f1*p1*q^4 - f1*q^5 + p01*q^4 - p1*q^5 - q^8 + 2*q^6 - 2*q^4 + 2*q^2 - 1 = 0)
  (e6 : f0*p0*q^6 + f0*p0*q^4 + f0*p01*q^3 - f0*p1*q^8 - f0*q^7 - f0*q^5 + f01*p0*q^3 - f01*p01*q^8 - f01*p01*q^4 + f01*p01*q^2 - f01*p1*q^7 - f01*p1*q^5 - f01*q^4 - f1*p0*q^8 + f1*p01*q^9 + f1*p1*q^10 + f1*p1*q^6 + f1*q^9 - p0*q^7 - p0*q^5 - p01*q^4 + p1*q^9 - q^10 + 2*q^8 - q^6 + q^4 - 2*q^2 + 1 = 0)
  (e7 : -f01*p1 + f1*p01 = 0)
  (e8 : f0*p01*q^4 + f0*p01*q^2 + f0*p1*q^3 + f0*p1*q - f01*p0*q^4 - f01*p0*q^2 + f01*p1 - f1*p0*q^3 - f1*p0*q - f1*p01 = 0)
  (e9 : -f0*p01*q^2 - f0*p01 + f0*p1*q^3 + f0*p1*q + f01*p0*q^2 + f01*p0 - f01*p1*q^4 - f1*p0*q^3 - f1*p0*q + f1*p01*q^4 = 0)
  (_e10 : -f01*p1 + f1*p01 = 0)
    : f0 = 0 ∧ f1 = 0 ∧ p0 = 0 ∧ p1 = 0 ∧ q ^ 2 * (f01 + p01) = (q ^ 2 - 1) ^ 2 ∧
      (p01 - q ^ 2 + 1) * (p01 * q ^ 2 + q ^ 2 - 1) = 0 := by
  have c_f0 : (q^2*(q - 1)^2*(q + 1)^2*(q^2 + 1)^2*(q^4 + 1)) * (f0) = 0 := by
    linear_combination (q^4)*(f1)*e3 + (q^5)*(f01)*e3 + (-q^6 - 2*q^4 - q^2)*(f0)*e4 + (q^6)*(f1)*e4 + (q^7)*(f01)*e4 + (-1)*(f1)*e5 + (-q)*(f01)*e5 + (-1)*(f1)*e6 + (-q)*(f01)*e6 + (q^6 + q^4)*(1)*e7 + (-q^5 - q^3)*(f0)*e7 + (q^9 + 2*q^7 + q^5)*(f1)*e7 + (q^10 + q^8 + q^6 - q^2)*(f01)*e7 + (q^6 + q^4)*(1)*e8 + (q^7 + q^5)*(f0)*e8 + (-q^8 - q^2)*(f01)*e8
  have c_f1 : ((q - 1)^2*(q + 1)^2*(q^2 + 1)*(q^4 + 1)) * (f1) = 0 := by
    linear_combination (-q^2)*(f1)*e4 + (q)*(f01)*e4 + (-1)*(f1)*e5 + (-q)*(f01)*e5 + (q^6 + q^4)*(1)*e7 + (-q^5 - q^3)*(f0)*e7 + (q^7)*(f1)*e7 + (-q^2)*(f01)*e7 + (q^3)*(f1)*e8 + (-q^2)*(f01)*e8
  have c_p0 : (q^2*(q - 1)^2*(q + 1)^2*(q^2 + 1)^2*(q^4 + 1)) * (p0) = 0 := by
    linear_combination (q^4)*(p1)*e3 + (q^5)*(p01)*e3 + (-q^6 - 2*q^4 - q^2)*(p0)*e4 + (q^6)*(p1)*e4 + (q^7)*(p01)*e4 + (-1)*(p1)*e5 + (-q)*(p01)*e5 + (-1)*(p1)*e6 + (-q)*(p01)*e6 + (-q^6 - q^4)*(1)*e7 + (-q^7 - q^5)*(p0)*e7 + (q^9 + q^7 + q^5 + q^3)*(p1)*e7 + (q^10 + 2*q^8 + q^6)*(p01)*e7 + (-q^6 - q^4)*(1)*e8 + (q^5 + q^3)*(p0)*e8 + (-q^7 + q^3)*(p1)*e8
  have c_p1 : ((q - 1)^2*(q + 1)^2*(q^2 + 1)*(q^4 + 1)) * (p1) = 0 := by
    linear_combination (-q^2)*(p1)*e4 + (q)*(p01)*e4 + (-1)*(p1)*e5 + (-q)*(p01)*e5 + (-q^6 - q^4)*(1)*e7 + (-q^7 - q^5)*(p0)*e7 + (q^3)*(p1)*e7 + (q^8)*(p01)*e7 + (q^3)*(p1)*e8 + (-q^2)*(p01)*e8
  have c_s : ((q - 1)^3*(q + 1)^3*(q^2 + 1)^2*(q^4 + 1)^2*(q^2 - q + 1)*(q^2 + q + 1)) * (q^2*(f01+p01)-(q^2-1)^2) = 0 := by
    linear_combination (-q^12 + q^10 + q^4 - q^2)*(1)*e1 + (q^22 - q^20 - q^14 + q^12)*(1)*e2 + (-q^16 + 2*q^14 - 3*q^12 + 4*q^10 - 3*q^8 + 2*q^6 - q^4)*(1)*e3 + (q^13 + q^9 + q^5)*(f1)*e3 + (q^14 + q^10 + q^6)*(f01)*e3 + (q^13 + q^9 + q^5)*(p1)*e3 + (q^14 + q^10 + q^6)*(p01)*e3 + (-2*q^14 + 2*q^12 - 2*q^10 + 4*q^8 - 2*q^6 + 2*q^4 - 2*q^2)*(1)*e4 + (-q^15 - 2*q^13 - 2*q^11 - 2*q^9 - 2*q^7 - 2*q^5 - q^3)*(f0)*e4 + (-q^13 - q^9 - q^5)*(f1)*e4 + (q^16 + q^14 + 2*q^12 + q^10 + 2*q^8 + q^6 + q^4)*(f01)*e4 + (-q^15 - 2*q^13 - 2*q^11 - 2*q^9 - 2*q^7 - 2*q^5 - q^3)*(p0)*e4 + (-q^13 - q^9 - q^5)*(p1)*e4 + (q^16 + q^14 + 2*q^12 + q^10 + 2*q^8 + q^6 + q^4)*(p01)*e4 + (2*q^16 - 2*q^14 + 2*q^12 - 4*q^10 + 2*q^8 - 2*q^6 + 2*q^4)*(1)*e5 + (-q^13 - q^11 - 2*q^9 - q^7 - 2*q^5 - q^3 - q)*(f1)*e5 + (-q^14 - q^12 - 2*q^10 - q^8 - 2*q^6 - q^4 - q^2)*(f01)*e5 + (-q^13 - q^11 - 2*q^9 - q^7 - 2*q^5 - q^3 - q)*(p1)*e5 + (-q^14 - q^12 - 2*q^10 - q^8 - 2*q^6 - q^4 - q^2)*(p01)*e5 + (q^12 - 2*q^10 + 3*q^8 - 4*q^6 + 3*q^4 - 2*q^2 + 1)*(1)*e6 + (-q^9 - q^5 - q)*(f1)*e6 + (-q^10 - q^6 - q^2)*(f01)*e6 + (-q^9 - q^5 - q)*(p1)*e6 + (-q^10 - q^6 - q^2)*(p01)*e6 + (-q^21 + q^19 - 2*q^17 + 3*q^15 - 2*q^13 + 3*q^11 - 2*q^9 + q^7 - q^5)*(1)*e7 + (-q^18 - 2*q^16 - 3*q^14 - 3*q^12 - 3*q^10 - 3*q^8 - 2*q^6 - q^4)*(f0)*e7 + (q^20 + 2*q^18 + 3*q^16 + 3*q^14 + 3*q^12 + 3*q^10 + 2*q^8 + q^6)*(f1)*e7 + (q^19 + q^17 + q^15 - q^7 - q^5 - q^3)*(f01)*e7 + (-q^20 - 2*q^18 - 3*q^16 - 3*q^14 - 3*q^12 - 3*q^10 - 2*q^8 - q^6)*(p0)*e7 + (q^18 + 2*q^16 + 3*q^14 + 3*q^12 + 3*q^10 + 3*q^8 + 2*q^6 + q^4)*(p1)*e7 + (q^21 + 2*q^19 + 3*q^17 + 3*q^15 + 3*q^13 + 3*q^11 + 2*q^9 + q^7)*(p01)*e7 + (q^15 - q^13 + q^11 - 2*q^9 + q^7 - q^5 + q^3)*(1)*e8 + (q^16 + q^14 + q^12 + q^10 + q^8 + q^6)*(f0)*e8 + (q^16 + q^14 + q^12 + q^10 + q^8 + q^6)*(f1)*e8 + (-q^17 - q^15 - 2*q^13 - 2*q^11 - 2*q^9 - 2*q^7 - q^5 - q^3)*(f01)*e8 + (q^14 + q^12 + q^10 + q^8 + q^6 + q^4)*(p0)*e8 + (q^14 + q^12 + q^10 + q^8 + q^6 + q^4)*(p1)*e8 + (-q^15 - q^13 - q^11 - q^9 - q^7 - q^5)*(p01)*e8 + (-q^19 + q^17 - q^15 + 2*q^13 - q^11 + q^9 - q^7)*(1)*e9
  have c_t : (q^3*(q - 1)^3*(q + 1)^3*(q^2 + 1)^2*(q^4 + 1)^2*(q^2 - q + 1)*(q^2 + q + 1)) * ((p01-q^2+1)*(p01*q^2+q^2-1)) = 0 := by
    linear_combination (-q^23 + 2*q^21 - q^19 + q^17 - 2*q^13 + q^11 - q^9 + q^7)*(1)*e1 + (-q^24 + 3*q^22 - 4*q^20 + 3*q^18 - 3*q^14 + 4*q^12 - 3*q^10 + q^8)*(p0)*e1 + (-q^24 + 3*q^22 - 4*q^20 + 3*q^18 - 3*q^14 + 4*q^12 - 3*q^10 + q^8)*(p1)*e1 + (q^25 - 3*q^23 + 5*q^21 - 5*q^19 + 2*q^17 + q^15 - 4*q^13 + 5*q^11 - 3*q^9 + 2*q^7 - q^5)*(p01)*e1 + (-q^23 + q^21 - q^19 + 2*q^17 - q^13 + q^11 - 2*q^9 + q^7)*(1)*e2 + (q^22 - 3*q^20 + 4*q^18 - 3*q^16 + 3*q^12 - 4*q^10 + 3*q^8 - q^6)*(p0)*e2 + (q^22 - 3*q^20 + 4*q^18 - 3*q^16 + 3*q^12 - 4*q^10 + 3*q^8 - q^6)*(p1)*e2 + (q^25 - 2*q^23 + 3*q^21 - 5*q^19 + 4*q^17 - q^15 - 2*q^13 + 5*q^11 - 5*q^9 + 3*q^7 - q^5)*(p01)*e2 + (q^19 - 2*q^17 + 3*q^15 - 4*q^13 + 3*q^11 - 2*q^9 + q^7)*(1)*e3 + (-q^14 - q^12 - q^10)*(f1)*e3 + (-q^15 - q^13 - q^11)*(f01)*e3 + (q^20 - 4*q^18 + 8*q^16 - 11*q^14 + 11*q^12 - 8*q^10 + 4*q^8 - q^6)*(p0)*e3 + (2*q^20 - 6*q^18 + 12*q^16 - 17*q^14 + 15*q^12 - 15*q^10 + 8*q^8 - 4*q^6 + 2*q^4)*(p1)*e3 + (q^19 - 4*q^17 + 6*q^15 - 9*q^13 + 6*q^11 - 4*q^9 + q^7)*(p01)*e3 + (2*q^21 - 2*q^19 + 2*q^17 - 4*q^15 + 2*q^13 - 2*q^11 + 2*q^9)*(1)*e4 + (q^16 + 3*q^14 + 4*q^12 + 3*q^10 + q^8)*(f0)*e4 + (q^14 + q^12 + q^10)*(f1)*e4 + (-q^17 - 2*q^15 - 3*q^13 - 2*q^11 - q^9)*(f01)*e4 + (q^22 - 4*q^20 + 6*q^18 - 8*q^16 + 12*q^14 - 4*q^12 + 11*q^10 - 2*q^8 + 2*q^6 - 2*q^2)*(p0)*e4 + (2*q^22 - 5*q^20 + 9*q^18 - 12*q^16 + 14*q^14 - 13*q^12 + 12*q^10 - 8*q^8 + 5*q^6 - q^4)*(p1)*e4 + (2*q^21 - 4*q^19 + 3*q^17 - 8*q^15 + 3*q^13 - 6*q^11 + 3*q^9 - 2*q^7)*(p01)*e4 + (-2*q^15 + 2*q^13 - 2*q^11 + 4*q^9 - 2*q^7 + 2*q^5 - 2*q^3)*(1)*e5 + (q^14 + 2*q^12 + 3*q^10 + 2*q^8 + q^6)*(f1)*e5 + (q^15 + 2*q^13 + 3*q^11 + 2*q^9 + q^7)*(f01)*e5 + (2*q^18 - 3*q^16 + 6*q^14 - 8*q^12 + 7*q^10 - 9*q^8 + 6*q^6 - 4*q^4 + 3*q^2)*(p0)*e5 + (-q^20 + 3*q^18 - 6*q^16 + 10*q^14 - 10*q^12 + 16*q^10 - 10*q^8 + 12*q^6 - 7*q^4 + 4*q^2 - 2)*(p1)*e5 + (2*q^17 - 3*q^15 + 6*q^13 - 3*q^11 + 8*q^9 - 3*q^7 + 4*q^5 - 2*q^3)*(p01)*e5 + (-q^15 + 2*q^13 - 3*q^11 + 4*q^9 - 3*q^7 + 2*q^5 - q^3)*(1)*e6 + (q^10 + q^8 + q^6)*(f1)*e6 + (q^11 + q^9 + q^7)*(f01)*e6 + (-q^16 + 4*q^14 - 8*q^12 + 11*q^10 - 11*q^8 + 8*q^6 - 4*q^4 + q^2)*(p0)*e6 + (-2*q^16 + 6*q^14 - 12*q^12 + 17*q^10 - 15*q^8 + 15*q^6 - 8*q^4 + 4*q^2 - 2)*(p1)*e6 + (-q^15 + 4*q^13 - 6*q^11 + 9*q^9 - 6*q^7 + 4*q^5 - q^3)*(p01)*e6 + (q^26 - q^24 + 3*q^22 - 4*q^20 + 4*q^18 - 8*q^16 + 6*q^14 - 6*q^12 + 7*q^10 - 3*q^8 + 3*q^6 - 2*q^4)*(1)*e7 + (q^19 + 3*q^17 + 5*q^15 + 5*q^13 + 3*q^11 + q^9)*(f0)*e7 + (-q^21 - 3*q^19 - 5*q^17 - 5*q^15 - 3*q^13 - q^11)*(f1)*e7 + (-q^20 - 2*q^18 - 2*q^16 + 2*q^12 + 2*q^10 + q^8)*(f01)*e7 + (-q^27 + 2*q^25 - 3*q^23 + 6*q^21 - 4*q^19 + 10*q^17 + 8*q^13 + q^11 + q^9 - 2*q^5)*(p0)*e7 + (q^25 - q^23 + 3*q^21 - 3*q^19 - q^17 - 7*q^15 - 7*q^13 - 3*q^11 - 4*q^9 + 3*q^7 - q^5 + 2*q^3)*(p1)*e7 + (-2*q^22 - q^20 - 6*q^18 - 4*q^16 - 4*q^14 - 2*q^12 + q^10 - q^8 + 2*q^6 - q^4)*(p01)*e7 + (-q^22 + q^18 - 2*q^16 + 4*q^14 - 4*q^12 + 5*q^10 - 4*q^8 + 3*q^6 - 2*q^4)*(1)*e8 + (-q^17 - 2*q^15 - 2*q^13 - q^11)*(f0)*e8 + (-q^17 - 2*q^15 - 2*q^13 - q^11)*(f1)*e8 + (q^18 + 2*q^16 + 3*q^14 + 3*q^12 + 2*q^10 + q^8)*(f01)*e8 + (-q^23 + 3*q^21 - 4*q^19 + 5*q^17 - 5*q^15 + q^13 - 4*q^11 - 2*q^9 + q^7 - 2*q^5 + 2*q^3)*(p0)*e8 + (-q^23 + 2*q^21 - 3*q^19 + 3*q^17 - 2*q^15 - q^13 - q^11 - 4*q^9 + 2*q^7 - 3*q^5 + 2*q^3)*(p1)*e8 + (-q^22 + 2*q^20 - q^18 + 2*q^16 + q^14 + q^12 + 2*q^10 - q^8 + 2*q^6 - q^4)*(p01)*e8 + (-q^22 + 2*q^20 - 3*q^18 + 4*q^16 - 4*q^14 + 4*q^12 - 3*q^10 + 2*q^8 - q^6)*(1)*e9 + (-q^21 + q^19 - 2*q^17 + 3*q^15 - 2*q^13 + 3*q^11 - 2*q^9 + q^7 - q^5)*(p0)*e9
  have hne : ∀ a : R, a ≠ 0 → ∀ b : R, b ≠ 0 → a * b ≠ 0 := fun a ha b hb => mul_ne_zero ha hb
  have n4 : q ^ 4 + 1 ≠ 0 := h4
  have key : ∀ (D x : R), D ≠ 0 → D * x = 0 → x = 0 := fun D x hD h => (mul_eq_zero.mp h).resolve_left hD
  have F0 : f0 = 0 := key _ _ (by
    repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_f0
  have F1 : f1 = 0 := key _ _ (by
    repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_f1
  have P0 : p0 = 0 := key _ _ (by
    repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_p0
  have P1 : p1 = 0 := key _ _ (by
    repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_p1
  have S : q ^ 2 * (f01 + p01) - (q ^ 2 - 1) ^ 2 = 0 := key _ _ (by
    repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_s
  have T : (p01 - q ^ 2 + 1) * (p01 * q ^ 2 + q ^ 2 - 1) = 0 := by
    have := key _ _ (by
      repeat' first | apply mul_ne_zero | apply pow_ne_zero | assumption) c_t
    linear_combination this
  exact ⟨F0, F1, P0, P1, by linear_combination S, T⟩

/-!
## Matrix-free 6-basis Iwahori–Hecke algebra `H₃(R, q)` and 11-word degree-`≤ 2` `B₃` embedding

Eliminates the external computer-algebra extraction premise on `exchange_forces_neutral` at
Stage `T2` (`[CommRing R]`, `0` `Matrix`, `0` `[Field]`): we construct the 6-dimensional free
`R`-algebra `H3Elem R` on the Coxeter normal-form basis `{1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀}` with
`h = q − qi` (`q * qi = 1`), prove associativity, the quadratic Hecke relations, the braid
relation, and generator invertibility, embed all `11` reduced degree-`≤ 2` words of `B₃`
(`{1, σ₀, σ₁, σ₀⁻¹, σ₁⁻¹, σ₀σ₁, σ₁σ₀, σ₀σ₁⁻¹, σ₁σ₀⁻¹, σ₀⁻¹σ₁, σ₁⁻¹σ₀}`), extract `e1 … e10`
inside Lean, and derive photon term-by-term neutrality (former **N2**) unconditionally from **N1**
and two-photon exchange commutativity.
-/

/-- Element of the 3-strand Iwahori–Hecke algebra `H₃(R, q)` in the 6-element Coxeter basis
`{1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀}` (`0` `Matrix`, Stage `T2`). -/
@[ext]
structure H3Elem (R : Type*) where
  ce : R
  c0 : R
  c1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq

namespace H3Elem

section RingOps

variable {R : Type*} [CommRing R]

def one : H3Elem R := ⟨1, 0, 0, 0, 0, 0⟩
def zero : H3Elem R := ⟨0, 0, 0, 0, 0, 0⟩
def T0 : H3Elem R := ⟨0, 1, 0, 0, 0, 0⟩
def T1 : H3Elem R := ⟨0, 0, 1, 0, 0, 0⟩
def T0inv (h : R) : H3Elem R := ⟨-h, 1, 0, 0, 0, 0⟩
def T1inv (h : R) : H3Elem R := ⟨-h, 0, 1, 0, 0, 0⟩

def add (x y : H3Elem R) : H3Elem R :=
  ⟨x.ce + y.ce, x.c0 + y.c0, x.c1 + y.c1, x.c01 + y.c01, x.c10 + y.c10, x.c010 + y.c010⟩

def smul (r : R) (x : H3Elem R) : H3Elem R :=
  ⟨r * x.ce, r * x.c0, r * x.c1, r * x.c01, r * x.c10, r * x.c010⟩

/-- Left multiplication by `T₀` under `T₀² = h T₀ + 1` and `T₀ T₁ T₀ = T₁ T₀ T₁`. -/
def mulT0 (h : R) (v : H3Elem R) : H3Elem R :=
  ⟨v.c0, v.ce + h * v.c0, v.c01, v.c1 + h * v.c01, v.c010, v.c10 + h * v.c010⟩

/-- Left multiplication by `T₁` under `T₁² = h T₁ + 1` and `T₁ T₀ T₁ = T₀ T₁ T₀`. -/
def mulT1 (h : R) (v : H3Elem R) : H3Elem R :=
  ⟨v.c1, v.c10, v.ce + h * v.c1, v.c010, v.c0 + h * v.c10, v.c01 + h * v.c010⟩

/-- Full bilinear multiplication in `H₃(R, q)` with skein parameter `h = q − q⁻¹`. -/
def mul (h : R) (x y : H3Elem R) : H3Elem R :=
  let t0y := mulT0 h y
  let t1y := mulT1 h y
  let t01y := mulT0 h t1y
  let t10y := mulT1 h t0y
  let t010y := mulT0 h t10y
  add (smul x.ce y)
    (add (smul x.c0 t0y)
      (add (smul x.c1 t1y)
        (add (smul x.c01 t01y)
          (add (smul x.c10 t10y) (smul x.c010 t010y)))))

theorem mul_assoc_h3 (h : R) (x y z : H3Elem R) :
    mul h (mul h x y) z = mul h x (mul h y z) := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul] <;> ring

theorem mul_one_h3 (h : R) (x : H3Elem R) : mul h x one = x := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul, one] <;> ring

theorem one_mul_h3 (h : R) (x : H3Elem R) : mul h one x = x := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul, one] <;> ring

theorem T0_hecke (h : R) : mul h T0 T0 = add (smul h T0) one := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul, T0, one] <;> ring

theorem T1_hecke (h : R) : mul h T1 T1 = add (smul h T1) one := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul, T1, one] <;> ring

theorem braid_rel (h : R) :
    mul h (mul h T0 T1) T0 = mul h (mul h T1 T0) T1 := by
  ext <;> dsimp [mul, mulT0, mulT1, add, smul, T0, T1] <;> ring

theorem T0_mul_inv (h : R) : mul h T0 (T0inv h) = one ∧ mul h (T0inv h) T0 = one := by
  constructor <;> (ext <;> dsimp [mul, mulT0, mulT1, add, smul, T0, T0inv, one] <;> ring)

theorem T1_mul_inv (h : R) : mul h T1 (T1inv h) = one ∧ mul h (T1inv h) T1 = one := by
  constructor <;> (ext <;> dsimp [mul, mulT0, mulT1, add, smul, T1, T1inv, one] <;> ring)

/-- Enumeration of the `11` reduced degree-`≤ 2` words of `B₃`. -/
inductive B3DegLe2Word : Type
  | e | s0 | s1 | s0i | s1i
  | s0s1 | s1s0 | s0s1i | s1s0i | s0is1 | s1is0
  deriving DecidableEq

/-- Exact image in `H₃(R, q)` of each of the `11` reduced degree-`≤ 2` words of `B₃`. -/
def evalWord (h : R) : B3DegLe2Word → H3Elem R
  | .e => one
  | .s0 => T0
  | .s1 => T1
  | .s0i => T0inv h
  | .s1i => T1inv h
  | .s0s1 => mul h T0 T1
  | .s1s0 => mul h T1 T0
  | .s0s1i => mul h T0 (T1inv h)
  | .s1s0i => mul h T1 (T0inv h)
  | .s0is1 => mul h (T0inv h) T1
  | .s1is0 => mul h (T1inv h) T0

/-- All four chiral writhe-`0` two-letter vertices evaluate cleanly in `H3Elem R`, with
`V = σ₀ σ₁⁻¹ = −h T₀ + T₀ T₁`. -/
theorem evalWord_s0s1i (h : R) :
    evalWord h .s0s1i = ⟨0, -h, 0, 1, 0, 0⟩ := by
  ext <;> dsimp [evalWord, mul, mulT0, mulT1, add, smul, T0, T1inv] <;> ring

/-- The pair-production vertex `V = σ₀ σ₁⁻¹` in `H₃(R, q)`. -/
def vertex (h : R) : H3Elem R := evalWord h .s0s1i

/-- The Borromean three-vertex cube `V³ = (σ₀ σ₁⁻¹)³` in `H₃(R, q)`. -/
def vertexCube (h : R) : H3Elem R := mul h (mul h (vertex h) (vertex h)) (vertex h)

theorem vertexCube_coords (h : R) :
    vertexCube h = ⟨1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -h ^ 2, 0⟩ := by
  ext <;> dsimp [vertexCube, vertex, evalWord, mul, mulT0, mulT1, add, smul, T0, T1inv] <;> ring

/-- The N1 four-term photon `γ(φ₀, φ₁, φ₀₁) = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ V` in `H₃(R, q)`. -/
def photon (h f0 f1 f01 : R) : H3Elem R :=
  add one (add (smul f0 T0) (add (smul f1 T1) (smul f01 (vertex h))))

theorem photon_coords (h f0 f1 f01 : R) :
    photon h f0 f1 f01 = ⟨1, f0 - f01 * h, f1, f01, 0, 0⟩ := by
  ext <;> dsimp [photon, vertex, evalWord, mul, mulT0, mulT1, add, smul, one, T0, T1, T1inv] <;> ring

end RingOps

end H3Elem

/-- **Lean extraction of `e1 … e10` from the `H₃(R, q)` multiplication table (`0` SymPy gap).**
Over any `[CommRing R]` with `q * qi = 1`, `γ(f) γ(p) = V³` and `γ(f) γ(p) = γ(p) γ(f)` in
`H3Elem R` imply all ten scalar equations `e1 … e10` of `exchange_forces_neutral`. -/
theorem extract_exchange_equations_from_h3 {R : Type*} [CommRing R]
    (q qi f0 f1 f01 p0 p1 p01 : R) (hq : q * qi = 1)
    (hprod : H3Elem.mul (q - qi) (H3Elem.photon (q - qi) f0 f1 f01)
        (H3Elem.photon (q - qi) p0 p1 p01) = H3Elem.vertexCube (q - qi))
    (hcomm : H3Elem.mul (q - qi) (H3Elem.photon (q - qi) f0 f1 f01)
        (H3Elem.photon (q - qi) p0 p1 p01) =
      H3Elem.mul (q - qi) (H3Elem.photon (q - qi) p0 p1 p01)
        (H3Elem.photon (q - qi) f0 f1 f01)) :
    (f0*p0*q^2 + f0*p01*q + f0*p1*q^2 + f0*q + f01*p0*q + f01*p01 + f01*p1*q + f01 + f1*p0*q^2 + f1*p01*q + f1*p1*q^2 + f1*q + p0*q + p01 + p1*q = 0) ∧
    (f0*p0 - f0*p01*q + f0*p1 - f0*q - f01*p0*q + f01*p01*q^2 - f01*p1*q + f01*q^2 + f1*p0 - f1*p01*q + f1*p1 - f1*q - p0*q + p01*q^2 - p1*q = 0) ∧
    (f0*p0*q^6 + f0*p0*q^4 - f0*p01*q^7 - f0*p1*q^2 + f0*q^5 + f0*q^3 - f01*p0*q^7 + f01*p01*q^8 - f01*p01*q^6 - f01*p01*q^2 + f01*p1*q^5 + f01*p1*q^3 - f01*q^6 - f1*p0*q^2 - f1*p01*q + f1*p1*q^4 + f1*p1 - f1*q + p0*q^5 + p0*q^3 - p01*q^6 - p1*q + q^10 - 2*q^8 + q^6 - q^4 + 2*q^2 - 1 = 0) ∧
    (f0*p01*q^5 + f0*p1*q^4 - f01*p0*q^3 - f01*p01*q^6 + f01*p01*q^4 - f01*p01*q^2 + f01*q^4 - f1*p0*q^2 - f1*p01*q + f1*p1*q^4 - f1*p1*q^2 + f1*q^3 + p01*q^4 + p1*q^3 - q^8 + 2*q^6 - 2*q^4 + 2*q^2 - 1 = 0) ∧
    (-f0*p01*q^3 + f0*p1*q^4 + f01*p0*q^5 - f01*p01*q^6 + f01*p01*q^4 - f01*p01*q^2 + f01*q^4 - f1*p0*q^6 + f1*p01*q^7 - f1*p1*q^6 + f1*p1*q^4 - f1*q^5 + p01*q^4 - p1*q^5 - q^8 + 2*q^6 - 2*q^4 + 2*q^2 - 1 = 0) ∧
    (f0*p0*q^6 + f0*p0*q^4 + f0*p01*q^3 - f0*p1*q^8 - f0*q^7 - f0*q^5 + f01*p0*q^3 - f01*p01*q^8 - f01*p01*q^4 + f01*p01*q^2 - f01*p1*q^7 - f01*p1*q^5 - f01*q^4 - f1*p0*q^8 + f1*p01*q^9 + f1*p1*q^10 + f1*p1*q^6 + f1*q^9 - p0*q^7 - p0*q^5 - p01*q^4 + p1*q^9 - q^10 + 2*q^8 - q^6 + q^4 - 2*q^2 + 1 = 0) ∧
    (-f01*p1 + f1*p01 = 0) ∧
    (f0*p01*q^4 + f0*p01*q^2 + f0*p1*q^3 + f0*p1*q - f01*p0*q^4 - f01*p0*q^2 + f01*p1 - f1*p0*q^3 - f1*p0*q - f1*p01 = 0) ∧
    (-f0*p01*q^2 - f0*p01 + f0*p1*q^3 + f0*p1*q + f01*p0*q^2 + f01*p0 - f01*p1*q^4 - f1*p0*q^3 - f1*p0*q + f1*p01*q^4 = 0) := by
  rw [H3Elem.photon_coords, H3Elem.photon_coords, H3Elem.vertexCube_coords] at hprod
  rw [H3Elem.photon_coords, H3Elem.photon_coords] at hcomm
  have P0 := congrArg H3Elem.ce hprod
  have P1 := congrArg H3Elem.c0 hprod
  have P2 := congrArg H3Elem.c1 hprod
  have P3 := congrArg H3Elem.c01 hprod
  have P4 := congrArg H3Elem.c10 hprod
  have P5 := congrArg H3Elem.c010 hprod
  have C1 := congrArg H3Elem.c0 hcomm
  have C2 := congrArg H3Elem.c1 hcomm
  have C3 := congrArg H3Elem.c01 hcomm
  have C4 := congrArg H3Elem.c10 hcomm
  have C5 := congrArg H3Elem.c010 hcomm
  dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] at P0 P1 P2 P3 P4 P5 C1 C2 C3 C4 C5
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (1) * P0 + (q) * P1 + (q) * P2 + (q^2) * P3 + (q^2) * P4 + (q^3) * P5 + (f0*p0 - f0*p01*q + f0*p01*qi - 2*f01*p0*q + f01*p0*qi + f01*p01*q^2 - 2*f01*p01*q*qi + f01*p01*qi^2 - f01*p01 - f01 - f1*p01*q + f1*p1 - p01 + q^4 - 4*q^3*qi + 6*q^2*qi^2 - 4*q*qi^3 + qi^4) * hq
  · linear_combination (q^2) * P0 + (-q) * P1 + (-q) * P2 + (1) * P3 + (1) * P4 + (-qi) * P5 + (-f0*p0 + f0*p01*q - f0*p01*qi + f01*p0*q - f01*p0*qi - f01*p01*q^2 + 2*f01*p01*q*qi - f01*p01*qi^2 + f01*p01 + f01 - f1*p1 + p01 - q^4 + 4*q^3*qi - 6*q^2*qi^2 + 4*q*qi^3 - qi^4) * hq
  · linear_combination (q^4 + q^2) * P0 + (q^5 + q^3) * P1 + (-q) * P2 + (-q^2) * P3 + (-q^2) * P4 + (-q^3) * P5 + (f0*p0*q^4 + f0*p0*q^2 - 2*f0*p01*q^5 + f0*p01*q^4*qi - 2*f0*p01*q^3 + f0*p01*q^2*qi - f0*p01*q - 2*f01*p0*q^5 + f01*p0*q^4*qi - 2*f01*p0*q^3 + f01*p0*q^2*qi + 3*f01*p01*q^6 - 3*f01*p01*q^5*qi + f01*p01*q^4*qi^2 + 2*f01*p01*q^4 - 3*f01*p01*q^3*qi + f01*p01*q^2*qi^2 + f01*p01*q^2 - f01*p01*q*qi - f01*q^4 - f01*q^2 + f1*p01*q - f1*p1 - p01*q^4 - p01*q^2 + 5*q^8 - 10*q^7*qi + 10*q^6*qi^2 + 2*q^6 - 5*q^5*qi^3 - 9*q^5*qi + q^4*qi^4 + 10*q^4*qi^2 + 2*q^4 - 5*q^3*qi^3 - 5*q^3*qi + q^2*qi^4 + 4*q^2*qi^2 - 2*q^2 - q*qi^3 + q*qi + 1) * hq
  · linear_combination (q^3) * P2 + (q^4) * P3 + (-q^2) * P4 + (-q^3) * P5 + (f0*p01*q^3 - 2*f01*p01*q^4 + f01*p01*q^3*qi + f1*p01*q + f1*p1*q^2 - 4*q^6 + 6*q^5*qi - 4*q^4*qi^2 + q^4 + q^3*qi^3 - 2*q^2 + q*qi + 1) * hq
  · linear_combination (-q^5) * P2 + (q^4) * P3 + (-q^6) * P4 + (q^5) * P5 + (f0*p01*q^3 - f01*p01*q^4 + f01*p01*q^3*qi + f01*p01*q^2 + f1*p01*q^5 - f1*p1*q^4 - 3*q^6 + 4*q^5*qi - 3*q^4*qi^2 + 2*q^4 + q^3*qi^3 - 2*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1) * hq
  · linear_combination (q^8 + q^6) * P0 + (-q^7 - q^5) * P1 + (q^9) * P2 + (-q^8) * P3 + (-q^8) * P4 + (q^7) * P5 + (-f0*p0*q^6 - f0*p0*q^4 - f0*p01*q^6*qi - f0*p01*q^4*qi - f0*p01*q^3 + f01*p0*q^7 - f01*p0*q^6*qi - f01*p0*q^4*qi - f01*p0*q^3 + f01*p01*q^7*qi - f01*p01*q^6*qi^2 + f01*p01*q^5*qi - f01*p01*q^4*qi^2 + f01*p01*q^4 - f01*p01*q^3*qi - f01*p01*q^2 + f01*q^6 + f01*q^4 + f1*p01*q^7 + f1*p1*q^8 + p01*q^6 + p01*q^4 + q^9*qi - 3*q^8*qi^2 - 3*q^8 + 3*q^7*qi^3 + 4*q^7*qi - q^6*qi^4 - 4*q^6*qi^2 + q^6 + 3*q^5*qi^3 - q^5*qi - q^4*qi^4 + 2*q^4*qi^2 - q^4 - q^3*qi^3 + 2*q^3*qi - q^2*qi^2 + 2*q^2 - q*qi - 1) * hq
  · linear_combination (-1) * C1
  · linear_combination (1) * C1 + (q^2 + 1) * C2 + (q^3 + q) * C3 + (f0*p01*q^2 + f0*p01 - f01*p0*q^2 - f01*p0) * hq
  · linear_combination (-q^4) * C1 + (-q^4 - q^2) * C2 + (q^3 + q) * C3 + (f0*p01*q^2 + f0*p01 - f01*p0*q^2 - f01*p0) * hq

/-- **Unconditional derivation of photon term-by-term neutrality (N2 ≤ N1) in `H₃(R, q)`
(zero SymPy hypothesis, zero `Matrix`, Stage `T2`).**
For any commuting two-photon factorisation `γ(f) γ(p) = V³` and `γ(f) γ(p) = γ(p) γ(f)` in
`H₃(R, q)`, single-crossing weights vanish (`f0 = f1 = p0 = p1 = 0`) and the vertex weights
satisfy `q² (f01 + p01) = (q² − 1)²` and `(p01 − q² + 1)(p01 q² + q² − 1) = 0`. -/
theorem hecke_exchange_forces_neutral_unconditional {R : Type*} [CommRing R] [IsDomain R]
    (q qi f0 f1 f01 p0 p1 p01 : R) (hq_inv : q * qi = 1)
    (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + 1 ≠ 0)
    (h5 : q ^ 2 - q + 1 ≠ 0) (h6 : q ^ 2 + q + 1 ≠ 0)
    (hprod : H3Elem.mul (q - qi) (H3Elem.photon (q - qi) f0 f1 f01)
        (H3Elem.photon (q - qi) p0 p1 p01) = H3Elem.vertexCube (q - qi))
    (hcomm : H3Elem.mul (q - qi) (H3Elem.photon (q - qi) f0 f1 f01)
        (H3Elem.photon (q - qi) p0 p1 p01) =
      H3Elem.mul (q - qi) (H3Elem.photon (q - qi) p0 p1 p01)
        (H3Elem.photon (q - qi) f0 f1 f01)) :
    f0 = 0 ∧ f1 = 0 ∧ p0 = 0 ∧ p1 = 0 ∧ q ^ 2 * (f01 + p01) = (q ^ 2 - 1) ^ 2 ∧
      (p01 - q ^ 2 + 1) * (p01 * q ^ 2 + q ^ 2 - 1) = 0 := by
  have hq_ne : q ≠ 0 := by
    intro h0; rw [h0, zero_mul] at hq_inv; exact one_ne_zero hq_inv.symm
  obtain ⟨e1, e2, e3, e4, e5, e6, e7, e8, e9⟩ :=
    extract_exchange_equations_from_h3 q qi f0 f1 f01 p0 p1 p01 hq_inv hprod hcomm
  exact exchange_forces_neutral q f0 f1 f01 p0 p1 p01 hq_ne h1 h2 h3 h4 h5 h6
    e1 e2 e3 e4 e5 e6 e7 e8 e9 e7

/-- **Non-vacuity over every `CommRing R`:** the neutral photons with vertex weights
`f01 = q (q − qi)` and `p01 = −qi (q − qi)` commute and multiply to `V³` in `H3Elem R`. -/
theorem concrete_neutral_photons_factor_borromean {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    H3Elem.mul (q - qi) (H3Elem.photon (q - qi) 0 0 (q * (q - qi)))
        (H3Elem.photon (q - qi) 0 0 (-qi * (q - qi))) =
      H3Elem.vertexCube (q - qi) ∧
    H3Elem.mul (q - qi) (H3Elem.photon (q - qi) 0 0 (q * (q - qi)))
        (H3Elem.photon (q - qi) 0 0 (-qi * (q - qi))) =
      H3Elem.mul (q - qi) (H3Elem.photon (q - qi) 0 0 (-qi * (q - qi)))
        (H3Elem.photon (q - qi) 0 0 (q * (q - qi))) := by
  have hsum : q * (q - qi) + -qi * (q - qi) = (q - qi) ^ 2 := by ring
  have hmul : (q * (q - qi)) * (-qi * (q - qi)) = -(q - qi) ^ 2 := by
    linear_combination (-(q - qi) ^ 2) * hq
  constructor
  · rw [H3Elem.photon_coords, H3Elem.photon_coords, H3Elem.vertexCube_coords]
    ext
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]
      linear_combination (q - qi) ^ 2 * hmul
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]
      linear_combination (-(q - qi)) * hsum + (q - qi) ^ 3 * hmul
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]
      linear_combination (-(q - qi)) * hmul
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]
      linear_combination hsum + (-(q - qi) ^ 2) * hmul
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]
      linear_combination hmul
    · dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul]; ring
  · rw [H3Elem.photon_coords, H3Elem.photon_coords]
    ext <;> dsimp [H3Elem.mul, H3Elem.mulT0, H3Elem.mulT1, H3Elem.add, H3Elem.smul] <;> ring

end QOU.TwoPhotonExchange
