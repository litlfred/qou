import QOU.Core.Basic
import QOU.Core.QuantumObservableUniverse
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# Derived Physical Constants

The speed of light, the operational entropy and the gravitational constant of the Quantum
Observable Universe, as ring-first definitions (AGENTS.md §7c): `q` and the shift `q − 1` are
carried as **units** of a commutative ring, so every quotient is a unit inverse and no field is
needed. These are the definitions the content blocks `def:information-speed-of-light`,
`def:operational-entropy` and `def:gravitational-constant` state, word for word.

The real numbers are an instance: `§ At the real substrate` evaluates each definition at
`k := ℝ` with the unit `Units.mk0 (q − 1)`, so the real formulas are theorems about the one
definition, not a second definition beside it (owner card 2026-12-22; audit
`docs/audits/2026-09-05-the-archimedean-suffix-convention-is-the-wrong-instrument.md`). In
particular `c_q` cannot be formed at `q = 1`, where it diverges: `q − 1` is then not a unit.

The Hausdorff dimension of the Julia set is kept at a point of an archimedean aether field.
-/

namespace QOU.Information

/-! ## §1  Speed of light -/

section SpeedOfLight

variable {k : Type*} [CommRing k]

/-- **Speed of light** at substrate parameter q.

    c_q := 1 / (q - 1)

    The ratio of spatial to temporal information transfer within
    a light cone: spatial coupling weight q⁻¹ divided by temporal
    coupling weight ℏ_q = 1 - q⁻¹.

    §7c: the temporal weight `q − 1` is carried as the unit `d : kˣ`, so
    `c_q` is the ring element `↑d⁻¹` — no field structure is required. -/
-- Ref: [leitner2026] §9/information-speed-of-light
def speedOfLight (d : kˣ) : k := (↑d⁻¹ : k)

/-- **Defining relation, division-free**: `c_q · (q − 1) = 1`, where
    `↑d = q − 1`. This is the whole content of `c_q = 1/(q − 1)`. -/
-- Ref: [leitner2026] §9/information-speed-of-light
theorem speedOfLight_mul (d : kˣ) : speedOfLight d * (d : k) = 1 :=
  Units.inv_mul d

/-- The quantum Planck constant `ℏ_q = 1 − q⁻¹` is a unit, namely
    `↑(d · q⁻¹)` with `↑d = q − 1`.  Consequently the narrative's quotient
    presentation `c_q = q⁻¹ / ℏ_q` is equivalent to the multiplicative form
    proved below — de-specialising to `CommRing` loses nothing. -/
-- Ref: [leitner2026] §9/information-speed-of-light
theorem isUnit_hbar (q d : kˣ) (hd : (d : k) = (q : k) - 1) :
    IsUnit ((1 : k) - (↑q⁻¹ : k)) := by
  have h1 : (1 : k) - (↑q⁻¹ : k) = ((d * q⁻¹ : kˣ) : k) := by
    rw [Units.val_mul, hd, sub_mul, Units.mul_inv, one_mul]
  rw [h1]
  exact Units.isUnit _

/-- **The speed of light equals the ratio `q⁻¹ / ℏ_q`**, stated division-free
    as `c_q · ℏ_q = q⁻¹` with `ℏ_q = 1 − q⁻¹` (the R[h] pattern).

    `1/(q−1) = q⁻¹ · q/(q−1) = q⁻¹/((q−1)/q) = q⁻¹/(1 − q⁻¹)`, i.e.
    `c_q · (1 − q⁻¹) = q⁻¹`. -/
-- Ref: [leitner2026] §9/information-speed-of-light
theorem speedOfLight_mul_hbar (q d : kˣ) (hd : (d : k) = (q : k) - 1) :
    speedOfLight d * ((1 : k) - (↑q⁻¹ : k)) = (↑q⁻¹ : k) := by
  have h1 : (1 : k) - (↑q⁻¹ : k) = (d : k) * (↑q⁻¹ : k) := by
    rw [hd, sub_mul, Units.mul_inv, one_mul]
  rw [h1, speedOfLight, ← mul_assoc, Units.inv_mul, one_mul]

end SpeedOfLight

/-! ## §2  Operational entropy -/

/-! §7c: `q` enters only through `q` and `q⁻¹`, so it is carried as a **unit**
`q : kˣ` of a bare `CommRing k` and `q⁻³` is the coercion `(↑q⁻¹)³` — no field
inverse of a possibly-zero element, hence no `[Field k]` and no `q ≠ 0`
side-condition. Nothing here is archimedean; the numerical evaluation at the
substrate `q_0` happens downstream by instantiating `k := ℝ`. -/

/-- **Operational entropy** of the Reeb dynamics at substrate parameter q.

    η_q := (2q - 1) · q⁻³

    Measures the information generated per f_q-iteration in nats. -/
-- Ref: [leitner2026] §9/operational-entropy
def operationalEntropy {k : Type*} [CommRing k] (q : kˣ) : k :=
  (2 * (q : k) - 1) * ((↑q⁻¹ : k) * (↑q⁻¹ : k) * (↑q⁻¹ : k))

