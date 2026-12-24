import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower.MemTanSpan

/-!
# ext mem tanSpan

One step of `ClosedTower.lean`.

Archimedean step: T3 `ext_mem_tanSpan`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

variable (B : Braiding V)

theorem ext_mem_tanSpan {n : ℕ} {X : Alg B.toData n} (hX : X ∈ tanSpan B n) : ext n X ∈ tanSpan B (n + 1) := by
  obtain ⟨Y, hY, rfl⟩ := hX
  obtain ⟨Y₁, h1, Y₂, h2, rfl⟩ := Submodule.mem_span_real.1 hY
  have key : ∀ Y ∈ tangentSpace (Cl B n), extR n Y ∈ tangentSpace (Cl B (n + 1)) := fun Y hY =>
    map_mem_tangentSpace ((extR n).toAlgHom.toLinearMap.restrictScalars ℝ) (map_one (extR n))
      (norm_extR_le B n) (fun g hg => ⟨extU B n g, extU_mem_Cl B hg, rfl⟩) hY
  refine ⟨extR n (Y₁ + Complex.I • Y₂), ?_, rfl⟩
  rw [map_add, map_smul]
  exact Submodule.mem_span_real.2 ⟨_, key _ h1, _, key _ h2, rfl⟩

end QOU.PathTower
