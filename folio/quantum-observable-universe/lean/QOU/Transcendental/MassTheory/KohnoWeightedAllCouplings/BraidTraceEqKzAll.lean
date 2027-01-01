import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.SiteWeightTraceKzEqJimboAll

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 4 of 8: `braidTrace_eq_kz_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 braidTrace_eq_kz_all
-/

namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section AllCouplings

variable {m : ℕ}

open QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.BraidGroup in
/-- **The mass identity on the KZ side, every coupling.** `braidTrace_eq_kz` without the
hypothesis that `q = e^{2πiκ}` is not a root of unity:
`tr_M(β) = wi^{m+1} · Tr(K^{⊗(m+1)} · KZ(x_β))` for every complex `κ`. -/
theorem braidTrace_eq_kz_all (c κ : ℂ) (w : Fin 2 → ℂ) (wi : ℂ) (β : BraidGroupN m) :
    braidTrace (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ)) w wi β =
      wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
        kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
          ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm β :
            (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)))) := by
  rw [siteWeight_trace_kz_eq_jimbo_all c κ]
  simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  erw [← map_mul]; rw [trace_toEnd, jimboRep_eq_jimbo, JimboActionKernel.jimbo_apply,
    AlgEquiv.apply_symm_apply, braidTrace, QOU.IwahoriHecke.MarkovNormalized.markovTr,
    QOU.IwahoriHecke.QuantumTrace.qTrace]

end AllCouplings

end QOU.Mass.KohnoWeighted
