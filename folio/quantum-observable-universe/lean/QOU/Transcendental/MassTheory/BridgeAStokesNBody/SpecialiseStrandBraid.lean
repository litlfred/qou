import QOU.Transcendental.MassTheory.BridgeAStokesNBody.NbodyMonodromyHecke

/-!
# `BridgeAStokesNBody`, step 9 of 15: `specialise_strandBraid`

Split from `QOU.Transcendental.MassTheory.BridgeAStokesNBody` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeAStokesNBody.lean`.

Archimedean step: T1 specialise_strandBraid
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set
section Jimbo
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ} {α β : ℂ}

/-- `q = e^{iπβ}` as a unit of `ℂ`. -/
noncomputable def qUnit (β : ℂ) : ℂˣ := Units.mk0 (qC (β / 2)) (qC_ne_zero (β / 2))

/-- Specialisation `ℤ[q, q⁻¹] → ℂ`, `q ↦ e^{iπβ}`. -/
noncomputable def specialise (β : ℂ) : LaurentPolynomial ℤ →+* ℂ :=
  LaurentPolynomial.eval₂ (Int.castRingHom ℂ) (qUnit β)

/-- The Laurent-ring Jimbo generator `Ř_{j,j+1}(q, q⁻¹)` over `ℤ[q, q⁻¹]`, specialised at
`q = e^{iπβ}`, is the Jimbo generator at that `q`. -/
theorem specialise_strandBraid (β : ℂ) (j : Fin m) :
    (strandBraid (LaurentPolynomial.T 1 : LaurentPolynomial ℤ) (LaurentPolynomial.T (-1)) j).map
        (specialise β) = strandBraid (qC (β / 2)) (qC (β / 2))⁻¹ j := by
  rw [strandBraid_map]
  congr 1
  · simp [specialise, LaurentPolynomial.eval₂_T, qUnit]
  · simp [specialise, LaurentPolynomial.eval₂_T, qUnit]

end Jimbo
end QOU.Mass.BridgeAStokes
