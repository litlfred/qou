import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.HeckeIntertwiner
import BraidKnotOctonion.SiteReversal

/-!
# Jimbo's operators are analytic in the coupling

A step of `KohnoTypeAAll`, which has the overview.

Archimedean step: T2 analyticAt_strandBraid
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Complex Set Filter Topology
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.SiteReversal
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeIntertwiner
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly (qC qC_ne_zero qC_zero)

variable {d : ℕ}

/-- Jimbo's operators are analytic in the coupling. -/
theorem analyticAt_strandBraid (N : ℕ) (j : Fin N) (κ₀ : ℂ) :
    AnalyticAt ℂ (fun κ => (strandBraid (d := d) (qC κ) (qC κ)⁻¹ j : MatN d N)) κ₀ := by
  have hq : AnalyticAt ℂ qC κ₀ := by unfold qC; fun_prop
  simp_rw [strandBraid_affine j (qC _)]
  exact (analyticAt_const.add (hq.smul analyticAt_const)).add
    ((hq.inv (qC_ne_zero κ₀)).smul analyticAt_const)

end QOU.Mass.KohnoThm128
