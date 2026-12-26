import QOU.Transcendental.MassTheory.KohnoIntertwiner.SiteWeightTraceKzEqJimboOfIntertwiner
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoWeighted.BraidTraceEqKz
import QOU.Core.KohnoIntertwiner

/-!
# `KohnoIntertwiner`, step 4 of 4: `braidTrace_eq_kz_of_intertwiner`

Split from `QOU.Transcendental.MassTheory.KohnoIntertwiner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 braidTrace_eq_kz_of_intertwiner
-/


namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.RMatrix QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor
open QOU.MathlibExt.Braid

section Main

variable {m : ℕ}


open QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.BraidGroup in
/-- **The KZ-side mass identity as a corollary of the intertwiner**: same statement as
`KohnoWeighted.braidTrace_eq_kz`, obtained from conjugation by the weight-preserving `U` of
`kz_jimbo_intertwiner` rather than from per-weight-space trace equalities. -/
theorem braidTrace_eq_kz_of_intertwiner (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (β : BraidGroupN m) :
    braidTrace (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ)) w wi β =
      wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
        kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
          ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm β :
            (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)))) := by
  rw [siteWeight_trace_kz_eq_jimbo_of_intertwiner c κ hκ]
  simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  erw [← map_mul]; rw [trace_toEnd, jimboRep_eq_jimbo, JimboActionKernel.jimbo_apply,
    AlgEquiv.apply_symm_apply, braidTrace, QOU.IwahoriHecke.MarkovNormalized.markovTr,
    QOU.IwahoriHecke.QuantumTrace.qTrace]


end Main
end QOU.Mass.KohnoIntertwiner
