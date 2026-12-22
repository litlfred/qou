import QOU.Transcendental.MassTheory.KohnoWeighted.WeightedTraceKzEqJimbo
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 6 of 7: `siteWeight_trace_kz_eq_jimbo`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 siteWeight_trace_kz_eq_jimbo
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


/-! ## Matching the mass identity of `MassTraceMarkov` -/

/-- **The site-weighted trace of the KZ holonomy is that of Jimbo's R-matrix action.** -/
theorem siteWeight_trace_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * kzEnd m c κ x) =
      LinearMap.trace ℂ _
        (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [siteWeight_eq_diag_cnt (N := m + 1)]
  exact weighted_trace_kz_eq_jimbo c κ hκ (fun k => w 0 ^ (m + 1 - k) * w 1 ^ k) x


end Main
end QOU.Mass.KohnoWeighted
