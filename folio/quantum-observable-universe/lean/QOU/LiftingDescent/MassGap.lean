import QOU.LiftingDescent.TopologicalMass
import QOU.LiftingDescent.BraneTower
import QOU.Core.QuantumObservableUniverse
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Crossing-Energy Positivity and Categorical Gap Carrier

Proves elementary rational positivity of the crossing-energy gap functional
`crossingEnergyGap q = ½(q − q⁻¹)(q − 1)² > 0` for `q > 1` (vanishing at `q = 1`
and monotone increasing on `(1, ∞)`), and packages the speculative Yang–Mills
mass-gap carrier (`YangMillsMassGap`, `HasYangMillsMassGap`) used by the
companion speculative document.

Note on scope (owner ruling 2026-11-28): `crossingEnergyGap_pos` is an
elementary rational inequality over `ℝ`, whereas `YangMillsMassGap` bundles
`mass_gap` and `gap_positive` as structure fields rather than deriving a
Wightman quantum field theory on `ℝ⁴`. Existing declaration names
(`massGapBound`, `YangMillsMassGap`, etc.) are retained for downstream
compatibility alongside neutral `crossingEnergyGap` aliases.

## References

- [leitner2026] Models of QOUs: Crossing-energy gap; Companion speculative paper, Ch 1
- [jaffe2006] A. Jaffe & E. Witten, "Quantum Yang–Mills Theory",
  Clay Mathematics Institute Millennium Problem.
-/


namespace QOU.Torsion

/-! ## Minimum crossing energy -/

/-- The **minimum crossing energy** (Skein weight) at substrate
    parameter `q`.  Each crossing in a braid word contributes at
    least this much energy.

    `E_×(q) = ½(q − q⁻¹)` -/
noncomputable def minCrossingEnergy (q : ℝ) : ℝ :=
  (q - q⁻¹) / 2

/-- The minimum crossing energy equals `(q² − 1) / (2q)`. -/
theorem minCrossingEnergy_eq {q : ℝ} (hq : q ≠ 0) :
    minCrossingEnergy q = (q ^ 2 - 1) / (2 * q) := by
  unfold minCrossingEnergy
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q*2⁻¹) * (mul_inv_cancel₀ hq)

/-- The minimum crossing energy is strictly positive for `q > 1`. -/
theorem minCrossingEnergy_pos {q : ℝ} (hq : 1 < q) :
    0 < minCrossingEnergy q := by
  rw [minCrossingEnergy_eq (by linarith)]
  exact div_pos (by nlinarith) (by positivity)

/-- Explicit formula: at any `q > 1`, the crossing energy
    is `(q² − 1) / (2q)` which is strictly positive. -/
theorem minCrossingEnergy_explicit_pos {q : ℝ} (hq : 1 < q) :
    minCrossingEnergy q = (q ^ 2 - 1) / (2 * q) ∧
    0 < (q ^ 2 - 1) / (2 * q) := by
  constructor
  · exact minCrossingEnergy_eq (by linarith)
  · exact div_pos (by nlinarith) (by positivity)

/-! ## Mass gap lower bound -/

/-- The **mass gap lower bound** `Δ_q`: the minimum categorical mass
    any non-trivial vortex can have.

    `Δ_q = E_×(q) · (q − 1)² = ½(q − q⁻¹)(q − 1)²` -/
noncomputable def massGapBound (q : ℝ) : ℝ :=
  minCrossingEnergy q * (q - 1) ^ 2

/-- The mass gap bound is strictly positive for `q > 1`. -/
theorem massGapBound_pos {q : ℝ} (hq : 1 < q) :
    0 < massGapBound q := by
  unfold massGapBound
  apply mul_pos (minCrossingEnergy_pos hq)
  have : q - 1 ≠ 0 := by linarith
  positivity

/-- The mass gap bound vanishes at `q = 1` (classical limit:
    conformal symmetry restored, no mass gap). -/
theorem massGapBound_at_one : massGapBound 1 = 0 := by
  unfold massGapBound
  simp [minCrossingEnergy]

