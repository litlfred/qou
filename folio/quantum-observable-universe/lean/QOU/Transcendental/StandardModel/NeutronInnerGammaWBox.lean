import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic

/-!
# The inner `γW` box of neutron decay: statement of the identification (no instance)

Bean `qou-serz` (lead from `qou-j0m5`; related `qou-jbnv`). Companion of
`NeutronOuterRadiativeCorrection`, which handles the outer correction.

**What the inner correction is (literature).** The universal inner correction to
superallowed and neutron decay is ([marcianosirlin2006], [seng2018])

  `Δ_R^V = (α/2π) [3 ln(M_Z/m_p) + ln(M_Z/M_A) + 2 C_Born + A_g] + 2 □^{VA}_{γW}`,

and the hadronic part is the `γW` box, written dispersively ([seng2018], eqs. 3–4) as

  `□^{VA}_{γW} = (3α/2π) ∫₀^∞ dQ²/Q² · M₃⁽⁰⁾(1, Q²) / (1 + Q²/M_W²)`,
  `M₃⁽⁰⁾(1, Q²) = (4/3) ∫₀¹ dx (1 + 2r)/(1 + r)² F₃⁽⁰⁾(x, Q²)`,  `r = √(1 + 4 m_N² x² / Q²)`,

where `F₃⁽⁰⁾` is the parity-odd isoscalar `γW` interference structure function of the nucleon.
`gammaWBox` and `nachtmannM3` below are these two formulas, for a given `F₃`.

**What the corpus has.** No object of the model produces `F₃⁽⁰⁾`, or any photon exchange at
the `B₃(ℂ)` weak vertex (`docs/audits/2026-12-04-gamma-w-box-scope.md`: corpus grep and
scope). So the box is not derived here. Importing `Δ_R^V = 0.02467(27)` would be fitting
(`qou-jbnv`) and is not done.

**What is stated.** `InnerGammaWBoxClass` (no instance): the model's photon-exchange
amplitude at the weak vertex, `box`, equals `gammaWBox` evaluated on the model's own
structure function `F3`. That identification, and the existence of a model `F3`, are the open
content.

**What is proved.**
* `nachtmannWeight_one`: at `r = 1` (the Bjorken limit `Q² → ∞` at fixed `x`) the Nachtmann
  weight is `3/4`, so `M₃ → ∫₀¹ F₃` there.
* `nachtmannM3_add`, `gammaWBox_add`: the box is additive in `F₃`. This is the split the
  literature uses (elastic Born part `C_Born` plus the inelastic remainder); any model `F3`
  that is a sum of channel contributions gives a sum of boxes.

The axial correction `δ_RC^λ` ([cirigliano2022], eqs. 12–15) is the same box structure with
the axial current; its EFT form carries low-energy constants with no corpus counterpart. It is
recorded as open in the audit, with no class.

-- Ref: [marcianosirlin2006] W. J. Marciano, A. Sirlin, PRL 96 (2006) 032002.
-- Ref: [seng2018] C.-Y. Seng, M. Gorchtein, H. H. Patel, M. J. Ramsey-Musolf,
--      PRL 121 (2018) 241804, arXiv:1807.10197.
-- Ref: [cirigliano2022] V. Cirigliano et al., PRL 129 (2022) 121801, arXiv:2202.10439.
-- Ref: [hayen2021] L. Hayen, PRD 103 (2021) 113001.
-/

namespace QOU.StandardModel.NeutronInnerGammaWBox

open MeasureTheory

/-- Nachtmann's variable `r = √(1 + 4 m_N² x² / Q²)`. -/
noncomputable def nachtmannR (mN x Q2 : ℝ) : ℝ := Real.sqrt (1 + 4 * mN ^ 2 * x ^ 2 / Q2)

/-- The Nachtmann weight `(1 + 2r)/(1 + r)²` of the first moment. -/
noncomputable def nachtmannWeight (r : ℝ) : ℝ := (1 + 2 * r) / (1 + r) ^ 2

/-- At `r = 1` (Bjorken limit) the weight is `3/4`. -/
theorem nachtmannWeight_one : nachtmannWeight 1 = 3 / 4 := by
  norm_num [nachtmannWeight]

/-- The first Nachtmann moment `M₃⁽⁰⁾(1, Q²) = (4/3) ∫₀¹ (1+2r)/(1+r)² F₃(x, Q²) dx`. -/
noncomputable def nachtmannM3 (mN : ℝ) (F3 : ℝ → ℝ → ℝ) (Q2 : ℝ) : ℝ :=
  4 / 3 * ∫ x in (0 : ℝ)..1, nachtmannWeight (nachtmannR mN x Q2) * F3 x Q2

/-- The dispersive `γW` box `(3α/2π) ∫₀^∞ dQ²/Q² · M₃(Q²)/(1 + Q²/M_W²)`. -/
noncomputable def gammaWBox (alpha mN MW : ℝ) (F3 : ℝ → ℝ → ℝ) : ℝ :=
  3 * alpha / (2 * Real.pi) *
    ∫ Q2 in Set.Ioi (0 : ℝ), nachtmannM3 mN F3 Q2 / (Q2 * (1 + Q2 / MW ^ 2))

