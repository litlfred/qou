import QOU.Nuclear.NucleonSplitGibbsEnergy
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Core.NucleonSplitGibbsEnergyAnalytic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Gibbs map of the nucleon split: the analytic part: the archimedean step

The algebraic part of this module lives in `QOU.Core.NucleonSplitGibbsEnergyAnalytic` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `logZ_split` (kept with it, because their statements or proofs are analytic or use it: `logZp`, `logZn`, `logZ_split_hasDerivAt`, `uNat_eq`, `uNat_neg`, `uT_eq`, `uTower_eq`, `fSplit`, `tsSplit`, `hasDerivAt_bD`, `hasDerivAt_bNat`, `hasDerivAt_bT`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 logZ_split

Archimedean step: T3 `logZ_split`. The remaining 9 statement(s) of this file are one per module in the `NucleonSplitGibbsEnergyAnalytic/` chain; import `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic.UTowerLtFTower` for all of them.
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

open Real

/-- `log Z` of the proton (`K = q`) and neutron (`K = q⁻¹`) sectors with common factor `s`. -/
noncomputable def logZp (s : ℝ → ℝ) (q : ℝ) : ℝ := Real.log (q * s q)
noncomputable def logZn (s : ℝ → ℝ) (q : ℝ) : ℝ := Real.log (q⁻¹ * s q)

/-- **The common factor drops out at every order:** `log Z_n − log Z_p = −2 log q`. -/
theorem logZ_split (s : ℝ → ℝ) (q : ℝ) (hq : 0 < q) (hs : 0 < s q) :
    logZn s q - logZp s q = -2 * Real.log q := by
  unfold logZn logZp
  rw [Real.log_mul (inv_ne_zero hq.ne') hs.ne', Real.log_mul hq.ne' hs.ne', Real.log_inv]
  ring

/-- Free-energy split `ΔF = −(log Z_n − log Z_p)/β` with `β = b`. -/
noncomputable def fSplit (b q : ℝ) : ℝ := -(-2 * Real.log q) / b

/-- Sign convention: `F = U − TS`, so `TΔS = ΔU − ΔF`. -/
noncomputable def tsSplit (b b' q : ℝ) : ℝ := uSplit b' q - fSplit b q

end QOU.QBeta.NucleonSplitGibbsEnergy
  (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
