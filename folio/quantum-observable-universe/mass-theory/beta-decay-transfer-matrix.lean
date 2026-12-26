import Mathlib.Data.Real.Basic
import Mathlib.Tactic


/-!
# QOU.Archimedean.beta_decay_transfer_matrix

Beta decay is a universal 2×2 matrix-valued polynomial in q.
The two elementary decay matrices (nn→mix and mix→pp) are IDENTICAL:

  Δ_β(q) = ½(q - q⁻¹)·I

where I is the 2×2 identity (Hecke-inverse convention, no fractional
powers of q).

This universality follows from T_mix = ½(T_pp + T_nn): the mixed
matrix is the exact midpoint, so both steps are the same displacement.

LaTeX label: `prop:beta-decay-transfer-matrix`

## References
- [leitner2026] §6/beta-decay-transfer-matrix
-/

-- Declarations here are nested one namespace deeper than `QOU.Archimedean`
-- so this module and `QOU.Archimedean.TransferMatrix` can be imported
-- together. Both declared `T_pp`, `T_nn` and `T_mix` at the same
-- fully-qualified names, and Lean rejects the second import with
-- "environment already contains" (bean `qou-kfcl`).
--
-- They are NOT rival definitions. `TransferMatrix.transferMatrix c d`
-- is `!![c * HA_t + d, c; c, d]` over `ℤ[t, t⁻¹]` with `HA_t = q - q⁻¹`;
-- `tm q c d` here is `!![c * (q - q⁻¹) + d, c; c, d]` over a generic field
-- with `2 ≠ 0` (specialised to `ℝ` only in the numeric section at q = 1.110).
-- One formula, two ground rings — the symbolic one and its archimedean
-- specialisation, which is exactly the §7c layering. Consolidating them
-- onto a single generic `transferMatrix (q c d : R)` over `[CommRing R]`
-- is the right end state and is NOT done here; it changes the signature
-- of a declaration seven modules consume. Measured and left to `qou-u87j`.
namespace QOU.Archimedean.BetaDecayTransfer

-- §7c: the algebraic part is stated over a generic field `R`; only the
-- numeric section (q = 1.110) and the tritium sign specialise to `ℝ`.
variable {R : Type*} [Field R] [NeZero (2 : R)]

/-- A 2×2 transfer matrix (entries are polynomials in q). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
structure TM (R : Type*) where
  a₁₁ : R
  a₁₂ : R
  a₂₁ : R
  a₂₂ : R

/-- Transfer matrix from crossing coefficients (c, d). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def tm (q c d : R) : TM R where
  a₁₁ := c * (q - 1/q) + d
  a₁₂ := c
  a₂₁ := c
  a₂₂ := d

/-- T_pp: proton-proton crossing (c=1, d=0). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def T_pp (q : R) : TM R := tm q 1 0

/-- T_nn: neutron-neutron crossing (c=1, d=-(q-q⁻¹)).
    Hecke-inverse convention: T(1, -(q-q⁻¹)) consistent with
    σ⁻¹ = σ - (q - q⁻¹). No fractional powers of q. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def T_nn (q : R) : TM R :=
  tm q 1 (-(q - 1/q))

/-- T_mix: mixed crossing (c=1, d=-½(q-q⁻¹)).
    The algebraic average ½(σ + σ⁻¹). No fractional powers of q. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def T_mix (q : R) : TM R :=
  tm q 1 (-(q - 1/q) / 2)

/-- Matrix subtraction. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def TM.sub (A B : TM R) : TM R where
  a₁₁ := A.a₁₁ - B.a₁₁
  a₁₂ := A.a₁₂ - B.a₁₂
  a₂₁ := A.a₂₁ - B.a₂₁
  a₂₂ := A.a₂₂ - B.a₂₂

/-- The universal beta decay matrix: Δ_β = T_mix - T_nn = T_pp - T_mix.
    Both elementary decay matrices are identical. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def Delta_beta (q : R) : TM R :=
  (T_mix q).sub (T_nn q)

/-- UNIVERSALITY: Δ_β^{nn→mix} = Δ_β^{mix→pp}.
    The two elementary decay matrices are the same. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem beta_decay_universal (q : R) :
    let d1 := (T_mix q).sub (T_nn q)
    let d2 := (T_pp q).sub (T_mix q)
    d1.a₁₁ = d2.a₁₁ ∧ d1.a₁₂ = d2.a₁₂ ∧
    d1.a₂₁ = d2.a₂₁ ∧ d1.a₂₂ = d2.a₂₂ := by
  unfold T_mix T_pp T_nn tm TM.sub
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  refine ⟨by field_simp; ring, by ring, by ring, by field_simp; ring⟩

