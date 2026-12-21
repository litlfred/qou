import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# QOU.PreTranscription.T2N32MarkovMirror — the Markov trace does not see which root reads it

Stage `T2`: a commutative ring and a ring, no field, no fraction.

N32 reads an antiparticle (the CP image: mirror word, dual weights) at `q⁻¹`.  The attack of
2026-12-21 asked whether the antipode and the modular (thermal) twist of the Haar state force that
reading.  They do not, and this file proves the two facts that say why:

1. `mirror_isHecke`: the mirror generator `σ⁻¹ = σ − h` (`h = q − q⁻¹`) satisfies the Hecke
   relation at `q⁻¹`.  The antipode `g ↦ g⁻¹` of the braid group therefore carries `H_n(q)` onto
   `H_n(q⁻¹)` with the same underlying algebra.
2. `markov_param_mirror`: the Markov parameter of the mirror generator is the Markov parameter at
   `q⁻¹`: `z(q) − h = z(q⁻¹)` for `z (q² + 1) = q³`.  So one Markov trace on one algebra is the
   `q`-trace for `σ` and the `q⁻¹`-trace for `σ⁻¹`: the trace is intrinsic and tracial, with no
   modular twist, and the mirror reading `𝔪(β̄)(q) = 𝔪(β)(q⁻¹)` is an identity, not a choice.

What stays a choice is the evaluation: which of the two roots `q₀`, `q₀⁻¹` of `x² − δx + 1` a CP
image is evaluated at.  A modular twist acts on a homogeneous element by a power of `q`, but the
muon and tau mismatches are not powers of `q` (`def:antiparticle-mass-readout`), so no single twist
can supply the factor.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2N32MarkovMirror

/-- The mirror generator satisfies the Hecke relation at `q⁻¹`. -/
theorem mirror_isHecke {B : Type*} [Ring B] (q qb : B) (σ σinv : B) (hσq : σ * q = q * σ) (hσqb : σ * qb = qb * σ)
    (hH : σ * σ = (q - qb) * σ + 1) (hinv : σinv = σ - (q - qb)) :
    σinv * σinv = (qb - q) * σinv + 1 := by
  subst hinv
  have h1 : σ * (q - qb) = (q - qb) * σ := by rw [mul_sub, sub_mul, hσq, hσqb]
  calc (σ - (q - qb)) * (σ - (q - qb))
      = σ * σ - (q - qb) * σ - σ * (q - qb) + (q - qb) * (q - qb) := by noncomm_ring
    _ = (q - qb) * σ + 1 - (q - qb) * σ - (q - qb) * σ + (q - qb) * (q - qb) := by rw [hH, h1]
    _ = (qb - q) * (σ - (q - qb)) + 1 := by noncomm_ring

/-- **The Markov parameter of the mirror generator is the parameter at `q⁻¹`.** -/
theorem markov_param_mirror {k : Type*} [CommRing k] (q qb z zb : k) (h : q * qb = 1)
    (hreg : ∀ x : k, x * (q ^ 2 + 1) = 0 → x = 0)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (hzb : zb * (qb ^ 2 + 1) = qb ^ 3) :
    z - (q - qb) = zb := by
  have hzb' : zb * (q ^ 2 + 1) = qb := by
    linear_combination q ^ 2 * hzb - (zb - qb) * (1 + q * qb) * h
  have : (z - (q - qb) - zb) * (q ^ 2 + 1) = 0 := by
    linear_combination hz - hzb' + q * h
  exact sub_eq_zero.mp (hreg _ this)

end QOU.PreTranscription.T2N32MarkovMirror

#print axioms QOU.PreTranscription.T2N32MarkovMirror.mirror_isHecke
#print axioms QOU.PreTranscription.T2N32MarkovMirror.markov_param_mirror
