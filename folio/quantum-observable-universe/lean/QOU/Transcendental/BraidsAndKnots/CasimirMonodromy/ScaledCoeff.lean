import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import MathlibExt.GenericIntertwiner

/-!
# The coefficients of the monodromy, entry by entry

Let `D` be braided residues on `ℂ^ι`, and `s` a number. `scaledCoeff D s j` are the coefficients of the monodromy of `σ_j` for the coupling `s h`, and `resMono D j κ` is the
monodromy for the number `κ`.

* **`hasSum_scaled`**: for every number `κ`, each entry of the series at `h = κ` converges to the entry of the monodromy for the coupling `s κ`.

*Proof.* `hasSum_apply` for the linear functional that reads an entry. ∎

Archimedean step: T3 `hasSum_scaled`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws GenericSolution PowerSeries

section

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] (D : BraidedResidues m (Module.End ℂ (ι → ℂ))) (s : ℂ) (j : Fin m)

/-- The coefficient of `h^i` in the monodromy of `σ_j` for the coupling `s h`. -/
noncomputable def scaledCoeff (i : ℕ) : Module.End ℂ (ι → ℂ) := s ^ i • coeff i ((D.formalRep (σ j) : (PowerSeries (Module.End ℂ (ι → ℂ)))ˣ) : PowerSeries (Module.End ℂ (ι → ℂ)))

/-- The monodromy of `σ_j` for the coupling `κ`. -/
noncomputable def resMono (κ : ℂ) : Module.End ℂ (ι → ℂ) := D.monodromyRep κ (σ j)

/-- The Casimir residues of a module `ℂ^ι` of `𝔤𝔩_{m+1}`, with the Tits lifts. -/
noncomputable def casimirEnd {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) : BraidedResidues m (Module.End ℂ (ι → ℂ)) := casimirBraided hx

theorem hasSum_scaled (κ : ℂ) (a b : ι) : HasSum (fun i => ent (scaledCoeff D s j i) a b * κ ^ i) (ent (resMono D j (s * κ)) a b) := by
  let φ : Module.End ℂ (ι → ℂ) →ₗ[ℂ] ℂ :=
    { toFun := fun T => ent T a b
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  refine (hasSum_apply D (s * κ) j φ).congr_fun fun i => ?_
  change s ^ i * φ _ * κ ^ i = _
  rw [mul_pow]; ring

end

end KZHolonomy
