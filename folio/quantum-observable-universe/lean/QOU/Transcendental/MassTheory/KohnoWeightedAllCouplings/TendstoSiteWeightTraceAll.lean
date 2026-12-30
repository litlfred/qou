import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.MassClassKzAll
import QOU.Transcendental.MassTheory.BridgeAMultiplicativeIntegral

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 6 of 8: `tendsto_siteWeight_trace_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 tendsto_siteWeight_trace_all
-/

noncomputable section

namespace QOU.Mass.BridgeAMultiplicativeIntegral

open Filter Topology Set
open _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly QOU.SchurWeyl Complex
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.JonesNormalisation QOU.Torsion.MassTraceMarkovClass

section MassClassAll

variable {m : ℕ} (c κ : ℂ)

/-- **Bridge A at every coupling, site-weighted form.** `tendsto_siteWeight_trace` without the
hypothesis that `q = e^{2πiκ}` is not a root of unity: for every complex `κ`, every site weight
`w` and every signed braid word `ℓ`, the site-weighted trace of Jimbo's R-matrix action on the
Hecke word of `ℓ` is the limit of the site-weighted traces of the `N`-step multiplicative
integrals of the Hecke-normalised KZ connection along `ℓ`. -/
theorem tendsto_siteWeight_trace_all (w : Fin 2 → ℂ) (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N => (QOU.IwahoriHecke.QuantumTrace.siteWeight w * scaledMultInt c κ N ℓ).trace)
      atTop (𝓝 ((QOU.IwahoriHecke.QuantumTrace.siteWeight w *
        jimboRep (qC κ) (qC_ne_zero κ) m (heckeWord κ ℓ)).trace)) := by
  have h := QOU.Mass.KohnoWeighted.siteWeight_trace_kz_eq_jimbo_all c κ w (heckeWord κ ℓ)
  simp only [QOU.Mass.KohnoWeighted.kzEnd, QOU.Mass.KohnoWeighted.jimboEnd, AlgHom.comp_apply,
    AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] at h
  erw [QOU.Mass.KohnoWeighted.trace_toEnd_mul, QOU.Mass.KohnoWeighted.trace_toEnd_mul] at h
  rw [← h]
  exact ((continuous_trace_mul _).tendsto _).comp (tendsto_scaledMultInt c κ ℓ)

end MassClassAll

end QOU.Mass.BridgeAMultiplicativeIntegral
