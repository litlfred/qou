import QOU.Transcendental.MassTheory.BridgeAStokesNBody.LagrangianMonodromySpecialises

/-!
# `BridgeAStokesNBody`, step 14 of 15: `lagrangian_gauge_to_KZ_of_stokes`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 lagrangian_gauge_to_KZ_of_stokes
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

/-- **Bridge A, route B, without `hL`.** The Lagrangian connection is algebraically gauge
equivalent to KZ (same coupling and shift), given P1–P3, `StokesToBraiding`, Deligne full
faithfulness, and a KZ fundamental solution with the KZ holonomy. The intertwiner is `1`: the
two monodromies agree on the generators, hence everywhere. -/
theorem lagrangian_gauge_to_KZ_of_stokes (hβ : β ≠ 0)
    (hDK : ∀ j (z : ℂ), D j (algebraMap ℂ S z) = 0)
    (hΓK : ∀ (γ : BraidGroup m) (z : ℂ), γ • algebraMap ℂ S z = algebraMap ℂ S z)
    (R : Type*) [CommRing R] [Algebra R S] (hinj : Function.Injective (algebraMap R S))
    {ωKZ ωL : ι → Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S}
    (FKZ : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ωKZ)
    (FL : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ωL)
    (hKZ : ∀ j : Fin m,
      FKZ.M (σ j) = ((kzBraidRep permRep (β / 2) (-α / β) (σ j) : (Mat m)ˣ) : Mat m))
    (hS : StokesToBraiding FL (nbodyForm (pairResid permRep α β)))
    (hFF₁ : DeligneFullyFaithful D R (BraidGroup m) ωKZ ωL)
    (hFF₂ : DeligneFullyFaithful D R (BraidGroup m) ωL ωKZ) :
    ∃ g gInv : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R,
      g * gInv = 1 ∧ gInv * g = 1 ∧
      ∀ j, (g.map (algebraMap R S)).map (D j)
        = ωL j * g.map (algebraMap R S) - g.map (algebraMap R S) * ωKZ j := by
  have hinjK : Function.Injective (algebraMap ℂ S) := (algebraMap ℂ S).injective
  have hC : ∀ γ, FL.M γ * (1 : Mat m) = (1 : Mat m) * FKZ.M γ :=
    intertwine_of_closure hΓK hinjK FKZ FL _ closure_range_σ (by
      rintro _ ⟨j, rfl⟩
      rw [lagrangian_monodromy_eq_kz hβ FL hS j, hKZ j, Matrix.mul_one, Matrix.one_mul])
  exact gauge_of_conj_monodromy hDK hΓK R hinj FKZ FL (1 : Mat m) (1 : Mat m)
    (Matrix.mul_one 1) (Matrix.mul_one 1) hC hFF₁ hFF₂

end Bridge

end QOU.Mass.BridgeAStokes
