import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyMonodromySpecialises

/-!
# `BridgeAStokesNBody`, step 11 of 15: `lagrangian_monodromy_eq_kz`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 lagrangian_monodromy_eq_kz
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set

/-! ## Bridge A with the Stokes step named -/

section Bridge

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} {S : Type*} [CommRing S] [Nontrivial S] [Algebra ℂ S]
  [MulSemiringAction (BraidGroup m) S] {ι : Type*} {D : ι → Derivation ℤ S S}

/-- **Named assumption: Stokes → braiding.** The monodromy of a fundamental solution `F` on the
Artin generator `σ_j` is `ρ(s_j)` times the transport of the connection form `Ω` on `Conf_{m+1}`
along the half-turn `γ_j`. For the Lagrangian, `Ω` is the `n`-body form of `𝒟_∇` (P1–P3), and
this is the non-abelian Stokes step. It is a hypothesis, not a theorem. -/
def StokesToBraiding {ω : ι → Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S}
    (F : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ω)
    (Ω : (Fin (m + 1) → ℂ) → (Fin (m + 1) → ℂ) →L[ℝ] Mat m) : Prop :=
  ∀ j : Fin m, ∃ U : ℝ → Mat m, IsTransport Ω (genPath j) (genPath' j) U ∧
    F.M (σ j) = genMonodromy permRep U j

variable {α β : ℂ}

omit [Nontrivial S] in
/-- Under `StokesToBraiding`, the Lagrangian monodromy on `σ_j` is the KZ holonomy. -/
theorem lagrangian_monodromy_eq_kz (hβ : β ≠ 0)
    {ωL : ι → Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) S}
    (FL : FundamentalSolution (Γ := BraidGroup m) (K := ℂ) D ωL)
    (hS : StokesToBraiding FL (nbodyForm (pairResid permRep α β))) (j : Fin m) :
    FL.M (σ j) = ((kzBraidRep permRep (β / 2) (-α / β) (σ j) : (Mat m)ˣ) : Mat m) := by
  obtain ⟨U, hU, hM⟩ := hS j
  have h := nbody_generator_monodromy (A := Mat m) permRep hβ j hU
  rw [hM, h]

end Bridge
end QOU.Mass.BridgeAStokes
