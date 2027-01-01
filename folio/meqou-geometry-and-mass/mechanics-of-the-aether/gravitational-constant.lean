import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic


/-!
# QOU.Information.gravitationalConstant — Gravitational constant from information geometry

The gravitational constant G(q) := c_q³ · ℏ_q / S_cell(q) where
S_cell = (q-1)²/q³ is the cumulative jet tower entropy.  In Planck
units, G_Planck = 1 identically for all q > 1.

LaTeX label: `def:gravitational-constant`

## Base ring (§7c)

The previous version was stated over `[Field k]` with side conditions
`q ≠ 0`, `q ≠ 1`.  No field is needed: every quantity here — `c_q = 1/(q−1)`,
`ℏ_q = (q−1)/q`, `S_cell = (q−1)²/q³`, and `G = c_q³·ℏ_q/S_cell` — is a
Laurent **monomial** in `q` and `q − 1`, so the construction lives in the
unit group of any `CommRing` in which those two elements are invertible.

Accordingly `q` and the shift `q − 1` are carried as **units** `q u : Rˣ`,
and the whole computation happens in the commutative group `Rˣ`, where `/`
is group division — total, and not ring division.  Over a field the unit
hypotheses are exactly the old `q ≠ 0` and `q ≠ 1`, so nothing is lost;
unlike the field version this also applies over `ℤ[q, q⁻¹, (q−1)⁻¹]`, where
the objects actually live.

The Planck-unit identity is correspondingly a pure commutative-group
identity (`G = q²/(q−1)⁴` against `(ℏ/c)² = (q−1)⁴/q²`), needing no
`field_simp` and no archimedean structure.

## References
- [jacobson1995] https://doi.org/10.1103/PhysRevLett.75.1260
- [bekenstein1981] https://doi.org/10.1103/PhysRevD.23.287
- [leitner2026] §9/gravitational-constant
-/

namespace QOU.Information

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

end QOU.Information

namespace QOU.Information.Archimedean

/-- **Area-scaling series closes to `S_cell`.**  For real `q > 1`, with
    `η_q = (2q−1)/q³` and `ℏ_q = (q−1)/q`, the series `Σ_{k≥1} η_q ℏ_q^{2k}`
    converges and equals `(q−1)²/q³`.  The summand is the ansatz of
    `rem:gravitational-constant-properties`; this theorem proves its sum only. -/
-- Ref: [leitner2026] §9/gravitational-constant
theorem cell_entropy_series (q : ℝ) (hq : 1 < q) :
    HasSum (fun k : ℕ => (2 * q - 1) / q ^ 3 * (((q - 1) / q) ^ 2) ^ (k + 1))
      ((q - 1) ^ 2 / q ^ 3) := by
  have hq0 : 0 < q := by linarith
  set r : ℝ := ((q - 1) / q) ^ 2 with hr
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have h1 : 0 ≤ (q - 1) / q := div_nonneg (by linarith) hq0.le
    have h2 : (q - 1) / q < 1 := by rw [div_lt_one hq0]; linarith
    have : r = ((q - 1) / q) * ((q - 1) / q) := by rw [hr, sq]
    rw [this]; nlinarith
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left ((2 * q - 1) / q ^ 3 * r)
  have hsum : (2 * q - 1) / q ^ 3 * r * (1 - r)⁻¹ = (q - 1) ^ 2 / q ^ 3 := by
    have h1r : 1 - r = (2 * q - 1) / q ^ 2 := by
      rw [hr]; field_simp; ring
    have h2q : 2 * q - 1 ≠ 0 := by linarith
    rw [h1r, hr]; field_simp
  rw [← hsum]
  convert hg using 1
  funext k; ring

end QOU.Information.Archimedean
