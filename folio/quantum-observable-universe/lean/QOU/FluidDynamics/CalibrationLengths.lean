import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel

/-!
# The three calibration lengths (audit 2026-12-14, issue #14248)

Scope (a). Ring-first over a generic commutative ring, no fractions, no measured value.
Audit: `docs/audits/length-dimensional/2026-12-14-cal-lengths-findings.md`.

CAL-1 (`m_e`) and CAL-3 (`m_π`) are masses, so each gives one length; CAL-2 fixes the pure number
`q`, so a CAL-2 length is `λ_C · f(q)`. Here `f = f_β` is the ruled `z_D` width length ratio
`ħc/Q_β ÷ λ_C = 2q³(q²+1)/((q+1)(q⁴+1))`, carried as data `f` with its defining equation.

* `length_exponents_two_masses`: with `ħ, c, m_e, m_π`, a monomial is a length iff
  `a = 1, b = -1, d + e = -1`; the lengths are `λ_C · (m_π/m_e)^e`, two units and no third.
* `trace_zD_delta_short`: the convention-D Markov trace of `Δ_S`, doubled (`h² − 2hz`), at
  `z(q²+1) = q³` and `hq = q² − 1`, satisfies `q²(q²+1)(h² − 2hz) = −(q²−1)(q⁴+1)`.
* `calTwo_sub_one`: `(f − 1)(q+1)(q⁴+1) = (q−1)(q⁴+2q²+2q+1)`, so `f = 1` at `q = 1` (the
  CAL-2 length meets `λ_C` classically) with first-order slope `6/4 = 3/2`.
* `calTwo_bar`: `f(q⁻¹) = q⁻³ f(q)` (bar weight 3), in ring form.
* `calTwo_mul_trace`: `f · (h² − 2hz) = −2q(q−1)` up to the factor `q²(q²+1)(q+1)(q⁴+1)`; that
  is `f_β · |tr| = q(q − 1) = f_ε`, so the width length is `ħc/ε` divided by one Markov trace.
* `calTwo_hbar_form`, `calTwo_first_order`: on `Ĝ_m` (coordinate `ħ_q`, `q(1 − ħ_q) = 1`) the
  defining equation is polynomial and `f_β = 1 + (3/2) ħ_q + O(ħ_q²)` with explicit remainder.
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

theorem trace_zD_delta_short (q h z : R) (hh : h * q = q ^ 2 - 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) * (h ^ 2 - 2 * h * z) = -((q ^ 2 - 1) * (q ^ 4 + 1)) := by
  linear_combination (q ^ 2 + 1) * (h * q + (q ^ 2 - 1)) * hh - 2 * h * q ^ 2 * hz
    - 2 * q ^ 4 * hh

theorem calTwo_sub_one (q f : R) (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1)) :
    (f - 1) * ((q + 1) * (q ^ 4 + 1)) = (q - 1) * (q ^ 4 + 2 * q ^ 2 + 2 * q + 1) := by
  linear_combination hf

/-- The first-order coefficient at the classical point: the cofactor is `6` and the
denominator is `4` at `q = 1`. -/
theorem calTwo_slope_data :
    ((1 : R) ^ 4 + 2 * 1 ^ 2 + 2 * 1 + 1 = 6) ∧ (((1 : R) + 1) * (1 ^ 4 + 1) = 4) := by
  constructor <;> norm_num

theorem calTwo_bar (q qi f g : R) (hq : q * qi = 1)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1))
    (hg : g * ((qi + 1) * (qi ^ 4 + 1)) = 2 * qi ^ 3 * (qi ^ 2 + 1)) :
    (q ^ 3 * g - f) * ((q + 1) * (q ^ 4 + 1)) = 0 := by
  linear_combination (-1 : R) * hf + q ^ 8 * hg
    + (-g * q ^ 7 * qi ^ 4 - g * q ^ 7 * qi ^ 3 - g * q ^ 7 - g * q ^ 6 * qi ^ 3
      - g * q ^ 6 * qi ^ 2 - g * q ^ 5 * qi ^ 2 - g * q ^ 5 * qi - g * q ^ 4 * qi - g * q ^ 4
      - g * q ^ 3 + 2 * q ^ 7 * qi ^ 4 + 2 * q ^ 7 * qi ^ 2 + 2 * q ^ 6 * qi ^ 3
      + 2 * q ^ 6 * qi + 2 * q ^ 5 * qi ^ 2 + 2 * q ^ 5 + 2 * q ^ 4 * qi + 2 * q ^ 3) * hq

theorem calTwo_mul_trace (q f t : R)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1))
    (ht : q ^ 2 * (q ^ 2 + 1) * t = -((q ^ 2 - 1) * (q ^ 4 + 1))) :
    q ^ 2 * (q ^ 2 + 1) * ((q + 1) * (q ^ 4 + 1)) * (f * t + 2 * q * (q - 1)) = 0 := by
  linear_combination q ^ 2 * (q ^ 2 + 1) * t * hf + 2 * q ^ 3 * (q ^ 2 + 1) * ht

/-! ## The formal group `Ĝ_m` at the classical point

Coordinate `x = ħ_q = 1 − q⁻¹`, i.e. `q (1 − x) = 1`, group law `x ⊕ x' = x + x' − x x'`
(`hbar_mul` on main). In this coordinate the defining equation of `f_β` is polynomial, and the
first-order statement `f_β = 1 + (3/2) x + O(x²)` holds with an explicit remainder.
-/

