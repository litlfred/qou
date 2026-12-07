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

end QOU.TwoPhotonExchange