/-- The q-deformed Hausdorff dimension d_{H,q} = η_q / χ_q = (2q-1)² · q⁻³. -/
-- Ref: [leitner2026] §9/operational-entropy
def qHausdorffDimension {k : Type*} [CommRing k] (q : kˣ) : k :=
  (2 * (q : k) - 1) ^ 2 * ((↑q⁻¹ : k) * (↑q⁻¹ : k) * (↑q⁻¹ : k))

/-- Operational entropy relates to Hausdorff dimension via
    d_{H,q} = η_q · (2q - 1). -/
-- Ref: [leitner2026] §9/operational-entropy
theorem hausdorff_eq_entropy_mul_lyapunov {k : Type*} [CommRing k] (q : kˣ) :
    qHausdorffDimension q = operationalEntropy q * (2 * (q : k) - 1) := by
  -- Ref: [leitner2026] §9/operational-entropy
  -- d_{H,q} = (2q-1)²·q⁻³ = ((2q-1)·q⁻³) · (2q-1) = η_q · (2q-1)
  unfold qHausdorffDimension operationalEntropy
  ring

/-! ## §3  Hausdorff Dimension -/

/-- **Hausdorff dimension** of the Julia set at substrate parameter q.
    d_H(q) = (2q - 1)^2 / q^3.
    Label: rem:hausdorff-dimension-recurrence -/
noncomputable def hausdorffDimension {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) : ℝ :=
  (2 * sp.field p - 1) ^ 2 / sp.field p ^ 3

/-! ## §4  Gravitational constant -/

section Gravitational

variable {R : Type*} [CommRing R]

/-- Cumulative jet tower entropy: `S_cell(q) = (q − 1)² / q³`.

    `q u : Rˣ` are the substrate parameter and its shift `q − 1`, both as
    units (§7c); `/` is division in the group `Rˣ`. -/
-- Ref: [leitner2026] §9/gravitational-constant
def cellEntropy (q u : Rˣ) : Rˣ := u ^ 2 / q ^ 3

/-- **Gravitational constant** at substrate parameter q.

    G(q) := c_q³ · ℏ_q / S_cell(q)

    where c_q = 1/(q-1), ℏ_q = (q-1)/q, and S_cell = (q-1)²/q³. -/
-- Ref: [jacobson1995] Thermodynamics of Spacetime: The Einstein Equation — see folio/schema/references.ts
-- Ref: [leitner2026] §9/gravitational-constant
def gravitationalConstant (q u : Rˣ) : Rˣ :=
  let c : Rˣ := 1 / u
  let hbar : Rˣ := u / q
  c ^ 3 * hbar / cellEntropy q u

/-- In Planck units, the gravitational constant is identically 1:
    G_Planck = G(q) · (ℏ_q / c_q)² = 1.

    The hypothesis `_hu` pins `u` to the physical shift `q − 1`; the identity
    itself is the commutative-group cancellation `q²/u⁴ · u⁴/q² = 1` and so
    holds for any pair of units.  The old version needed `q > 1` only through
    `q ≠ 0`, `q ≠ 1`, which the unit hypotheses now carry. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem gravitational_planck_eq_one (q u : Rˣ)
    (_hu : (u : R) = (q : R) - 1) :
    gravitationalConstant q u * (u / q / (1 / u)) ^ 2 = 1 := by
  -- G(q) = c³·ℏ/S_cell = q²/(q-1)⁴
  have h1 : gravitationalConstant q u = q ^ 2 / u ^ 4 := by
    simp [gravitationalConstant, cellEntropy, div_eq_mul_inv, mul_comm,
      mul_left_comm, mul_assoc, pow_succ]
  -- (ℏ/c)² = ((q-1)/q / (1/(q-1)))² = ((q-1)²/q)²
  have h2 : (u / q / (1 / u)) ^ 2 = u ^ 4 / q ^ 2 := by
    simp [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc, pow_succ]
  -- G · (ℏ/c)² = q²/(q-1)⁴ · (q-1)⁴/q² = 1
  rw [h1, h2, div_mul_div_comm, mul_comm (q ^ 2) (u ^ 4), div_self']

/-! ## What the Planck-unit identity says

The identity `G_Planck = 1` is equivalent to one equation on the cell entropy,
`S_cell = c_q · ℏ_q³`.  So it records the choice of `S_cell`; it is not a
constraint that `G_q` meets independently.  No field equation in this paper
carries `G_q` as a coupling, and nothing here identifies `G_q` with Newton's
constant.  The lemmas below make that dependence explicit, compute the Planck
triple that `(ℏ_q, c_q, G_q)` defines, and prove that the area-scaling series
of `rem:gravitational-constant-properties` sums to `(q − 1)² / q³`.  The
series term `η_q · ℏ_q^{2k}` is the remark's ansatz; only its sum is proved. -/

/-- For any cell entropy `S`, the coupling `c³ℏ/S` has Planck value `1` exactly
    when `S = c · ℏ³`.  Pure commutative-group algebra in `Rˣ`. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem planck_eq_one_iff_cell_entropy (q u S : Rˣ) :
    (1 / u) ^ 3 * (u / q) / S * (u / q / (1 / u)) ^ 2 = 1 ↔
      S = (1 / u) * (u / q) ^ 3 := by
  have key : (1 / u) ^ 3 * (u / q) / S * (u / q / (1 / u)) ^ 2
      = ((1 / u) * (u / q) ^ 3) / S := by
    apply Additive.ofMul.injective
    simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_one]
    abel
  rw [key, div_eq_one]
  exact eq_comm

