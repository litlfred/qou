import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import QOU.Core.ExactJetRemainders

/-!
# The three calibration lengths (audit 2026-12-14, issue #14248)

Scope (a). Ring-first over a generic commutative ring, no fractions, no measured value.
Audit: `docs/audits/length-dimensional/2026-12-14-cal-lengths-findings.md`.

CAL-1 (`m_e`) and CAL-3 (`m_π`) are masses, so each gives one length; CAL-2 fixes the pure number
`q`, so a CAL-2 length is `λ_C · f(q)`. Here `f = f_β` is the width length ratio
`ħc/Q_β ÷ λ_C = 4q⁶(q²+1)²/((q+1)S₁₆(q))`, carried as data `f` with its defining equation, where
`Q_β = |tr_M^{z_D}(Δ)| E₀` for the full-twist nucleon difference `Δ`
(`prop:qbeta-counit-closed-form`) and `S₁₆(q) = q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2`.

* `length_exponents_two_masses`: with `ħ, c, m_e, m_π`, a monomial is a length iff
  `a = 1, b = -1, d + e = -1`; the lengths are `λ_C · (m_π/m_e)^e`, two units and no third.
* `trace_zD_delta`: `t = 4 tr_M^z(Δ) = h(2h⁴ + h² − 2 + (h⁵ − 5h³ − 10h)z − (h⁶ + 9h⁴ + 14h² + 2)z²)`
  at `z(q²+1) = q³` and `hq = q² − 1` satisfies `q⁷(q²+1)² t = −q²(q²−1)S₁₆(q)`.
* `calTwo_sub_four_fifths`: `(5f − 4)(q+1)S₁₆ = (q−1)C(q)`, so `f = 4/5` at `q = 1`;
  `calTwo_slope_data`: `C(1) = −264`, `(q+1)S₁₆ = 20` at `q = 1`, first-order slope `−66/25`.
* `calTwo_mul_trace`: `f · t = −4q(q−1)` up to a nonvanishing factor; that is
  `f_β · |tr| = q(q − 1)`, so the width length is `ħc/E₀` divided by one Markov trace.
* `braid_scaling_eq`, `hecke_rescale`: rescaling generators, the braid relation forces equal
  scalings and the Hecke relation forces `λ² = 1` (where `1, σ` are independent): no free scale.
* `hecke_sign_swaps_h`: the surviving sign `σ ↦ −σ` sends `h ↦ −h`; the eigenvalues
  `(q, −q⁻¹)` go to `(−q, q⁻¹)`, i.e. `q ↦ −q`.
* `thermalTime_sq_mul_reebPressure`: `τ² P = q` for `τ = 1/ħ_q`, `P = q + q⁻¹ − 2`.
* `calibration_lengths_statement`: the bundled statement of `prop:calibration-lengths`.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.CalibrationLengths

/-- `ħ^a c^b m_e^d m_π^e` (dimensions `M L² T⁻¹`, `L T⁻¹`, `M`, `M`) is a length exactly when
`a = 1`, `b = -1`, `d + e = -1`. -/
theorem length_exponents_two_masses (a b d e : ℤ) :
    (a + d + e = 0 ∧ 2 * a + b = 1 ∧ -a - b = 0) ↔ (a = 1 ∧ b = -1 ∧ d + e = -1) := by
  omega

variable {R : Type*} [CommRing R]

