import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.StandardModel.QuaternionicSpectralResolvents

/-!
# Real `Real.log` / `Real.exp` Specialization of `QOU.QuaternionicSpectralResolvents`

Constructs `QuaternionicSpectralResolvents ℝ` from `Real.log` and `Real.exp` behind the
`QOU/Transcendental/` boundary (`epic qou-dk7p`).

-- Ref: [leitner2026] quantum-observable-universe/brings-surface/quaternionic-spectral-resolvents.ts
-/

set_option autoImplicit false

namespace QOU.QuaternionicSpectralResolvents

/-- Canonical `ℝ` constructor instantiating `logMap := Real.log` and `expMap := Real.exp`. -/
noncomputable def ofReal (qAbs : ℝ) (hq_pos : 0 < qAbs) (hq_le : qAbs ≤ 1)
    (H : Type) [instH : Ring H] (i j k : H) (ω : Fin 4 → H) :
    QuaternionicSpectralResolvents ℝ where
  qAbs := qAbs
  qAbs_pos := hq_pos
  qAbs_le_one := hq_le
  logMap := Real.log
  expMap := Real.exp
  log_nonpos := fun hp hle => Real.log_nonpos hp.le hle
  exp_log := fun hp => Real.exp_log hp
  r := -Real.log qAbs
  r_def := rfl
  H := H
  instH := instH
  i := i
  j := j
  k := k
  ω := ω

end QOU.QuaternionicSpectralResolvents