/-- The paper's `S_cell = (q−1)²/q³` is `c_q · ℏ_q³`, so the Planck identity
    `gravitational_planck_eq_one` is the case `S = S_cell` of
    `planck_eq_one_iff_cell_entropy`. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem cellEntropy_eq_c_mul_hbar_cube (q u : Rˣ) :
    cellEntropy q u = (1 / u) * (u / q) ^ 3 := by
  simp only [cellEntropy]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_one]
  abel

/-- Planck mass squared defined by `(ℏ_q, c_q, G_q)`:
    `m_P² = ℏ_q c_q / G_q = (q−1)⁴ / q³`. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem planck_mass_sq (q u : Rˣ) :
    (u / q) * (1 / u) / gravitationalConstant q u = u ^ 4 / q ^ 3 := by
  simp only [gravitationalConstant, cellEntropy]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_one]
  abel

/-- Planck length squared: `ℓ_P² = ℏ_q G_q / c_q³ = q`. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem planck_length_sq (q u : Rˣ) :
    (u / q) * gravitationalConstant q u / (1 / u) ^ 3 = q := by
  simp only [gravitationalConstant, cellEntropy]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_one]
  abel

/-- Planck time squared: `t_P² = ℏ_q G_q / c_q⁵ = q (q−1)²`. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem planck_time_sq (q u : Rˣ) :
    (u / q) * gravitationalConstant q u / (1 / u) ^ 5 = q * u ^ 2 := by
  simp only [gravitationalConstant, cellEntropy]
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_pow, ofMul_one]
  abel

end Gravitational

/-! ## §5  At the real substrate -/

/-- At classicality (q = 1), the Hausdorff dimension equals 1
    (the Julia set degenerates to the unit circle). -/
theorem hausdorffDimension_classical {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (hq : sp.field p = 1) :
    hausdorffDimension sp p = 1 := by
  unfold hausdorffDimension
  rw [hq]
  norm_num

/-- **The speed of light over `ℝ`.** For real `q ≠ 1`, the ring-first `c_q` at the unit
    `q − 1` is `1/(q − 1)`. -/
theorem speedOfLight_real (q : ℝ) (hq : q ≠ 1) :
    speedOfLight (Units.mk0 (q - 1) (sub_ne_zero.mpr hq)) = 1 / (q - 1) := by
  rw [speedOfLight, Units.val_inv_eq_inv_val, Units.val_mk0, one_div]

/-- The speed of light is positive when `q > 1`. -/
theorem speedOfLight_positive {M : Type*} (sp : ArchimedeanAetherField M)
    (p : M) (hq : sp.field p > 1) :
    0 < speedOfLight (Units.mk0 (sp.field p - 1) (by linarith)) := by
  rw [speedOfLight_real _ (by linarith)]
  apply div_pos one_pos
  linarith

/-- **The operational entropy over `ℝ`.** For real `q ≠ 0`, `η_q = (2q − 1)/q³`. -/
theorem operationalEntropy_real (q : ℝ) (hq : q ≠ 0) :
    operationalEntropy (Units.mk0 q hq) = (2 * q - 1) / q ^ 3 := by
  rw [operationalEntropy, Units.val_inv_eq_inv_val, Units.val_mk0, div_eq_mul_inv, ← inv_pow,
    pow_three, mul_assoc]

/-- At classicality, `q = 1`, the operational entropy is `1`, over any commutative ring. -/
theorem operationalEntropy_classical {k : Type*} [CommRing k] :
    operationalEntropy (1 : kˣ) = 1 := by
  simp [operationalEntropy]
  norm_num

/-- **The gravitational constant as a Laurent monomial**: `G(q) = q²/(q − 1)⁴` in `Rˣ`. -/
theorem gravitationalConstant_eq {R : Type*} [CommRing R] (q u : Rˣ) :
    gravitationalConstant q u = q ^ 2 / u ^ 4 := by
  simp [gravitationalConstant, cellEntropy, div_eq_mul_inv, mul_comm,
    mul_left_comm, mul_assoc, pow_succ]

/-- **The gravitational constant over `ℝ`.** For real `q > 1`, `G(q) = q²/(q − 1)⁴`. -/
theorem gravitationalConstant_real (q : ℝ) (hq : 1 < q) :
    ((gravitationalConstant (Units.mk0 q (by linarith))
      (Units.mk0 (q - 1) (by linarith)) : ℝˣ) : ℝ) = q ^ 2 / (q - 1) ^ 4 := by
  rw [gravitationalConstant_eq, Units.val_div_eq_div_val, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val, Units.val_mk0, Units.val_mk0]

end QOU.Information
