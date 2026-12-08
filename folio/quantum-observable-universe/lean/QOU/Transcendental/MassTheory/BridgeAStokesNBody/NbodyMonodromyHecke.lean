import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyMonodromyConjJimbo

/-!
# `BridgeAStokesNBody`, step 8 of 15: `nbody_monodromy_hecke`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbody_monodromy_hecke
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section Jimbo
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ} {α β : ℂ}

/-- **The Hecke quadratic for the `n`-body monodromy**, `B² = (q − q⁻¹)B + 1`, `q = e^{iπβ}`. -/
theorem nbody_monodromy_hecke (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2))) (U : Fin m → ℝ → Mat m)
    (hU : ∀ j, IsTransport (nbodyForm (pairResid permRep α β)) (genPath j) (genPath' j) (U j))
    (j : Fin m) :
    jimboNormalised α β (genMonodromy permRep (U j) j) *
        jimboNormalised α β (genMonodromy permRep (U j) j) =
      (qC (β / 2) - (qC (β / 2))⁻¹) • jimboNormalised α β (genMonodromy permRep (U j) j) +
        (1 : ℂ) • (1 : Mat m) := by
  obtain ⟨W, hW⟩ := nbody_monodromy_conj_jimbo hβ hκ U hU
  have hq := strandBraid_quad (m := m) (mul_inv_cancel₀ (qC_ne_zero (β / 2))) j
  rw [mul_inv_cancel₀ (qC_ne_zero (β / 2))] at hq
  exact quad_of_conj W _ _ (hW j) hq

end Jimbo
end QOU.Mass.BridgeAStokes