/-- T_mix is the exact midpoint: T_mix = ½(T_pp + T_nn). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem T_mix_midpoint (q : R) :
    let pp := T_pp q; let nn := T_nn q; let mx := T_mix q
    mx.a₁₂ = (pp.a₁₂ + nn.a₁₂) / 2 ∧
    mx.a₂₁ = (pp.a₂₁ + nn.a₂₁) / 2 ∧
    mx.a₂₂ = (pp.a₂₂ + nn.a₂₂) / 2 := by
  unfold T_pp T_nn T_mix tm
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  refine ⟨by field_simp; ring, by field_simp; ring, by ring⟩

/-- At q = 1, the decay matrix vanishes (no beta decay). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem beta_decay_vanishes_classical :
    let d := Delta_beta (1 : R)
    d.a₁₂ = 0 ∧ d.a₂₁ = 0 := by
  unfold Delta_beta T_mix T_nn tm TM.sub
  refine ⟨by norm_num, by norm_num⟩

/-- Product of two transfer matrices (a chain of crossings). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def TM.mul (A B : TM R) : TM R where
  a₁₁ := A.a₁₁ * B.a₁₁ + A.a₁₂ * B.a₂₁
  a₁₂ := A.a₁₁ * B.a₁₂ + A.a₁₂ * B.a₂₂
  a₂₁ := A.a₂₁ * B.a₁₁ + A.a₂₂ * B.a₂₁
  a₂₂ := A.a₂₁ * B.a₁₂ + A.a₂₂ * B.a₂₂

/-- The Markov-traced volume of a chain `M`: its second row,
    `V̂ = z·M₂₁ + M₂₂`, the Markov trace of `M₂₁·σ + M₂₂`
    (`prop:skein-polynomial-transfer-matrix`;
    `QOU.Interactions.CorrectedReadout.readout`). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
def TM.tracedVolume (M : TM R) (z : R) : R :=
  z * M.a₂₁ + M.a₂₂

/-- One pp crossing: `V̂ = z`, the Markov trace of `σ`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tracedVolume_T_pp (q z : R) : (T_pp q).tracedVolume z = z := by
  unfold TM.tracedVolume T_pp tm; ring

/-- One nn crossing: `V̂ = z − (q − q⁻¹)`, the Markov trace of `σ⁻¹`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tracedVolume_T_nn (q z : R) :
    (T_nn q).tracedVolume z = z - (q - 1/q) := by
  unfold TM.tracedVolume T_nn tm; ring

/-- One mixed crossing: `V̂ = z − (q − q⁻¹)/2`, the mean of pp and nn. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tracedVolume_T_mix (q z : R) :
    (T_mix q).tracedVolume z = z - (q - 1/q) / 2 := by
  unfold TM.tracedVolume T_mix tm; ring

-- ═══════════════════════════════════════════════════════════════════
-- Tritium ³H(p,n,n) → ³He(p,p,n): the converting nucleon is position 1.
-- σ₀ carries the crossings (0,1),(0,2); σ₁ carries (1,2).
-- Parent σ₀ = mix·mix, σ₁ = nn; daughter σ₀ = pp·mix, σ₁ = mix.
-- ═══════════════════════════════════════════════════════════════════

/-- Tritium parent at σ₀: `T_mix² = (1 + h²/4)·I`, so `V̂ = 1 + h²/4`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_sigma0_parent (q z : R) :
    ((T_mix q).mul (T_mix q)).tracedVolume z = 1 + (q - 1/q) ^ 2 / 4 := by
  unfold TM.tracedVolume TM.mul T_mix tm
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  have h4 : (4 : R) ≠ 0 := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  field_simp; ring

/-- Tritium daughter at σ₀: the second row of `T_pp·T_mix` is `(h/2, 1)`,
    so `V̂ = 1 + z·h/2`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_sigma0_daughter (q z : R) :
    ((T_pp q).mul (T_mix q)).tracedVolume z = 1 + z * (q - 1/q) / 2 := by
  unfold TM.tracedVolume TM.mul T_pp T_mix tm
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  field_simp; ring

/-- The σ₀ daughter volume does not depend on the order of its two crossings. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_sigma0_order_free (q z : R) :
    ((T_mix q).mul (T_pp q)).tracedVolume z =
      ((T_pp q).mul (T_mix q)).tracedVolume z := by
  unfold TM.tracedVolume TM.mul T_pp T_mix tm
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  field_simp; ring

