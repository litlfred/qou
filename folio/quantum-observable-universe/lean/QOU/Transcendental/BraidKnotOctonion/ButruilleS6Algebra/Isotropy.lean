import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Rep

/-!
# The tangent space and the isotropy algebra of the sphere

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.le_finrank_isotropy`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open MathlibExt.CrossSeven Module

/-- The element of the Lie algebra with given coordinates. -/
noncomputable def lieElt (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) : lieG2 :=
  ⟨LinearMap.toContinuousLinearMap (G2.infG2 v s), G2.isInfSym_infG2 v s⟩

theorem lieElt_apply (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) :
    (lieElt v s : End7) x = G2.infG2 v s x := rfl

/-- **The isotropy algebra of the sphere has dimension at least eight.** -/
theorem le_finrank_isotropy (S : Submodule ℝ lieG2) (hS : ∀ a, a ∈ S ↔ (a : End7) e1 = 0) :
    8 ≤ finrank ℝ S := by
  let f : (Fin 8 → ℝ) →ₗ[ℝ] S :=
    { toFun := fun s => ⟨lieElt 0 s, (hS _).mpr (by
        rw [lieElt_apply]
        ext i
        fin_cases i <;> simp [G2.infG2, e1])⟩
      map_add' := fun s t => Subtype.ext (Subtype.ext (ContinuousLinearMap.ext fun x => by
        change G2.infG2 0 (s + t) x = G2.infG2 0 s x + G2.infG2 0 t x
        ext i
        fin_cases i <;> simp [G2.infG2] <;> ring))
      map_smul' := fun c s => Subtype.ext (Subtype.ext (ContinuousLinearMap.ext fun x => by
        change G2.infG2 0 (c • s) x = c • G2.infG2 0 s x
        ext i
        fin_cases i <;> simp [G2.infG2] <;> ring)) }
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).mpr fun s h =>
    G2.infG2_injective fun x =>
      DFunLike.congr_fun (congrArg (fun a : S => ((a : lieG2) : End7)) h) x
  have := LinearMap.finrank_le_finrank_of_injective hf
  rwa [finrank_fin_fun] at this

end QOU.Eightfold.ButruilleNK.S6
