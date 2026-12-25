import QOU.Transcendental.MassTheory.KohnoIntertwiner.WeightedTraceKzEqJimboOfIntertwiner
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoWeighted.BraidTraceEqKz
import QOU.Core.KohnoIntertwiner

/-!
# `KohnoIntertwiner`, step 3 of 4: `siteWeight_trace_kz_eq_jimbo_of_intertwiner`

Split from `QOU.Transcendental.MassTheory.KohnoIntertwiner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 siteWeight_trace_kz_eq_jimbo_of_intertwiner
-/


namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.RMatrix QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor
open QOU.MathlibExt.Braid

section Main

variable {m : ℕ}


/-- The site-weighted trace identity, by conjugation with the single intertwiner. -/
theorem siteWeight_trace_kz_eq_jimbo_of_intertwiner (c κ : ℂ)
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) (w : Fin 2 → ℂ)
    (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * kzEnd m c κ x) =
      LinearMap.trace ℂ _
        (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [siteWeight_eq_diag_cnt (N := m + 1)]
  exact weighted_trace_kz_eq_jimbo_of_intertwiner c κ hκ (fun k => w 0 ^ (m + 1 - k) * w 1 ^ k) x


end Main
end QOU.Mass.KohnoIntertwiner