/-- The mass gap bound is monotonically increasing for `q > 1`.

    `Δ_q = E_×(q) · (q − 1)²` where `E_×(q) = (q − q⁻¹)/2`.
    Both factors are positive and increasing for `q > 1`, so
    their product is increasing. -/
theorem massGapBound_mono {q₁ q₂ : ℝ} (hq₁ : 1 < q₁) (hq₂ : q₁ ≤ q₂) :
    massGapBound q₁ ≤ massGapBound q₂ := by
  unfold massGapBound
  have hq₂_gt : 1 < q₂ := lt_of_lt_of_le hq₁ hq₂
  have he₁ := minCrossingEnergy_pos hq₁
  have he₂ := minCrossingEnergy_pos hq₂_gt
  -- Factor 1: minCrossingEnergy is increasing
  have he_mono : minCrossingEnergy q₁ ≤ minCrossingEnergy q₂ := by
    unfold minCrossingEnergy
    have h1_pos : (0 : ℝ) < q₁ := by linarith
    have h2_pos : (0 : ℝ) < q₂ := by linarith
    -- q⁻¹ is antitone for positive reals:
    -- q₁ ≤ q₂ and both positive → q₂⁻¹ ≤ q₁⁻¹
    -- Proof: q₂⁻¹ * q₁ ≤ 1 ≤ q₁⁻¹ * q₁ so q₂⁻¹ ≤ q₁⁻¹
    -- Or directly: (q₁ - q₁⁻¹) ≤ (q₂ - q₂⁻¹)
    -- because q increases and q⁻¹ decreases.
    -- We prove the combined inequality directly via nlinarith.
    have hne1 : q₁ ≠ 0 := ne_of_gt h1_pos
    have hne2 : q₂ ≠ 0 := ne_of_gt h2_pos
    -- (q₁ - q₁⁻¹)/2 ≤ (q₂ - q₂⁻¹)/2
    -- Equivalent to: q₁ * q₂ * (q₂ - q₁) + (q₂ - q₁) ≥ 0
    -- i.e. (q₂ - q₁)(q₁ * q₂ + 1) ≥ 0
    -- Both factors non-negative since q₁ ≤ q₂ and q₁, q₂ > 0.
    have key : q₁ - q₁⁻¹ ≤ q₂ - q₂⁻¹ := by
      have := mul_inv_cancel₀ hne1
      have := mul_inv_cancel₀ hne2
      nlinarith [mul_pos h1_pos h2_pos,
                 mul_le_mul_of_nonneg_left hq₂ (le_of_lt (inv_pos.mpr h2_pos)),
                 mul_le_mul_of_nonneg_right hq₂ (le_of_lt h1_pos)]
    linarith
  -- Factor 2: (q − 1)² is increasing for q ≥ 1
  have hs_mono : (q₁ - 1) ^ 2 ≤ (q₂ - 1) ^ 2 := by
    have h1 : 0 ≤ q₁ - 1 := by linarith
    have h2 : q₁ - 1 ≤ q₂ - 1 := by linarith
    nlinarith
  exact mul_le_mul he_mono hs_mono (by positivity) (le_of_lt he₂)

/-- Neutral alias for `massGapBound`: the crossing-energy gap functional
    `Δ_q = ½(q − q⁻¹)(q − 1)²`. -/
noncomputable abbrev crossingEnergyGap (q : ℝ) : ℝ :=
  massGapBound q

/-- `crossingEnergyGap q > 0` for `q > 1`. -/
theorem crossingEnergyGap_pos {q : ℝ} (hq : 1 < q) :
    0 < crossingEnergyGap q :=
  massGapBound_pos hq

/-- `crossingEnergyGap 1 = 0` at the symmetric point `q = 1`. -/
theorem crossingEnergyGap_at_one : crossingEnergyGap 1 = 0 :=
  massGapBound_at_one

