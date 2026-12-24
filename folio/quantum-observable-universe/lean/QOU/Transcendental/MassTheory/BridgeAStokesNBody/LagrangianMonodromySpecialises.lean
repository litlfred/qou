import QOU.Transcendental.MassTheory.BridgeAStokesNBody.LagrangianMonodromyConjJimbo

/-!
# `BridgeAStokesNBody`, step 13 of 15: `lagrangian_monodromy_specialises`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 lagrangian_monodromy_specialises
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section Bridge
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ} {S : Type*} [CommRing S] [Nontrivial S] [Algebra ℂ S]
  [MulSemiringAction (BraidGroup m) S] {ι : Type*} {D : ι → Derivation ℤ S S}
variable {α β : ℂ}

omit [Nontrivial S] in
/-- The Lagrangian form of `nbody_monodromy_specialises`: under `StokesToBraiding`, the
Jimbo-normalised Lagrangian monodromy is conjugate to the specialisation of the
`ℤ[q, q⁻¹]` family. -/
theorem lagrangian_monodromy_specialises (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2)))
    {ωL : ι → Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S}
    (FL : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ωL)
    (hS : StokesToBraiding FL (nbodyForm (pairResid permRep α β))) :
    ∃ W : (Mat m)ˣ, ∀ j : Fin m,
      (W : Mat m) * jimboNormalised α β (FL.M (σ j)) =
        (strandBraid (LaurentPolynomial.T 1 : LaurentPolynomial ℤ)
          (LaurentPolynomial.T (-1)) j).map (specialise β) * (W : Mat m) := by
  obtain ⟨W, hW⟩ := lagrangian_monodromy_conj_jimbo hβ hκ FL hS
  exact ⟨W, fun j => by rw [specialise_strandBraid]; exact hW j⟩

end Bridge
end QOU.Mass.BridgeAStokes