/-- `4 tr_M^z(Δ)` for the full-twist nucleon difference, cleared at `z_D`. -/
theorem trace_zD_delta (q h z : R) (hh : h * q = q ^ 2 - 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 7 * (q ^ 2 + 1) ^ 2 * (h * (2 * h ^ 4 + h ^ 2 - 2 + (h ^ 5 - 5 * h ^ 3 - 10 * h) * z
        - (h ^ 6 + 9 * h ^ 4 + 14 * h ^ 2 + 2) * z ^ 2))
      = -(q ^ 2 * (q ^ 2 - 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) := by
  linear_combination (-h^6*q^10*z^2 - 2*h^6*q^8*z^2 - h^6*q^6*z^2 - h^5*q^11*z^2 + h^5*q^10*z - h^5*q^9*z^2 + 2*h^5*q^8*z + h^5*q^7*z^2 + h^5*q^6*z + h^5*q^5*z^2 - h^4*q^12*z^2 + h^4*q^11*z - 9*h^4*q^10*z^2 + 2*h^4*q^10 + h^4*q^9*z - 16*h^4*q^8*z^2 + 4*h^4*q^8 - h^4*q^7*z - 9*h^4*q^6*z^2 + 2*h^4*q^6 - h^4*q^5*z - h^4*q^4*z^2 - h^3*q^13*z^2 + h^3*q^12*z - 8*h^3*q^11*z^2 + 2*h^3*q^11 - 5*h^3*q^10*z - 7*h^3*q^9*z^2 + 2*h^3*q^9 - 12*h^3*q^8*z + 7*h^3*q^7*z^2 - 2*h^3*q^7 - 5*h^3*q^6*z + 8*h^3*q^5*z^2 - 2*h^3*q^5 + h^3*q^4*z + h^3*q^3*z^2 - h^2*q^14*z^2 + h^2*q^13*z - 7*h^2*q^12*z^2 + 2*h^2*q^12 - 6*h^2*q^11*z - 13*h^2*q^10*z^2 + h^2*q^10 - 7*h^2*q^9*z - 14*h^2*q^8*z^2 - 2*h^2*q^8 + 7*h^2*q^7*z - 13*h^2*q^6*z^2 + h^2*q^6 + 6*h^2*q^5*z - 7*h^2*q^4*z^2 + 2*h^2*q^4 - h^2*q^3*z - h^2*q^2*z^2 - h*q^15*z^2 + h*q^14*z - 6*h*q^13*z^2 + 2*h*q^13 - 7*h*q^12*z - 6*h*q^11*z^2 - h*q^11 - 11*h*q^10*z - h*q^9*z^2 - 3*h*q^9 - 6*h*q^8*z + h*q^7*z^2 + 3*h*q^7 - 11*h*q^6*z + 6*h*q^5*z^2 + h*q^5 - 7*h*q^4*z + 6*h*q^3*z^2 - 2*h*q^3 + h*q^2*z + h*q*z^2 - q^16*z^2 + q^15*z - 5*q^14*z^2 + 2*q^14 - 8*q^13*z - 3*q^12 - 4*q^11*z + 3*q^10*z^2 - 4*q^10 + 5*q^9*z - 2*q^8*z^2 + 2*q^8 - 5*q^7*z + 3*q^6*z^2 - 4*q^6 + 4*q^5*z - 3*q^4 + 8*q^3*z - 5*q^2*z^2 + 2*q^2 - q*z - z^2) * hh + (-q^17 - q^16*z - q^15 - 3*q^14*z + 8*q^12*z - q^11 - 5*q^10*z + 10*q^9 - 15*q^7 + 5*q^6*z + 16*q^5 - 8*q^4*z - 9*q^3 + 3*q^2*z + q + z) * hz

theorem calTwo_sub_four_fifths (q f : R)
    (hf : f * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) = 4 * q ^ 6 * (q ^ 2 + 1) ^ 2) :
    (5 * f - 4) * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) = (q - 1) * (-4*q^16 - 8*q^15 - 16*q^14 - 24*q^13 - 24*q^12 - 24*q^11 - 48*q^10 - 52*q^9 - 40*q^8 + 12*q^7 - 12*q^6 - 16*q^5 + 16*q^3 - 16*q - 8) := by
  linear_combination 5 * hf

