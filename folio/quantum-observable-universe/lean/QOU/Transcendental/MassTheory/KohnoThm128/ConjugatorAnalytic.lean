import QOU.Transcendental.MassTheory.KohnoThm128.Conjugator
import QOU.Transcendental.MassTheory.KohnoThm128.StrandBraidAnalytic
import QOU.Transcendental.MassTheory.KohnoThm128.StdEltAnalytic
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling

/-!
# The conjugator is analytic in the coupling

A step of `KohnoTypeAAll`, which has the overview.

Archimedean step: T2 analyticAt_conjugator
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Complex Set Filter Topology
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.SiteReversal
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeIntertwiner
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly (qC qC_ne_zero qC_zero)

variable {d : ℕ}

/-- The conjugator is entire in `κ`. -/
theorem analyticAt_conjugator (d N : ℕ) (κ₀ : ℂ) : AnalyticAt ℂ (conjugator d N) κ₀ := by
  refine analyticAt_const.mul (Finset.analyticAt_fun_sum _ fun w _ => ?_)
  refine (analyticAt_stdElt _ κ₀ (fun j => ?_) w).mul (analyticAt_stdElt _ κ₀ (fun j => ?_) w⁻¹)
  · simp only [jimboRepN_σ]
    exact analyticAt_strandBraid N j κ₀
  · simp only [kzHeckeN_σ]
    have he : AnalyticAt ℂ (fun κ : ℂ => Complex.exp (2 * κ * (Real.pi * I) * (1 / (d : ℂ))))
        κ₀ := by
      fun_prop
    exact he.smul ((differentiable_kzBraidRep_σ _ _ j).analyticAt κ₀)

end QOU.Mass.KohnoThm128
