import QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings.TendstoMassClassAll

set_option autoImplicit false

/-!
# `KohnoWeightedAllCouplings`, step 8 of 8: `exists_tendsto_massClass_all`

Split so that each module carries one archimedean step (owner card 2026-12-11, "Core moves,
then split per precedent"). The overview is in the root file
`QOU.Transcendental.MassTheory.KohnoWeightedAllCouplings`, which holds step 1.

Archimedean step: T3 exists_tendsto_massClass_all
-/

noncomputable section

namespace QOU.Mass.BridgeAMultiplicativeIntegral

open Filter Topology Set
open _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly QOU.SchurWeyl Complex
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.JonesNormalisation QOU.Torsion.MassTraceMarkovClass

section MassClassAll

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} (c κ : ℂ)

/-- Every braid on `m + 1` strands is covered, at every coupling: its class mass is such a limit
along some signed word representing it. -/
theorem exists_tendsto_massClass_all
    (w : Fin 2 → ℂ) (wi : ℂ) (hw : (1 + qC κ ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = qC κ ^ 2) (β : BraidGroupN m) :
    ∃ ℓ : List (Fin m × Bool), artinWord ℓ = β ∧ Tendsto (fun N =>
        ((strandFactor (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) hw ^ (m + 1) : ℂˣ) : ℂ)
        * ((writheFactor (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ))
            ^ braidWritheZ β : ℂˣ) : ℂ)
        * (wi ^ (m + 1) * (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            scaledMultInt c κ N ℓ).trace))
      atTop
      (𝓝 (massClass (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, β⟩))) := by
  obtain ⟨ℓ, rfl⟩ := exists_artinWord β
  exact ⟨ℓ, rfl, tendsto_massClass_all c κ w wi hw h0 h1 ℓ⟩

end MassClassAll

end QOU.Mass.BridgeAMultiplicativeIntegral
