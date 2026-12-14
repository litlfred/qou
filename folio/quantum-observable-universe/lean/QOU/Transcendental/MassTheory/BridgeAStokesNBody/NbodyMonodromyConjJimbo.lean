import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyGeneratorMonodromy

/-!
# `BridgeAStokesNBody`, step 7 of 15: `nbody_monodromy_conj_jimbo`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 nbody_monodromy_conj_jimbo
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set

/-! ## `V = ℂ²`: conjugacy to Jimbo and the Hecke quadratic -/

section Jimbo

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} {α β : ℂ}

/-- Shorthand for `End(V^{⊗(m+1)})`, `V = ℂ²`. -/
abbrev Mat (m : ℕ) := Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ

/-- The Jimbo-normalised generator: the scalar `e^{2πiκc}` times the generator monodromy, at
`κ = β/2`, `c = −α/β`. -/
noncomputable def jimboNormalised (α β : ℂ) (G : Mat m) : Mat m :=
  Complex.exp (2 * (β / 2) * (Real.pi * I) * (-α / β)) • G

/-- **The `n`-body monodromy is conjugate to Jimbo's braiding.** No `hL`: the monodromy is
computed from the connection, and Drinfeld–Kohno (`kz_conj_jimbo_complex_σ`) supplies `W`. -/
theorem nbody_monodromy_conj_jimbo (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2))) (U : Fin m → ℝ → Mat m)
    (hU : ∀ j, IsTransport (nbodyForm (pairResid permRep α β)) (genPath j) (genPath' j) (U j)) :
    ∃ W : (Mat m)ˣ, ∀ j : Fin m,
      (W : Mat m) * jimboNormalised α β (genMonodromy permRep (U j) j) =
        strandBraid (qC (β / 2)) (qC (β / 2))⁻¹ j * (W : Mat m) := by
  obtain ⟨W, hW⟩ := kz_conj_jimbo_complex_σ (m := m) (-α / β) (β / 2) hκ
  refine ⟨W, fun j => ?_⟩
  have h := nbody_generator_monodromy (A := Mat m) permRep hβ j (hU j)
  unfold jimboNormalised
  rw [h]
  exact hW j

end Jimbo
end QOU.Mass.BridgeAStokes
