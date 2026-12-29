import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.TendstoSiteWeightTraceAll

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 7 of 8: `tendsto_massClass_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 tendsto_massClass_all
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

/-- **Trace = limit of multiplicative integrals, every coupling.** `tendsto_massClass` without
the hypothesis that `q = e^{2πiκ}` is not a root of unity: for every complex `κ` and the Jones
weights `w = (1, q²)`, the mass of the class of the braid of a signed word `ℓ` is the limit of
the framing-corrected site-weighted traces of the `N`-step multiplicative integrals of the
Hecke-normalised KZ connection along `ℓ`. -/
theorem tendsto_massClass_all
    (w : Fin 2 → ℂ) (wi : ℂ) (hw : (1 + qC κ ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = qC κ ^ 2) (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N =>
        ((strandFactor (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) hw ^ (m + 1) : ℂˣ) : ℂ)
        * ((writheFactor (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ))
            ^ braidWritheZ (artinWord ℓ) : ℂˣ) : ℂ)
        * (wi ^ (m + 1) * (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            scaledMultInt c κ N ℓ).trace))
      atTop
      (𝓝 (massClass (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, artinWord ℓ⟩))) := by
  rw [QOU.Mass.KohnoWeightedClass.massClass_kz_all c κ w wi hw h0 h1, ← heckeWord_eq]
  simp only [QOU.Mass.KohnoWeighted.kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe,
    AlgHom.coe_coe]
  erw [QOU.Mass.KohnoWeighted.trace_toEnd_mul]
  refine tendsto_const_nhds.mul (tendsto_const_nhds.mul ?_)
  exact ((continuous_trace_mul _).tendsto _).comp (tendsto_scaledMultInt c κ ℓ)

end MassClassAll

end QOU.Mass.BridgeAMultiplicativeIntegral
