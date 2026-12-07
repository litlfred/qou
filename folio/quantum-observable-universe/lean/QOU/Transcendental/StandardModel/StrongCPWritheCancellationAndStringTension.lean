import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.StandardModel.ThetaQcdFramingCp
import ToricConicOpt.ConfinementLayerTower
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.StrongCPWritheCancellationAndStringTension

/-!
# StrongCPWritheCancellationAndStringTension: the archimedean step

The algebraic part of this module lives in `QOU.Core.StrongCPWritheCancellationAndStringTension` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters only through `Real.log` and `Real.exp` in `wilsonStringTension_real` and
`markovAreaDecay_real`. `QuadI.ofReal` is the ring-generic embedding `R → R[i]`, not `Complex.ofReal`,
so the writhe and Hermitian/Jarlskog sections are in Core. The singlet projector, the balanced Hecke
phase, the Casimir table, the Markov step `markovZ3`, the Creutz ratio and `wilsonStringTension` are
restated in Core over a commutative ring without fractions (integral singlet Gram matrix, Casimir in
units of `C₂/3`, non-numeral units inverted by `Ring.inverse`, Creutz ratio cross-multiplied; owner
ruling 2026-12-07), and so are the CP-even phase lemmas, with `ThetaQcdFramingCp.IsPurePhase`
now the division-free `bar x · x = 1` and signed powers through `ringZpow`. The former `[Field K]` statements are in fsh-guts
(`retired-lean/strongcp-field-2026-12-07`).

Archimedean step: T2 markovAreaDecay_real
-/
set_option autoImplicit false

namespace QOU.StandardModel.StrongCPWritheCancellationAndStringTension

open scoped BigOperators
open Matrix
open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)
open QOU.MathlibInfra.ConfinementLayerTower (ConfinementLayer natConfigToInt configCost)
open QOU.QInteger (qIntBal qIntBal_def)


-- ============================================================================
-- §3. SU(3)_c Quadratic Casimir Scaling & Markov-Trace / ConfinementLayer String Tension
-- ============================================================================

section CasimirAndStringTension

/-- Archimedean Wilson string tension $\sigma_{\mathrm{model}}(z, a_{\mathrm{cal}}) = (-\ln z) / a_{\mathrm{cal}}^2$ over `ℝ`. -/
noncomputable def wilsonStringTension_real (z aCal : ℝ) : ℝ :=
  wilsonStringTension (-Real.log z) aCal

/-- **Archimedean Exponential Area-Law & Strict String-Tension Positivity (`_real` pair of `markovAreaDecay`)**:
    For any Markov step $0 < z < 1$ (in particular $z = z_3(q)$ on $q \in (0, 3/2]$) and lattice spacing
    $a_{\mathrm{cal}} \neq 0$, $z^A = \exp(-(-\ln z) \cdot A)$, $\sigma_{\mathrm{model}}(z, a_{\mathrm{cal}}) > 0$,
    and Casimir scaling relates the adjoint and fundamental tensions by $\sigma_{\mathbf{8}} = \frac{9}{4}\sigma_{\mathbf{3}}$. -/
theorem markovAreaDecay_real {z aCal : ℝ} (hz0 : 0 < z) (hz1 : z < 1) (ha : aCal ≠ 0) (A : ℕ) :
    z ^ A = Real.exp (-((-Real.log z) * (A : ℝ))) ∧
    0 < wilsonStringTension_real z aCal ∧
    wilsonStringTension ((9 / 4 : ℝ) * (-Real.log z)) aCal =
      (9 / 4 : ℝ) * wilsonStringTension_real z aCal := by
  refine ⟨?_, ?_, ?_⟩
  · have hexp : z = Real.exp (Real.log z) := (Real.exp_log hz0).symm
    conv_lhs => rw [hexp]
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  · unfold wilsonStringTension_real wilsonStringTension
    have hlog_neg : Real.log z < 0 := Real.log_neg hz0 hz1
    rw [Ring.inverse_eq_inv']
    exact mul_pos (neg_pos.mpr hlog_neg) (inv_pos.mpr (sq_pos_of_ne_zero ha))
  · unfold wilsonStringTension_real wilsonStringTension
    ring

end CasimirAndStringTension

end QOU.StandardModel.StrongCPWritheCancellationAndStringTension
