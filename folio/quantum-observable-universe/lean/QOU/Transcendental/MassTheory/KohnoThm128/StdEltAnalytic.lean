import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.HeckeIntertwiner
import BraidKnotOctonion.SiteReversal

/-!
# A family analytic on the generators is analytic on the basis

A step of `KohnoTypeAAll`, which has the overview.

Archimedean step: T2 analyticAt_stdElt
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Complex Set Filter Topology
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.SiteReversal
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeIntertwiner
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly (qC qC_ne_zero qC_zero)

variable {d : ℕ}

/-- If the images of the `T_j` are analytic in `κ`, so are the images of the `T_w`. -/
theorem analyticAt_stdElt {N : ℕ} (ρ : ∀ κ : ℂ, Hecke ℂ (qC κ) (qC κ)⁻¹ N →ₐ[ℂ] MatN d N)
    (κ₀ : ℂ)
    (h : ∀ j, AnalyticAt ℂ (fun κ => ρ κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ N j)) κ₀)
    (w : Equiv.Perm (Fin (N + 1))) : AnalyticAt ℂ (fun κ => ρ κ (stdElt N w)) κ₀ := by
  simp only [stdElt_eq_prod_word, map_list_prod, List.map_map]
  induction stdWord N w with
  | nil => simpa using analyticAt_const
  | cons j l ih =>
    simp only [List.map_cons, List.prod_cons]
    exact (h j).mul ih

end QOU.Mass.KohnoThm128