/-- The first moment is additive in the structure function. -/
theorem nachtmannM3_add (mN Q2 : ℝ) (F G : ℝ → ℝ → ℝ)
    (hF : IntervalIntegrable (fun x => nachtmannWeight (nachtmannR mN x Q2) * F x Q2)
      volume 0 1)
    (hG : IntervalIntegrable (fun x => nachtmannWeight (nachtmannR mN x Q2) * G x Q2)
      volume 0 1) :
    nachtmannM3 mN (fun x Q => F x Q + G x Q) Q2 = nachtmannM3 mN F Q2 + nachtmannM3 mN G Q2 := by
  unfold nachtmannM3
  simp only [mul_add]
  rw [intervalIntegral.integral_add hF hG, mul_add]

/-- **The box is additive in the structure function** (e.g. Born plus inelastic). -/
theorem gammaWBox_add (alpha mN MW : ℝ) (F G : ℝ → ℝ → ℝ)
    (hF1 : ∀ Q2, IntervalIntegrable (fun x => nachtmannWeight (nachtmannR mN x Q2) * F x Q2)
      volume 0 1)
    (hG1 : ∀ Q2, IntervalIntegrable (fun x => nachtmannWeight (nachtmannR mN x Q2) * G x Q2)
      volume 0 1)
    (hF2 : IntegrableOn (fun Q2 => nachtmannM3 mN F Q2 / (Q2 * (1 + Q2 / MW ^ 2)))
      (Set.Ioi 0))
    (hG2 : IntegrableOn (fun Q2 => nachtmannM3 mN G Q2 / (Q2 * (1 + Q2 / MW ^ 2)))
      (Set.Ioi 0)) :
    gammaWBox alpha mN MW (fun x Q => F x Q + G x Q) =
      gammaWBox alpha mN MW F + gammaWBox alpha mN MW G := by
  unfold gammaWBox
  have h : (fun Q2 => nachtmannM3 mN (fun x Q => F x Q + G x Q) Q2 / (Q2 * (1 + Q2 / MW ^ 2)))
      = fun Q2 => nachtmannM3 mN F Q2 / (Q2 * (1 + Q2 / MW ^ 2))
          + nachtmannM3 mN G Q2 / (Q2 * (1 + Q2 / MW ^ 2)) := by
    funext Q2
    rw [nachtmannM3_add mN Q2 F G (hF1 Q2) (hG1 Q2), add_div]
  rw [h, integral_add hF2 hG2, mul_add]

/-- **Conjecture class (open, no instance).** The model's photon exchange at the `B₃(ℂ)`
weak vertex is the dispersive `γW` box of its own isoscalar structure function: `box =
gammaWBox α m_N M_W F3`. The fields are the model's values; the identification and the
existence of a model `F3` are the content. -/
class InnerGammaWBoxClass where
  /-- The model's fine-structure constant. -/
  alpha : ℝ
  /-- Nucleon mass (units fixed by the model). -/
  mN : ℝ
  /-- `W` mass, same units. -/
  MW : ℝ
  /-- The model's parity-odd isoscalar `γW` interference structure function `F₃⁽⁰⁾(x, Q²)`. -/
  F3 : ℝ → ℝ → ℝ
  /-- The model's photon-exchange amplitude at the weak vertex. -/
  box : ℝ
  /-- The identification. -/
  box_eq : box = gammaWBox alpha mN MW F3
  alpha_pos : 0 < alpha

/-- Under the class, a decomposition of the model's `F3` into channels decomposes the box. -/
theorem box_split [inst : InnerGammaWBoxClass] (F G : ℝ → ℝ → ℝ)
    (hFG : inst.F3 = fun x Q => F x Q + G x Q)
    (hF1 : ∀ Q2, IntervalIntegrable
      (fun x => nachtmannWeight (nachtmannR inst.mN x Q2) * F x Q2) volume 0 1)
    (hG1 : ∀ Q2, IntervalIntegrable
      (fun x => nachtmannWeight (nachtmannR inst.mN x Q2) * G x Q2) volume 0 1)
    (hF2 : IntegrableOn (fun Q2 => nachtmannM3 inst.mN F Q2 / (Q2 * (1 + Q2 / inst.MW ^ 2)))
      (Set.Ioi 0))
    (hG2 : IntegrableOn (fun Q2 => nachtmannM3 inst.mN G Q2 / (Q2 * (1 + Q2 / inst.MW ^ 2)))
      (Set.Ioi 0)) :
    inst.box = gammaWBox inst.alpha inst.mN inst.MW F + gammaWBox inst.alpha inst.mN inst.MW G := by
  rw [inst.box_eq, hFG, gammaWBox_add _ _ _ F G hF1 hG1 hF2 hG2]

end QOU.StandardModel.NeutronInnerGammaWBox
