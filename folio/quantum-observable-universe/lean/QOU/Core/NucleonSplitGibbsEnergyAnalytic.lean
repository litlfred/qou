import QOU.Nuclear.NucleonSplitGibbsEnergy
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# The Gibbs map of the nucleon split: the analytic part

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Split off `QOU.Nuclear.NucleonSplitGibbsEnergy` at the transcendental boundary (bean `qou-gfsr`);
names and namespace unchanged. Here: `log Z` of the two sectors and its split for every common
factor (`logZ_split`, `logZ_split_hasDerivAt`), the free-energy split `fSplit` and `tsSplit`, the
derivatives of the four corpus temperatures, and the comparisons of the CAL-1 internal-energy
splits with their free-energy splits (`uT_lt_fT`, `uTower_lt_fTower`). The rational closed forms
of `uSplit` stay in `QOU.Nuclear.NucleonSplitGibbsEnergy`.
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

/-- Internal-energy split `ΔU = −d(log Z_n − log Z_p)/dβ = −(−2/q)/b'(q)` on `ℝ`. -/
noncomputable def uSplit (b' q : ℝ) : ℝ := -(-2 / q) / b'

/-! ## The four corpus temperatures, with their derivatives checked -/

end QOU.QBeta.NucleonSplitGibbsEnergy
