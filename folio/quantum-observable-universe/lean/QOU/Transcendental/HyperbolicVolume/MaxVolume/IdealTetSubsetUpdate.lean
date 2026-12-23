import QOU.Transcendental.HyperbolicVolume.MaxVolume.AbsBlochDEqIff

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `idealTet_subset_update`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `idealTet_subset_update`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-! ### Every ideal tetrahedron, degenerate ones included -/

/-- A repeated vertex can be moved anywhere: the cone only grows. -/
theorem idealTet_subset_update (v : Fin 4 → Option ℂ) {i j : Fin 4} (hij : i ≠ j)
    (h : v i = v j) (x : Option ℂ) : idealTet v ⊆ idealTet (Function.update v j x) := by
  rintro p ⟨μ, hμ, hp⟩
  refine ⟨fun k => if k = j then 0 else if k = i then μ i + μ j else μ k, ?_, ?_⟩
  · intro k; dsimp only; split_ifs
    · exact le_refl _
    · exact add_nonneg (hμ i) (hμ j)
    · exact hμ k
  · have hterm : ∀ k, (if k = j then 0 else if k = i then μ i + μ j else μ k) •
          liftB (Function.update v j x k)
        = μ k • liftB (v k) + ((if k = i then μ j • liftB (v j) else 0)
            - (if k = j then μ j • liftB (v j) else 0)) := by
      intro k
      by_cases hkj : k = j
      · subst hkj; simp [hij.symm]
      · by_cases hki : k = i
        · subst hki; simp [hkj, add_smul, h]
        · simp [hkj, hki]
    rw [hp, Finset.sum_congr rfl (fun k _ => hterm k), Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
    simp

end QOU.HyperbolicVolume
