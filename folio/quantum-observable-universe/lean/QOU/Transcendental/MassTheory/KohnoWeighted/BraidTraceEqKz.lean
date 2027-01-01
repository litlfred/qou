import QOU.Transcendental.MassTheory.KohnoWeighted.SiteWeightTraceKzEqJimbo
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 7 of 7: `braidTrace_eq_kz`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 braidTrace_eq_kz
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


open QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.BraidGroup in
/-- **The mass identity on the KZ side.** The normalised Markov trace of a braid `β`
(`braidTrace`, the left side of `MassTraceMarkov.braidTrace_wordBraid`) is the site-weighted
trace of the continuous KZ holonomy representation on `β`'s image in `H_{m+1}(q)`:
`tr_M(β) = wi^{m+1} · Tr(K^{⊗(m+1)} · KZ(x_β))`. -/
theorem braidTrace_eq_kz (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (β : BraidGroupN m) :
    braidTrace (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ)) w wi β =
      wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
        kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
          ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm β :
            (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)))) := by
  rw [siteWeight_trace_kz_eq_jimbo c κ hκ]
  simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  erw [← map_mul]; rw [trace_toEnd, jimboRep_eq_jimbo, JimboActionKernel.jimbo_apply,
    AlgEquiv.apply_symm_apply, braidTrace, QOU.IwahoriHecke.MarkovNormalized.markovTr,
    QOU.IwahoriHecke.QuantumTrace.qTrace]


end Main
end QOU.Mass.KohnoWeighted
