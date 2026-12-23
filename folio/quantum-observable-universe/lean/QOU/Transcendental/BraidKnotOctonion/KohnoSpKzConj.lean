import BraidKnotOctonion.BMWWeightMap
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorConjugacy

/-!
# Kohno's theorem for `sp(N)`

For `κ` near `0`, on `n + 2` strands and for every even `N`, the KZ monodromy with residues
`½(P_ab - K_ab)` on `(ℂ^N)^{⊗(n+2)}` is conjugate to the action of the `R`-matrix `Ř` of `sp(N)`
with `q = e^{πiκ}`, by an operator `U_κ` that is analytic at `κ = 0`. No statement
about the monodromy is assumed.

Archimedean step: T3 `sp_kz_conj`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Topology QOU.MathlibExt.Braid RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- **The KZ monodromy of `sp(N)` is conjugate to its `R`-matrix representation**, `N` even. -/
theorem sp_kz_conj {N : ℕ} (hN : Even N) (n : ℕ) : ∃ U : ℂ → Op N n, AnalyticAt ℂ U 0 ∧
    ∀ᶠ κ in 𝓝 (0 : ℂ), IsUnit (U κ) ∧ ∀ j : Fin (n + 1),
      opA N n (strand (rMat (sPar κ ^ 2 : ℂˣ).1 ((sPar κ ^ 2)⁻¹ : ℂˣ).1 (spWeight (sPar κ))) n j) *
        U κ = U κ * (kzVec (sp_isVectorFamily ℂ hN) n κ (σ j) : Op N n) := by
  obtain ⟨U, hUa, key⟩ := eventually_conj_kzFam (sp_isVectorFamily ℂ hN)
    (sp_isVectorFamily ℝ hN) (spWeight_map (algebraMap ℝ ℂ)) n
  refine ⟨U, hUa, key.mono fun κ ⟨hu, hU⟩ => ⟨hu, fun j => ?_⟩⟩
  have h := hU (FreeAlgebra.ι ℂ (Sum.inl j))
  rwa [vecRep_t, kzFam, FreeAlgebra.lift_ι_apply] at h

end QOU.KohnoBCD.BMWTensor
