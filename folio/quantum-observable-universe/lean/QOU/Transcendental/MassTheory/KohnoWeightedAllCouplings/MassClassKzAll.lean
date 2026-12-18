import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.BraidTraceEqKzAll
import QOU.Transcendental.MassTheory.KohnoWeightedClass

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 5 of 8: `massClass_kz_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 massClass_kz_all
-/

namespace QOU.Mass.KohnoWeightedClass

open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.TensorEmbed
open QOU.Mass.KohnoWeighted QOU.Torsion.MassTraceMarkovClass QOU.IwahoriHecke.Balanced
open QOU.Mass.KohnoAssembly QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor

/-- **The mass identity on braid classes, KZ form, every coupling.** `massClass_kz` without the
hypothesis that `q = e^{2πiκ}` is not a root of unity: at every complex coupling `κ`, the mass
of the class of a braid `β` is the framing-corrected site-weighted trace of the KZ holonomy
representation of any representative. -/
theorem massClass_kz_all (c κ : ℂ)
    (w : Fin 2 → ℂ) (wi : ℂ) (hw : (1 + qC κ ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = qC κ ^ 2) {m : ℕ} (β : BraidGroupN m) :
    massClass (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, β⟩)
      = ((strandFactor (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) hw ^ (m + 1) : ℂˣ) : ℂ)
        * ((writheFactor (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ))
            ^ braidWritheZ β : ℂˣ) : ℂ)
        * (wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
            kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ)
              (qC_ne_zero κ) m).symm
              ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ))
                coxA_symm β : (BalancedHecke (coxA m) (qC κ))ˣ) :
                BalancedHecke (coxA m) (qC κ))))) := by
  rw [massClass_classOf, jonesFn, braidTrace_eq_kz_all c κ w wi β]

end QOU.Mass.KohnoWeightedClass