/-- `crossingEnergyGap (-1) = 0` at the second `μ₂` root `q = -1`
    (`yang-mills-mass-gap.md`: `Δ_q` vanishes on `μ₂ = {1, -1}`). -/
theorem crossingEnergyGap_at_neg_one : crossingEnergyGap (-1) = 0 := by
  unfold crossingEnergyGap massGapBound minCrossingEnergy
  norm_num

/-- Division-free `[CommRing R]` cleared crossing-energy gap polynomial
    `2q · Δ_q = (q² - 1)(q - 1)² = (q + 1)(q - 1)³`, exhibiting multiplicity-3
    vanishing at `q = 1` and multiplicity-1 vanishing at `q = -1`. -/
def clearedCrossingGap {R : Type*} [CommRing R] (q : R) : R :=
  (q + 1) * (q - 1) ^ 3

theorem two_mul_q_mul_crossingEnergyGap {q : ℝ} (hq : q ≠ 0) :
    2 * q * crossingEnergyGap q = clearedCrossingGap q := by
  unfold crossingEnergyGap massGapBound clearedCrossingGap
  rw [minCrossingEnergy_eq hq]
  have h2q : 2 * q ≠ 0 := mul_ne_zero two_ne_zero hq
  calc 2 * q * ((q ^ 2 - 1) / (2 * q) * (q - 1) ^ 2)
      = (2 * q * ((q ^ 2 - 1) / (2 * q))) * (q - 1) ^ 2 := by ring
    _ = (q ^ 2 - 1) * (q - 1) ^ 2 := by rw [mul_div_cancel₀ _ h2q]
    _ = (q + 1) * (q - 1) ^ 3 := by ring

/-- Exact `μ₂ = {1, -1}` vanishing locus on `ℝ \ {0}` (`yang-mills-mass-gap.md`):
    for `q ≠ 0`, `crossingEnergyGap q = 0 ↔ q = 1 ∨ q = -1`. -/
theorem crossingEnergyGap_eq_zero_iff {q : ℝ} (hq : q ≠ 0) :
    crossingEnergyGap q = 0 ↔ q = 1 ∨ q = -1 := by
  constructor
  · intro h0
    have hcl : clearedCrossingGap q = 0 := by
      rw [← two_mul_q_mul_crossingEnergyGap hq, h0, mul_zero]
    unfold clearedCrossingGap at hcl
    rcases mul_eq_zero.mp hcl with hqp | hqm
    · exact Or.inr (by linarith)
    · have hqm1 : q - 1 = 0 := eq_zero_of_pow_eq_zero hqm
      exact Or.inl (by linarith)
  · rintro (rfl | rfl)
    · exact crossingEnergyGap_at_one
    · exact crossingEnergyGap_at_neg_one

/-- `crossingEnergyGap` is monotonically non-decreasing on `(1, ∞)`. -/
theorem crossingEnergyGap_mono {q₁ q₂ : ℝ} (hq₁ : 1 < q₁) (hq₂ : q₁ ≤ q₂) :
    crossingEnergyGap q₁ ≤ crossingEnergyGap q₂ :=
  massGapBound_mono hq₁ hq₂

/-- **The three parts of `prop:crossing-energy-gap` together**: the closed form;
positivity of the crossing weight and of the gap for `q > 1`; vanishing at `q = 1`
and the zero locus `μ₂ = {1, -1}` of `q² - 1`; monotonicity on `(1, ∞)`. -/
theorem crossing_energy_gap :
    (∀ q : ℝ, q ≠ 0 → crossingEnergyGap q = (q ^ 2 - 1) * (q - 1) ^ 2 / (2 * q)) ∧
    (∀ q : ℝ, 1 < q → 0 < minCrossingEnergy q ∧ 0 < crossingEnergyGap q) ∧
    (crossingEnergyGap 1 = 0 ∧ ∀ q : ℝ, q ≠ 0 → (q ^ 2 - 1 = 0 ↔ q = 1 ∨ q = -1)) ∧
    (∀ q₁ q₂ : ℝ, 1 < q₁ → q₁ ≤ q₂ → crossingEnergyGap q₁ ≤ crossingEnergyGap q₂) := by
  refine ⟨fun q hq => ?_, fun q hq => ⟨minCrossingEnergy_pos hq, crossingEnergyGap_pos hq⟩,
    ⟨crossingEnergyGap_at_one, fun q _ => ?_⟩, fun _ _ h₁ h₂ => crossingEnergyGap_mono h₁ h₂⟩
  · unfold crossingEnergyGap massGapBound
    rw [minCrossingEnergy_eq hq]
    ring
  · rw [sub_eq_zero]
    simp

