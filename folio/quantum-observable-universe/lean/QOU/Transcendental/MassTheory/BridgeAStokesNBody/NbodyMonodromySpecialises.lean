import QOU.Transcendental.MassTheory.BridgeAStokesNBody.SpecialiseStrandBraid

/-!
# `BridgeAStokesNBody`, step 10 of 15: `nbody_monodromy_specialises`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbody_monodromy_specialises
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section Jimbo
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ} {α β : ℂ}

/-- **The bridge for a Laurent-family `HeckeMonodromy` instance.** At every generic `β`, one
invertible `W` conjugates the Jimbo-normalised `n`-body monodromy, on every generator, to the
specialisation at `q = e^{iπβ}` of the single family `Ř_{j,j+1}(q, q⁻¹)` over `ℤ[q, q⁻¹]`.
The family carries the Hecke relations; the substrate enters only through this statement. -/
theorem nbody_monodromy_specialises (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2))) (U : Fin m → ℝ → Mat m)
    (hU : ∀ j, IsTransport (nbodyForm (pairResid permRep α β)) (genPath j) (genPath' j) (U j)) :
    ∃ W : (Mat m)ˣ, ∀ j : Fin m,
      (W : Mat m) * jimboNormalised α β (genMonodromy permRep (U j) j) =
        (strandBraid (LaurentPolynomial.T 1 : LaurentPolynomial ℤ)
          (LaurentPolynomial.T (-1)) j).map (specialise β) * (W : Mat m) := by
  obtain ⟨W, hW⟩ := nbody_monodromy_conj_jimbo hβ hκ U hU
  exact ⟨W, fun j => by rw [specialise_strandBraid]; exact hW j⟩

end Jimbo

end QOU.Mass.BridgeAStokes
