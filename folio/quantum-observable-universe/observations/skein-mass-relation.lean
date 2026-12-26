import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real


/-!
# QOU.Experimental.skein_mass_relation — Skein-mass relation

(Corrected 2026-11-16: the mass does NOT obey a skein relation; see
`no_skein_on_volume_triple`.  The structure below records the former
claim.)  The mass functional M(H) was claimed to obey the quantum
Skein relation at every crossing:

  q · M(L₊) - q⁻¹ · M(L₋) = (q^{1/2} - q^{-1/2}) · M(L₀)

Evaluation of the lepton mass ratio m_μ/m_e against CODATA yields:
  m_μ/m_e = Vol(4₁)/ℏ_q² ≈ 2.02988/(1 - q⁻¹)²

LaTeX label: `rem:skein-mass-relation`

## References

- [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
- CODATA 2018 recommended values
- [leitner2026] §11-experimental-evidence/skein-mass-relation

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Experimental

/-- **Skein-mass relation**: the quantum Skein relation applied to
    the mass functional.

    At each crossing in the color-exchange space:
    `q · M(L₊) - q⁻¹ · M(L₋) = (q^{1/2} - q^{-1/2}) · M(L₀)` -/
-- Ref: [jones1985], [leitner2026] §11
structure SkeinMassRelation where
  /-- The substrate parameter q > 1. -/
  q : ℝ
  /-- q is greater than 1. -/
  q_gt_one : 1 < q
  /-- Mass of positive crossing resolution. -/
  mass_plus : ℝ
  /-- Mass of negative crossing resolution. -/
  mass_minus : ℝ
  /-- Mass of smoothed resolution. -/
  mass_zero : ℝ
  /-- The Skein relation for mass:
      `q · M(L₊) - q⁻¹ · M(L₋) = (q^(1/2) - q^(-1/2)) · M(L₀)`. -/
  skein_mass : q * mass_plus - q⁻¹ * mass_minus =
    (q ^ (1/2 : ℝ) - q ^ (-(1/2 : ℝ))) * mass_zero

/-- **Lepton mass ratio from knot volume**.

    The muon-electron mass ratio is determined by the hyperbolic
    volume of the figure-eight knot and the quantum Planck constant:
    `m_μ/m_e = Vol(4₁) / ℏ_q²`
    where `ℏ_q = 1 - q⁻¹`. -/
-- Ref: CODATA 2018, [leitner2026] §11
structure LeptonMassRatio where
  /-- The substrate parameter q. -/
  q : ℝ
  /-- q > 1. -/
  q_gt_one : 1 < q
  /-- Hyperbolic volume of the figure-eight knot 4₁.
      `Vol(4₁) = 2 · Cl₂(π/3) = 6 · Λ(π/3) ≈ 2.02988` — two regular ideal
      tetrahedra, each of volume `Cl₂(π/3) = 3 · Λ(π/3)`. -/
  vol_figure_eight : ℝ
  /-- Volume is positive. -/
  vol_pos : 0 < vol_figure_eight
  /-- CODATA muon-electron mass ratio. -/
  codata_ratio : ℝ := 206.7682827
  /-- The quantum Planck constant. -/
  hbar_q : ℝ := 1 - q⁻¹
  /-- The theoretical prediction: `m_μ/m_e = Vol(4₁)/ℏ_q²`. -/
  predicted_ratio : ℝ := vol_figure_eight / hbar_q ^ 2
  /-- The prediction matches CODATA within uncertainty. -/
  agreement : |predicted_ratio - codata_ratio| < 0.001

/-- The quantum Planck constant is positive for q > 1. -/
-- Ref: [leitner2026] §1
theorem hbar_q_pos_of_gt_one {q : ℝ} (hq : 1 < q) :
    0 < 1 - q⁻¹ := by
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

/-- The predicted ratio is positive when Vol(4₁) > 0 and q > 1. -/
-- Ref: [leitner2026] §11
theorem predicted_ratio_pos (lmr : LeptonMassRatio) :
    0 < lmr.vol_figure_eight / (1 - lmr.q⁻¹) ^ 2 := by
  apply div_pos lmr.vol_pos
  apply sq_pos_of_pos
  exact hbar_q_pos_of_gt_one lmr.q_gt_one

/-- **The mass functional obeys no skein relation (4₁ counterexample).**
    For a crossing of 4₁, the crossing change is the unknot and the
    smoothing is the Hopf link; both have hyperbolic volume 0, so the
    volume form of the mass vanishes on them.  Any relation
    `a·M(L₊) + b·M(L₋) = c·M(L₀)` with `a ≠ 0` then forces `M(4₁) = 0`,
    contradicting `M(4₁) > 0`. -/
-- Ref: [leitner2026] rem:skein-mass-relation (owner ruling 2026-11-16)
theorem no_skein_on_volume_triple (a b c mPlus : ℝ) (ha : a ≠ 0)
    (hpos : 0 < mPlus) : a * mPlus + b * 0 ≠ c * 0 := by
  intro h
  simp only [mul_zero, add_zero] at h
  rcases mul_eq_zero.mp h with h1 | h1
  · exact ha h1
  · exact absurd h1 (ne_of_gt hpos)

/-- In particular the formerly claimed form fails at every `q > 1`. -/
-- Ref: [leitner2026] rem:skein-mass-relation
theorem old_skein_mass_fails (q mPlus : ℝ) (hq : 1 < q) (hpos : 0 < mPlus) :
    q * mPlus - q⁻¹ * 0 ≠ (q ^ (1/2 : ℝ) - q ^ (-(1/2 : ℝ))) * 0 := by
  intro h
  simp only [mul_zero, sub_zero] at h
  have := mul_pos (by linarith : (0 : ℝ) < q) hpos
  linarith

/-- **No linear skein relation for a volume-proportional mass (both triples).**
    The relation is applied to the figure-eight triple `(4₁, 0₁, Hopf)` and to its mirror
    `(0₁, 4₁, Hopf*)`; every entry other than `4₁` has hyperbolic volume `0` (cited), so the
    mass vanishes there. If `M(4₁) ≠ 0`, no coefficients `(a, b) ≠ (0, 0)` satisfy both
    instances. Over any field. -/
-- Ref: [leitner2026] prop:no-skein-mass-relation
theorem no_skein_relation_volume {K : Type*} [Field K] (a b c m : K) (hm : m ≠ 0)
    (hab : a ≠ 0 ∨ b ≠ 0) :
    ¬ (a * m + b * 0 = c * 0 ∧ a * 0 + b * m = c * 0) := by
  rintro ⟨h1, h2⟩
  simp only [mul_zero, add_zero, zero_add] at h1 h2
  rcases hab with ha | hb
  · exact mul_ne_zero ha hm h1
  · exact mul_ne_zero hb hm h2

end QOU.Experimental