/-! ## Categorical transfer matrix (spectral data) -/

/-- The **categorical transfer matrix** on the endomorphism algebra
    at level `n` of the brane tower.  This is the categorical
    analogue of the Hamiltonian: its spectrum determines the mass
    spectrum of excitations.

    LaTeX: referenced in `\label{def:categorical-transfer-matrix}` -/
structure CategoricalTransferMatrix where
  /-- The direct limit algebra (brane tower endomorphisms). -/
  dla : DirectLimitAlgebra
  /-- The vacuum state. -/
  vacuum : VacuumState dla
  /-- Eigenvalues of the transfer matrix, indexed by ℕ
      (ordered by increasing energy). -/
  eigenvalues : ℕ → ℝ
  /-- The vacuum eigenvalue is zero (by definition). -/
  vacuum_eigenvalue : eigenvalues 0 = 0
  /-- Eigenvalues are non-negative. -/
  eigenvalues_nonneg : ∀ n, 0 ≤ eigenvalues n
  /-- Eigenvalues are non-decreasing. -/
  eigenvalues_mono : Monotone eigenvalues

/-- A transfer matrix has a **mass gap** if the first excited state
    has strictly positive eigenvalue. -/
def CategoricalTransferMatrix.hasMassGap (tm : CategoricalTransferMatrix) : Prop :=
  0 < tm.eigenvalues 1

/-- The mass gap value (first non-zero eigenvalue). -/
noncomputable def CategoricalTransferMatrix.gapValue
    (tm : CategoricalTransferMatrix) : ℝ :=
  tm.eigenvalues 1

/-! ## Two-point function -/

/-- The **categorical two-point function**: the Frobenius pairing
    of a vortex morphism with its time-translated copy. -/
structure TwoPointFunction where
  tm : CategoricalTransferMatrix
  coefficients : ℕ → ℝ
  coefficients_nonneg : ∀ n, 0 ≤ coefficients n
  eval : ℝ → ℝ

/-- If the transfer matrix has a mass gap, the gap value is positive.

    AUDIT NOTE: Previously named `twoPoint_exponential_decay`, which was
    misleading — the theorem only restates gap positivity, not exponential
    decay. The actual exponential decay bound `|G(t)| ≤ C·e^{-Δ₀·t}`
    requires spectral theory not yet formalised. Renamed for honesty. -/
theorem twoPoint_gap_positive
    (tpf : TwoPointFunction)
    (hgap : tpf.tm.hasMassGap) :
    0 < tpf.tm.gapValue :=
  hgap

/-! ## The conjecture -/

/-- **Conjecture (Yang–Mills existence and mass gap).**

    LaTeX: `\label{conj:yang-mills-mass-gap}` -/
structure YangMillsMassGap where
  q : ℝ
  hq : 1 < q
  /-- The categorical transfer matrix (bundles its own dla + vacuum). -/
  transferMatrix : CategoricalTransferMatrix
  /-- **Mass gap**: the first excited eigenvalue is bounded below
      by the minimum crossing energy times `(q − 1)²`. -/
  mass_gap : massGapBound q ≤ transferMatrix.gapValue
  /-- **Positivity of gap**. -/
  gap_positive : transferMatrix.hasMassGap

/-- In any `YangMillsMassGap` instance, the gap is positive. -/
theorem yang_mills_gap_positive (ymg : YangMillsMassGap) :
    0 < ymg.transferMatrix.gapValue := ymg.gap_positive