/-- `f_β` in the `ħ_q` coordinate: `f (2 − x)((1 − x)⁴ + 1) = 2((1 − x)² + 1)`. -/
theorem calTwo_hbar_form (q x f : R) (hq : q * (1 - x) = 1)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1)) :
    f * ((2 - x) * ((1 - x) ^ 4 + 1)) = 2 * ((1 - x) ^ 2 + 1) := by
  linear_combination (1 - x) ^ 5 * hf + (-f * q ^ 4 * x ^ 4 + 4 * f * q ^ 4 * x ^ 3 - 6 * f * q ^ 4 * x ^ 2 + 4 * f * q ^ 4 * x - f * q ^ 4 - f * q ^ 3 * x ^ 4 + 5 * f * q ^ 3 * x ^ 3 - 9 * f * q ^ 3 * x ^ 2 + 7 * f * q ^ 3 * x - 2 * f * q ^ 3 + f * q ^ 2 * x ^ 3 - 4 * f * q ^ 2 * x ^ 2 + 5 * f * q ^ 2 * x - 2 * f * q ^ 2 - f * q * x ^ 2 + 3 * f * q * x - 2 * f * q - f * x ^ 4 + 4 * f * x ^ 3 - 6 * f * x ^ 2 + 5 * f * x - 3 * f + 2 * q ^ 4 * x ^ 4 - 8 * q ^ 4 * x ^ 3 + 12 * q ^ 4 * x ^ 2 - 8 * q ^ 4 * x + 2 * q ^ 4 - 2 * q ^ 3 * x ^ 3 + 6 * q ^ 3 * x ^ 2 - 6 * q ^ 3 * x + 2 * q ^ 3 + 2 * q ^ 2 * x ^ 4 - 8 * q ^ 2 * x ^ 3 + 14 * q ^ 2 * x ^ 2 - 12 * q ^ 2 * x + 4 * q ^ 2 - 2 * q * x ^ 3 + 6 * q * x ^ 2 - 8 * q * x + 4 * q + 2 * x ^ 2 - 4 * x + 4) * hq

/-- First order on `Ĝ_m`: `(2 f − (2 + 3x)) · (2 − x)((1 − x)⁴ + 1) = x² · r(x)`, so
`f = 1 + (3/2) x + O(x²)` wherever `2` and the denominator are units. -/
theorem calTwo_first_order (x f : R)
    (hx : f * ((2 - x) * ((1 - x) ^ 4 + 1)) = 2 * ((1 - x) ^ 2 + 1)) :
    (2 * f - (2 + 3 * x)) * ((2 - x) * ((1 - x) ^ 4 + 1)) =
      x ^ 2 * (3 * x ^ 4 - 16 * x ^ 3 + 30 * x ^ 2 - 20 * x + 2) := by
  linear_combination 2 * hx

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

/-- **Statement of `prop:calibration-lengths`.** With `q q⁻¹ = 1`, `h q = q² − 1`,
`z(q²+1) = q³` (convention D), `t = h² − 2hz` (twice `tr_M^{z_D}(Δ_S)`), `f` the CAL-2 length
ratio at `q` and `g` the same at `q⁻¹`:
(o) two masses give one length family; (i) the trace identity; (ii) `f − 1` has the factor
`q − 1`; (iii) first order `3/2` in `x = ħ_q`; (iv) bar weight 3; (v) `f · t = −2q(q − 1)` up to the nonvanishing factor. -/
theorem calibration_lengths_statement (q qi h z t f g : R) (hq : q * qi = 1)
    (hh : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ht : t = h ^ 2 - 2 * h * z)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1))
    (hg : g * ((qi + 1) * (qi ^ 4 + 1)) = 2 * qi ^ 3 * (qi ^ 2 + 1))
    (x : R) (hx : q * (1 - x) = 1) :
    (∀ a b d e : ℤ, (a + d + e = 0 ∧ 2 * a + b = 1 ∧ -a - b = 0) ↔
        (a = 1 ∧ b = -1 ∧ d + e = -1)) ∧
    q ^ 2 * (q ^ 2 + 1) * t = -((q ^ 2 - 1) * (q ^ 4 + 1)) ∧
      (f - 1) * ((q + 1) * (q ^ 4 + 1)) = (q - 1) * (q ^ 4 + 2 * q ^ 2 + 2 * q + 1) ∧
      (2 * f - (2 + 3 * x)) * ((2 - x) * ((1 - x) ^ 4 + 1)) =
        x ^ 2 * (3 * x ^ 4 - 16 * x ^ 3 + 30 * x ^ 2 - 20 * x + 2) ∧
      (q ^ 3 * g - f) * ((q + 1) * (q ^ 4 + 1)) = 0 ∧
      q ^ 2 * (q ^ 2 + 1) * ((q + 1) * (q ^ 4 + 1)) * (f * t + 2 * q * (q - 1)) = 0 := by
  have htr : q ^ 2 * (q ^ 2 + 1) * t = -((q ^ 2 - 1) * (q ^ 4 + 1)) := by
    rw [ht]; exact trace_zD_delta_short q h z hh hz
  exact ⟨length_exponents_two_masses, htr, calTwo_sub_one q f hf, calTwo_first_order x f (calTwo_hbar_form q x f hx hf),
    calTwo_bar q qi f g hq hf hg, calTwo_mul_trace q f t hf htr⟩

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
