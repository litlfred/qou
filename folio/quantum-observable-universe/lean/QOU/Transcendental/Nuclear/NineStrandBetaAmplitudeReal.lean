/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandBetaAmplitude
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The 9-strand `n → p e⁻ ν̄ₑ` amplitude at real `q`: the archimedean side

Issue #10846. The generic algebra is in `QOU.Nuclear.NineStrandBetaAmplitude`. Here `L` is the
natural logarithm on positive reals, so the release is `2Λ·log q`.

## Proved

* `realLog`: `Real.log` as a `UnitLog` on `ℝˣ` (via the absolute value, which agrees with `log`
  on positive reals).
* `release_pos`: for `q > 1` and `Λ > 0` the release `2Λ·log q` is positive.
* `nine_strand_escapes_monotone`: the 9-strand energy meets both conditions that
  `QOU.QBeta.OneSidedNonlinearMaps.monotone_excluded` shows no function of one trace can meet:
  the lepton pair carries positive rest energy (`m_e > 0`) and `Q_β > 0`. It escapes because the
  threshold is additive over split components (the electron keeps its own `m_e`) while the release
  is evaluated on the core.
* `qbeta_over_me` (conditional on C9-F, C9-H and C9-Λ): `Q_β/m_e = 2·V·log q`, with
  `V = Vol(𝓑₃)`.

## Conjecture C9-Λ (labelled)

`Λ = m_e·V` with `V = Vol(𝓑₃) = 8G` (Catalan's constant `G`). This is the binding-chain scale
`α_bind` of `QOU.Confinement.WedderburnMassFormula`, used here for the decay core. It is a choice
among corpus scales: the ruled binding log law uses the tower `E₀` (4.2275 MeV, posited), which
gives a different `Q_β`. The value of `V` is not used in any proof below; it enters only the
numerical probe `computations/qbeta/qbeta_nine_strand_kms_amplitude_probe.py`.
-/

namespace QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal

open QOU.Nuclear.NineStrandBetaAmplitude

/-- The natural logarithm of the absolute value, as a logarithm on `ℝˣ`. On positive reals it is
`Real.log`. -/
noncomputable def realLog : UnitLog ℝ ℝ where
  toFun x := Real.log |(x : ℝ)|
  map_mul' x y := by
    simp only [Units.val_mul, abs_mul]
    exact Real.log_mul (abs_ne_zero.mpr x.ne_zero) (abs_ne_zero.mpr y.ne_zero)

/-- The unit `q` of `ℝ` for `q > 0`. -/
noncomputable def qUnit (q : ℝ) (hq : 0 < q) : ℝˣ := Units.mk0 q hq.ne'

theorem realLog_qUnit (q : ℝ) (hq : 0 < q) : realLog (qUnit q hq) = Real.log q := by
  show Real.log |q| = Real.log q
  rw [abs_of_pos hq]

/-- **The release is positive for `q > 1`, `Λ > 0`.** -/
theorem release_pos {q Λ : ℝ} (hq : 1 < q) (hΛ : 0 < Λ) : 0 < 2 * Λ * Real.log q := by
  have := Real.log_pos hq
  positivity

/-- **The 9-strand energy escapes `monotone_excluded`.** The split threshold gives the lepton pair
its own positive rest energy `m_e` (`ν̄` is the unknot, rest energy `0`), and under C9-F and C9-H
the `Q`-value is the positive release. Both conditions that no function of a single trace can
meet hold together. -/
theorem nine_strand_escapes_monotone {q Λ mn mp me ΔF : ℝ} (hq0 : 0 < q) (hq : 1 < q)
    (hΛ : 0 < Λ) (hme : 0 < me)
    [NineStrandSaddleFactorises realLog Λ (qUnit q hq0) ΔF]
    [NineStrandHopfQuantum mn mp me ΔF] :
    (mp + me + 0) - mp > 0 ∧ qValue mn mp me > 0 := by
  have hQ := qbeta_eq_release realLog Λ (qUnit q hq0) mn mp me ΔF
  rw [realLog_qUnit] at hQ
  refine ⟨by linarith, ?_⟩
  rw [hQ]
  exact release_pos hq hΛ

/-- **Conjecture C9-Λ.** The KMS temperature of the core transition is `m_e·V`, with `V` the
hyperbolic volume of the Borromean core (`8G`). -/
class NineStrandKMSScale (Λ me V : ℝ) : Prop where
  scale : Λ = me * V

/-- **Conditional on C9-F, C9-H, C9-Λ: `Q_β / m_e = 2·V·log q`**, a dimensionless statement
(the 2026-08-11 ruling asks for ratios, not absolute MeV). -/
theorem qbeta_over_me {q Λ mn mp me ΔF V : ℝ} (hq : 0 < q) (hme : me ≠ 0)
    [NineStrandSaddleFactorises realLog Λ (qUnit q hq) ΔF]
    [NineStrandHopfQuantum mn mp me ΔF] [hΛ : NineStrandKMSScale Λ me V] :
    qValue mn mp me / me = 2 * V * Real.log q := by
  have hQ := qbeta_eq_release realLog Λ (qUnit q hq) mn mp me ΔF
  rw [realLog_qUnit, hΛ.scale] at hQ
  rw [hQ]
  field_simp

/-- **Conditional on C9-F, C9-H, C9-Λ: `(m_n − m_p)/m_e = 1 + 2·V·log q`.** -/
theorem mass_difference_over_me {q Λ mn mp me ΔF V : ℝ} (hq : 0 < q) (hme : me ≠ 0)
    [NineStrandSaddleFactorises realLog Λ (qUnit q hq) ΔF]
    [NineStrandHopfQuantum mn mp me ΔF] [hΛ : NineStrandKMSScale Λ me V] :
    (mn - mp) / me = 1 + 2 * V * Real.log q := by
  have h := mass_difference_eq realLog Λ (qUnit q hq) mn mp me ΔF
  rw [realLog_qUnit, hΛ.scale] at h
  rw [h]
  field_simp

end QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal
