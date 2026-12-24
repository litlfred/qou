import QOU.Transcendental.MassTheory.BridgeAStokesNBody.LagrangianMonodromyEqKz

/-!
# `BridgeAStokesNBody`, step 12 of 15: `lagrangian_monodromy_conj_jimbo`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 lagrangian_monodromy_conj_jimbo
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
/-- **`hL`, derived (in its correct, conjugacy form).** Under P1–P3 and `StokesToBraiding`, one
invertible `W` conjugates every Jimbo-normalised Lagrangian generator to `Ř_{j,j+1}(q)`. -/
theorem lagrangian_monodromy_conj_jimbo (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2)))
    {ωL : ι → Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S}
    (FL : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ωL)
    (hS : StokesToBraiding FL (nbodyForm (pairResid permRep α β))) :
    ∃ W : (Mat m)ˣ, ∀ j : Fin m,
      (W : Mat m) * jimboNormalised α β (FL.M (σ j)) =
        strandBraid (qC (β / 2)) (qC (β / 2))⁻¹ j * (W : Mat m) := by
  obtain ⟨W, hW⟩ := kz_conj_jimbo_complex_σ (m := m) (-α / β) (β / 2) hκ
  refine ⟨W, fun j => ?_⟩
  unfold jimboNormalised
  rw [lagrangian_monodromy_eq_kz hβ FL hS j]
  exact hW j

end Bridge
end QOU.Mass.BridgeAStokes