/-- The first-order coefficient at the classical point: the cofactor is `−264` and the
denominator is `20` at `q = 1`, so `f = 4/5 − (66/25)(q − 1) + O((q − 1)²)`. -/
theorem calTwo_slope_data :
    ((fun q : R => -4*q^16 - 8*q^15 - 16*q^14 - 24*q^13 - 24*q^12 - 24*q^11 - 48*q^10 - 52*q^9 - 40*q^8 + 12*q^7 - 12*q^6 - 16*q^5 + 16*q^3 - 16*q - 8) 1 = -264) ∧
      ((fun q : R => (q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) 1 = 20) := by
  constructor <;> norm_num

theorem calTwo_mul_trace (q f t : R)
    (hf : f * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) = 4 * q ^ 6 * (q ^ 2 + 1) ^ 2)
    (ht : q ^ 7 * (q ^ 2 + 1) ^ 2 * t = -(q ^ 2 * (q ^ 2 - 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2))) :
    q ^ 7 * (q ^ 2 + 1) ^ 2 * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) * (f * t + 4 * q * (q - 1)) = 0 := by
  linear_combination ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2) * f) * ht
    + (-(q ^ 2 * (q ^ 2 - 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2))) * hf

/-! ## No free scale on the generators

Rescale each generator, `σᵢ ↦ λᵢ σᵢ`. The braid relation forces `λ₀ = λ₁`, and the Hecke
relation then forces `λ² = 1` wherever `1` and `σ` are independent: the algebra carries no free
scale, so a unit can enter only through the readout.
-/

/-- Braid relation on scalars: `λ₀ λ₁ λ₀ = λ₁ λ₀ λ₁` with `λ₀ λ₁` a unit gives `λ₀ = λ₁`. -/
theorem braid_scaling_eq (l₀ l₁ : R) (hu : IsUnit (l₀ * l₁))
    (hb : l₀ * l₁ * l₀ = l₁ * l₀ * l₁) : l₀ = l₁ := by
  have h : l₀ * l₁ * (l₀ - l₁) = 0 := by linear_combination hb
  have h2 : l₀ - l₁ = 0 := (hu.mul_right_eq_zero).mp h
  exact sub_eq_zero.mp h2