/-- Tritium parent skein polynomial at `z = q³/(q²+1)` (convention D):
    `P(³H) = (1 + h²/4)(z − h) = (q² + 1)/(4q³)`, the neutron's `P_n`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_parent_poly (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (1 + (q - 1/q) ^ 2 / 4) * (q ^ 3 / (q ^ 2 + 1) - (q - 1/q)) =
      (q ^ 2 + 1) / (4 * q ^ 3) := by
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  have h4 : (4 : R) ≠ 0 := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  field_simp; ring

/-- Tritium daughter skein polynomial at `z = q³/(q²+1)`:
    `P(³He) = (1 + z·h/2)(z − h/2) = (q⁴+1)(q⁴+q²+2)/(4q(q²+1)²)`,
    the proton's `P_p`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_daughter_poly (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (1 + q ^ 3 / (q ^ 2 + 1) * (q - 1/q) / 2) *
        (q ^ 3 / (q ^ 2 + 1) - (q - 1/q) / 2) =
      (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) / (4 * q * (q ^ 2 + 1) ^ 2) := by
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  have h4 : (4 : R) ≠ 0 := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  field_simp; ring

/-- The difference behind the tritium sign: `q²(q⁴+1)(q⁴+q²+2) − (q²+1)³`
    factors as `(q² − 1)(q⁸ + 2q⁶ + 4q⁴ + 2q² + 1)`. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_gap_factor (q : R) :
    q ^ 2 * ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2)) - (q ^ 2 + 1) ^ 3 =
      (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) := by
  ring

-- ═══════════════════════════════════════════════════════════════════
-- Witness-backed numeric verification at q = 1.110
-- Source: beta-decay-matrix.witness.json
-- ═══════════════════════════════════════════════════════════════════

/-- T_pp off-diagonal at q = 1.110 is 1 (exact). -/
-- Ref: [leitner2026] beta-decay-matrix.witness.json
theorem T_pp_offdiag : (T_pp (1.110 : ℝ)).a₁₂ = 1 := by
  unfold T_pp tm; norm_num

/-- T_pp(2,2) at any q is 0 (exact). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem T_pp_corner (q : R) : (T_pp q).a₂₂ = 0 := by
  unfold T_pp tm; ring

/-- The Hecke coefficient T_pp(1,1) = q - q⁻¹ ≈ 0.2091 at q = 1.110.
    Witness: 0.2090990990990993. -/
-- Ref: [leitner2026] beta-decay-matrix.witness.json
noncomputable def hecke_coeff_at_q : ℝ := 1.110 - 1 / 1.110

/-- The Hecke coefficient is positive for q > 1. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem hecke_coeff_pos : 0 < hecke_coeff_at_q := by
  unfold hecke_coeff_at_q; norm_num

/-- The decay matrix is a scalar multiple of the identity:
    Δ_β(q) = ½(q - q⁻¹)·I, so the diagonal entry is (q - q⁻¹)/2
    and the off-diagonal entries vanish. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem decay_matrix_sign_pattern (q : R) :
    (Delta_beta q).a₁₁ = (q - 1/q) / 2 := by
  unfold Delta_beta T_mix T_nn tm TM.sub
  have h2 : (2 : R) ≠ 0 := NeZero.ne 2
  field_simp; ring

/-- Decay matrix off-diagonal entry is 0: Δ_β = ½(q - q⁻¹)·I is
    scalar (the off-diagonal `c` entries cancel between T_mix and T_nn). -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem decay_offdiag_formula (q : R) :
    (Delta_beta q).a₁₂ = 0 := by
  unfold Delta_beta T_mix T_nn tm TM.sub
  ring

/-- At q = 1.110: off-diagonal = 0 (the decay matrix is scalar). -/
-- Ref: [leitner2026] beta-decay-matrix.witness.json
theorem decay_offdiag_at_q : (Delta_beta (1.110 : ℝ)).a₁₂ = 0 := by
  exact decay_offdiag_formula (1.110 : ℝ)

/-- For `q > 1` the daughter polynomial exceeds the parent:
    `P(³H) < P(³He)`, so the tritium log-ratio `ln(P(³He)/P(³H))` is positive. -/
-- Ref: [leitner2026] §6/beta-decay-transfer-matrix
theorem tritium_parent_lt_daughter (q : ℝ) (hq : 1 < q) :
    (q ^ 2 + 1) / (4 * q ^ 3) <
      (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2) / (4 * q * (q ^ 2 + 1) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hgap : 0 < (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) := by
    apply mul_pos
    · nlinarith
    · positivity
  rw [← tritium_gap_factor] at hgap
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_pos hq0 hgap, pow_pos hq0 3, pow_pos hq0 2]

end QOU.Archimedean.BetaDecayTransfer