/-- The gap is bounded below by the provable crossing-energy bound. -/
theorem yang_mills_gap_lower_bound (ymg : YangMillsMassGap) :
    0 < massGapBound ymg.q ∧ massGapBound ymg.q ≤ ymg.transferMatrix.gapValue :=
  ⟨massGapBound_pos ymg.hq, ymg.mass_gap⟩

/-- **Content-bearing §3b typeclass carrier for the categorical Yang–Mills mass gap**
    (`qou-d1td`).

    Replaces the earlier antecedent-asserting `mass_gap_holds : Prop` / `gap_present`
    wrapper with the two concrete spectral hypotheses (`1 < q` and
    `massGapBound q ≤ tm.gapValue`); strict gap positivity `tm.hasMassGap` and the
    packaged `YangMillsMassGap` structure are **derived** unconditionally below.
    Per `AGENTS.md §3b`, no global physical instance is supplied (only the explicit
    crossing-graded model spectrum `crossingGradedTM` instantiates this class).

    Ref: [jaffe2006] https://www.claymath.org/millennium/yang-mills-the-maths-gap/
    Ref: [leitner2026] speculative-open-problems/yang-mills-framing/yang-mills-mass-gap.md -/
class HasYangMillsMassGap (q : ℝ) (tm : CategoricalTransferMatrix) : Prop where
  /-- Substrate regime `1 < q`. -/
  hq : 1 < q
  /-- First excited eigenvalue bounded below by `Δ_q = ½(q - q⁻¹)(q - 1)²`. -/
  mass_gap : massGapBound q ≤ tm.gapValue

/-- Strict spectral-gap positivity `0 < tm.gapValue` derived from `[HasYangMillsMassGap q tm]`. -/
theorem HasYangMillsMassGap.gap_positive {q : ℝ} {tm : CategoricalTransferMatrix}
    [h : HasYangMillsMassGap q tm] : tm.hasMassGap :=
  lt_of_lt_of_le (massGapBound_pos h.hq) h.mass_gap

/-- Canonical `YangMillsMassGap` witness assembled from `[HasYangMillsMassGap q tm]`. -/
noncomputable def HasYangMillsMassGap.toYangMillsMassGap (q : ℝ)
    (tm : CategoricalTransferMatrix) [h : HasYangMillsMassGap q tm] : YangMillsMassGap where
  q := q
  hq := h.hq
  transferMatrix := tm
  mass_gap := h.mass_gap
  gap_positive := h.gap_positive

/-- **The millennium conjecture**: per-instance form derived from
    `HasYangMillsMassGap`. Callers bind `[HasYangMillsMassGap q tm]` to obtain a
    `YangMillsMassGap` witness for the specific `(q, tm)` under consideration.

    Ref: [jaffe2006] Jaffe & Witten, "Quantum Yang-Mills Theory," Clay Math. Inst. (2006)
    Ref: [leitner2026] speculative-open-problems/yang-mills-framing/yang-mills-mass-gap.md -/
theorem yangMillsMassGap_construction (q : ℝ) (_ : 1 < q)
    (tm : CategoricalTransferMatrix) [h : HasYangMillsMassGap q tm] :
    ∃ ymg : YangMillsMassGap, ymg.q = q ∧ ymg.transferMatrix = tm :=
  ⟨HasYangMillsMassGap.toYangMillsMassGap q tm, rfl, rfl⟩

/-! ## Confinement corollary -/

/-- **Confinement**: if the mass gap holds, then every finite-energy
    excitation is a colour singlet. -/
structure Confinement extends YangMillsMassGap where
  glueball_mass : ℝ
  glueball_bound : massGapBound q ≤ glueball_mass

/-- Confinement implies the glueball mass is positive. -/
theorem confinement_glueball_pos (c : Confinement) :
    0 < c.glueball_mass :=
  lt_of_lt_of_le (massGapBound_pos c.hq) c.glueball_bound

end QOU.Torsion