/-- Hecke relation under rescaling: if `s² = h s + 1` and `(λ s)² = h' (λ s) + 1` then
`(λ² − 1) • 1 = (λ h' − λ² h) • s`. -/
theorem hecke_rescale {A : Type*} [Ring A] [Algebra R A] (s : A) (h h' l : R)
    (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1) :
    (l ^ 2 - 1) • (1 : A) = (l * h' - l ^ 2 * h) • s := by
  have e : (l • s) * (l • s) = (l ^ 2) • (s * s) := by
    rw [smul_mul_smul_comm, sq]
  rw [e, hs, smul_add, smul_smul, smul_smul] at hl
  rw [sub_smul, sub_smul, one_smul]
  calc (l ^ 2) • (1 : A) - 1 = (l ^ 2 * h) • s + (l ^ 2) • (1 : A) - 1 - (l ^ 2 * h) • s := by abel
    _ = (h' * l) • s + 1 - 1 - (l ^ 2 * h) • s := by rw [hl]
    _ = (l * h') • s - (l ^ 2 * h) • s := by rw [mul_comm h' l]; abel

/-- The surviving sign `σ ↦ −σ` sends `h` to `−h`: the eigenvalues `(q, −q⁻¹)` become
`(−q, q⁻¹)`, i.e. `q ↦ −q`, wherever `s` is torsion-free over `R` in the sense `c • s = 0 → c = 0`. -/
theorem hecke_sign_swaps_h {A : Type*} [Ring A] [Algebra R A] (s : A) (h h' : R)
    (hs : s * s = h • s + 1) (hl : ((-1 : R) • s) * ((-1 : R) • s) = h' • ((-1 : R) • s) + 1)
    (hfree : ∀ c : R, c • s = 0 → c = 0) : h' = -h := by
  have e := hecke_rescale s h h' (-1) hs hl
  have : (-1 * h' - (-1) ^ 2 * h) • s = 0 := by rw [← e]; norm_num
  have := hfree _ this
  linear_combination -this

/-- **Statement of `prop:calibration-lengths`.** With `h q = q² − 1`, `z(q²+1) = q³`
(convention D), `t = 4 tr_M^z(Δ)` for the full-twist nucleon difference, and `f` the CAL-2 length
ratio at `q`: (o) two masses give one length family; (i) the trace identity; (ii) `5f − 4` has
the factor `q − 1`; (iii) `f · t = −4q(q − 1)` up to the nonvanishing factor; (iv) the remainder of
`f` after `4/5 − (66/25)(q − 1)` is `(q − 1)²` times an explicit quotient. -/
theorem calibration_lengths_statement (q h z t f : R)
    (hh : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (ht : t = h * (2 * h ^ 4 + h ^ 2 - 2 + (h ^ 5 - 5 * h ^ 3 - 10 * h) * z
        - (h ^ 6 + 9 * h ^ 4 + 14 * h ^ 2 + 2) * z ^ 2))
    (hf : f * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) = 4 * q ^ 6 * (q ^ 2 + 1) ^ 2) :
    (∀ a b d e : ℤ, (a + d + e = 0 ∧ 2 * a + b = 1 ∧ -a - b = 0) ↔
        (a = 1 ∧ b = -1 ∧ d + e = -1)) ∧
    q ^ 7 * (q ^ 2 + 1) ^ 2 * t = -(q ^ 2 * (q ^ 2 - 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) ∧
      (5 * f - 4) * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) = (q - 1) * (-4*q^16 - 8*q^15 - 16*q^14 - 24*q^13 - 24*q^12 - 24*q^11 - 48*q^10 - 52*q^9 - 40*q^8 + 12*q^7 - 12*q^6 - 16*q^5 + 16*q^3 - 16*q - 8) ∧
      q ^ 7 * (q ^ 2 + 1) ^ 2 * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) * (f * t + 4 * q * (q - 1)) = 0 ∧
      (25 * f - (20 - 66 * (q - 1))) * ((q + 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) =
        2 * (q - 1) ^ 2 * (33*(q - 1)^16 + 584*(q - 1)^15 + 4902*(q - 1)^14 + 25916*(q - 1)^13 + 96554*(q - 1)^12 + 268520*(q - 1)^11 + 575864*(q - 1)^10 + 970608*(q - 1)^9 + 1299673*(q - 1)^8 + 1389428*(q - 1)^7 + 1184958*(q - 1)^6 + 799592*(q - 1)^5 + 419156*(q - 1)^4 + 165260*(q - 1)^3 + 46368*(q - 1)^2 + 8532*(q - 1) + 1018) := by
  have htr : q ^ 7 * (q ^ 2 + 1) ^ 2 * t = -(q ^ 2 * (q ^ 2 - 1) * (q^16 + 2*q^14 + 6*q^10 - 3*q^8 + 6*q^6 - 4*q^4 + 4*q^2 - 2)) := by
    rw [ht]; exact trace_zD_delta q h z hh hz
  exact ⟨length_exponents_two_masses, htr, calTwo_sub_four_fifths q f hf,
    calTwo_mul_trace q f t hf htr,
    QOU.Core.ExactJetRemainders.widthLength_jet (q - 1) q f (by ring) hf⟩

/-! ## Thermal time and the Reeb pressure

With quantum temperature `T_q = ħ_q` (`def:quantum-pressure`), the thermal time is `τ = 1/T_q`.
The Reeb pressure is `P = q + q⁻¹ − 2 = q ħ_q²`. Then `τ² P = q`: time is fixed by the
pressure as a pure number, with no unit.
-/

theorem thermalTime_sq_mul_reebPressure (q qi b P t : R) (hq : q * qi = 1)
    (hb : b * q = q - 1) (hP : P = q + qi - 2) (ht : t * b = 1) : t ^ 2 * P = q := by
  linear_combination t ^ 2 * hP + (-(t ^ 2) * (q - 2) + t ^ 2 * b ^ 2 * q) * hq
    - t ^ 2 * qi * (2 * b * q - (b * q - (q - 1))) * hb + q * (t * b + 1) * ht

/-- The unit rescalings `(μ, λ, θ)` of mass, length and time (a cocharacter of `𝔾_m³`, written
by integer weights) that fix both `ħ = M L² T⁻¹` and `c = L T⁻¹` are exactly `(−l, l, l)`: one
`𝔾_m` survives, acting with weight `−1` on energies and `+1` on lengths. -/
theorem residual_unit_torus (m l t : ℤ) :
    (m + 2 * l - t = 0 ∧ l - t = 0) ↔ (m = -l ∧ t = l) := by
  omega

/-- Braid rigidity in an algebra: if `s₀ s₁ s₀ = s₁ s₀ s₁`, the rescaled generators satisfy
the braid relation, `s₀ s₁ s₀` is torsion-free and `λ₀ λ₁` is a unit, then `λ₀ = λ₁`. -/
theorem braid_rescale_eq {A : Type*} [Ring A] [Algebra R A] (s₀ s₁ : A) (l₀ l₁ : R)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁)
    (hl : (l₀ • s₀) * (l₁ • s₁) * (l₀ • s₀) = (l₁ • s₁) * (l₀ • s₀) * (l₁ • s₁))
    (hfree : ∀ c : R, c • (s₀ * s₁ * s₀) = 0 → c = 0) (hu : IsUnit (l₀ * l₁)) : l₀ = l₁ := by
  rw [smul_mul_smul_comm, smul_mul_smul_comm, smul_mul_smul_comm, smul_mul_smul_comm, ← hb]
    at hl
  have h0 : (l₀ * l₁ * l₀ - l₁ * l₀ * l₁) • (s₀ * s₁ * s₀) = 0 := by rw [sub_smul, hl, sub_self]
  exact braid_scaling_eq l₀ l₁ hu (sub_eq_zero.mp (hfree _ h0))

/-- Hecke rigidity with `1, s` independent: `λ² = 1` and `λ h' = λ² h`. -/
theorem hecke_rescale_rigid {A : Type*} [Ring A] [Algebra R A] (s : A) (h h' l : R)
    (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1)
    (hind : ∀ a c : R, a • (1 : A) + c • s = 0 → a = 0 ∧ c = 0) :
    l ^ 2 = 1 ∧ l * h' = l ^ 2 * h := by
  have e := hecke_rescale s h h' l hs hl
  have h0 : (l ^ 2 - 1) • (1 : A) + (-(l * h' - l ^ 2 * h)) • s = 0 := by
    rw [e, neg_smul, add_neg_cancel]
  obtain ⟨h1, h2⟩ := hind _ _ h0
  exact ⟨sub_eq_zero.mp h1, by linear_combination -h2⟩

/-- Over a domain the rescaling is a sign, and the sign `−1` sends `h ↦ −h`. -/
theorem hecke_rescale_sign [IsDomain R] {A : Type*} [Ring A] [Algebra R A] (s : A)
    (h h' l : R) (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1)
    (hind : ∀ a c : R, a • (1 : A) + c • s = 0 → a = 0 ∧ c = 0) :
    (l = 1 ∨ l = -1) ∧ (l = -1 → h' = -h) := by
  obtain ⟨h1, h2⟩ := hecke_rescale_rigid s h h' l hs hl hind
  refine ⟨mul_self_eq_one_iff.mp (by rw [← sq]; exact h1), fun hm => ?_⟩
  subst hm
  linear_combination -h2

/-- The sign over a ring without zero divisors (stated as a hypothesis, so no global domain
instance is needed). -/
theorem hecke_rescale_sign_of_noZeroDiv {A : Type*} [Ring A] [Algebra R A] (s : A)
    (h h' l : R) (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1)
    (hind : ∀ a c : R, a • (1 : A) + c • s = 0 → a = 0 ∧ c = 0)
    (hdom : ∀ a c : R, a * c = 0 → a = 0 ∨ c = 0) :
    (l = 1 ∨ l = -1) ∧ (l = -1 → h' = -h) := by
  obtain ⟨h1, h2⟩ := hecke_rescale_rigid s h h' l hs hl hind
  refine ⟨?_, fun hm => ?_⟩
  · rcases hdom (l - 1) (l + 1) (by linear_combination h1) with h3 | h3
    · exact Or.inl (sub_eq_zero.mp h3)
    · exact Or.inr (by linear_combination h3)
  · subst hm
    linear_combination -h2

/-- **Statement of `prop:no-free-scale`.** Over a commutative ring `R`: (i) one residual unit,
weight `l` on lengths and `−l` on energies; (ii) braid rigidity; (iii) Hecke rigidity
`λ² = 1`, `λh' = λ²h`, and, without zero divisors, `λ = ±1` with the sign sending `h ↦ −h`,
so that `h q = q² − 1` becomes `h' (−q) = (−q)² − 1`; (iv) `τ² P = q`. -/
theorem no_free_scale_statement {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (s₀ s₁ : B) (l₀ l₁ : R) (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁)
    (hl₀₁ : (l₀ • s₀) * (l₁ • s₁) * (l₀ • s₀) = (l₁ • s₁) * (l₀ • s₀) * (l₁ • s₁))
    (hfree : ∀ c : R, c • (s₀ * s₁ * s₀) = 0 → c = 0) (hu : IsUnit (l₀ * l₁))
    (s : A) (h h' l : R) (hs : s * s = h • s + 1) (hl : (l • s) * (l • s) = h' • (l • s) + 1)
    (q qi b P t : R) (hq : q * qi = 1) (hhq : h * q = q ^ 2 - 1) (hbq : b * q = q - 1)
    (hP : P = q + qi - 2) (ht : t * b = 1) :
    (∀ m n k : ℤ, (m + 2 * n - k = 0 ∧ n - k = 0) ↔ (m = -n ∧ k = n)) ∧
      (∀ n : ℤ, -n + 2 * n - 2 * n = -n) ∧
      l₀ = l₁ ∧
      ((l ^ 2 - 1) • (1 : A) = (l * h' - l ^ 2 * h) • s) ∧
      ((∀ a c : R, a • (1 : A) + c • s = 0 → a = 0 ∧ c = 0) →
        (l ^ 2 = 1 ∧ l * h' = l ^ 2 * h) ∧
        ((∀ a c : R, a * c = 0 → a = 0 ∨ c = 0) →
          (l = 1 ∨ l = -1) ∧ (l = -1 → h' = -h ∧ h' * (-q) = (-q) ^ 2 - 1))) ∧
      t ^ 2 * P = q := by
  refine ⟨residual_unit_torus, fun n => by ring, braid_rescale_eq s₀ s₁ l₀ l₁ hb hl₀₁ hfree hu,
    hecke_rescale s h h' l hs hl,
    fun hind => ⟨hecke_rescale_rigid s h h' l hs hl hind, fun hdom => ?_⟩,
    thermalTime_sq_mul_reebPressure q qi b P t hq hbq hP ht⟩
  obtain ⟨h1, h2⟩ := hecke_rescale_sign_of_noZeroDiv s h h' l hs hl hind hdom
  refine ⟨h1, fun hm => ⟨h2 hm, ?_⟩⟩
  rw [h2 hm]
  linear_combination hhq

end QOU.FluidDynamics.CalibrationLengths
