import QOU.Transcendental.Zeta.CarlsonReduction.EqOfEqOnNat

/-!
# `CarlsonReduction`, step 4 of 11: `differentiableAt_zetaCarlson`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T1 differentiableAt_zetaCarlson
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- The normalised function `ζ(−s)/Γ(1+s)`. -/
noncomputable def zetaCarlson (s : ℂ) : ℂ := riemannZeta (-s) * (Gamma (1 + s))⁻¹

theorem differentiableAt_zetaCarlson {s : ℂ} (hs : s ≠ -1) :
    DifferentiableAt ℂ zetaCarlson s := by
  have h1 : -s ≠ 1 := fun h => hs (by rw [← neg_neg s, h])
  have hz : DifferentiableAt ℂ (fun s : ℂ => riemannZeta (-s)) s :=
    (differentiableAt_riemannZeta h1).comp s differentiableAt_id.neg
  have hg : DifferentiableAt ℂ (fun s : ℂ => (Gamma (1 + s))⁻¹) s :=
    (differentiable_one_div_Gamma (1 + s)).comp s ((differentiableAt_const _).add differentiableAt_id)
  exact hz.mul hg

end QOU.Transcendental.Zeta.CarlsonReduction
