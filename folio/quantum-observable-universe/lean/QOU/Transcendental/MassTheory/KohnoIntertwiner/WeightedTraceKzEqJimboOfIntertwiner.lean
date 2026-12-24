import QOU.Transcendental.MassTheory.KohnoIntertwiner
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoWeighted.BraidTraceEqKz
import QOU.Core.KohnoIntertwiner

/-!
# `KohnoIntertwiner`, step 2 of 4: `weighted_trace_kz_eq_jimbo_of_intertwiner`

Split from `QOU.Transcendental.MassTheory.KohnoIntertwiner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weighted_trace_kz_eq_jimbo_of_intertwiner
-/


namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.RMatrix QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor
open QOU.MathlibExt.Braid

section Main

variable {m : ℕ}


/-- `weighted_trace_kz_eq_jimbo` recovered by conjugation with the single intertwiner. -/
theorem weighted_trace_kz_eq_jimbo_of_intertwiner (c κ : ℂ)
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) (f : ℕ → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (wdiag f * kzEnd m c κ x) =
      LinearMap.trace ℂ _ (wdiag f * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  obtain ⟨U, hW, hU⟩ := kz_jimbo_intertwiner c κ hκ
  exact weighted_trace_eq_of_intertwiner U hW (hU x) f


end Main
end QOU.Mass.KohnoIntertwiner
