import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffIntertwine
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsIntertwine

/-!
# Maps of modules commute with the coefficients of the formal Casimir monodromy

`casimirCoeff_natural`: a map of `𝔤𝔩_{m+1}`-modules commutes with the Tits lifts and with the residues, so with every coefficient of the formal monodromy
(`casimirCoeff_intertwine`).

Archimedean step: T3 `casimirCoeff_natural`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ} {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W]
  [FiniteDimensional ℂ W] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {y : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W}

/-- Maps of modules intertwine every coefficient of the formal monodromy. -/
theorem casimirCoeff_natural (hx : GLRelations x) (hy : GLRelations y) {L : V →ₗ[ℂ] W} (h : ∀ a b, a ≠ b → L ∘ₗ x a b = y a b ∘ₗ L) (j : Fin m) (n : ℕ) :
    L ∘ₗ casimirCoeff hx j n = casimirCoeff hy j n ∘ₗ L := by
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  refine casimirCoeff_intertwine hx hy j (LinearMap.ext fun v => titsEnd_intertwine (fun v => LinearMap.congr_fun (h _ _ hne) v)
    (fun v => LinearMap.congr_fun (h _ _ hne.symm) v) v) (fun a b hab => ?_) n
  exact (LinearMap.comp_add _ _ _).trans ((congrArg₂ _ (LinearMap.comp_mul_of (h a b hab) (h b a hab.symm)) (LinearMap.comp_mul_of (h b a hab.symm) (h a b hab))).trans
    (LinearMap.add_comp _ _ _).symm)

end KZHolonomy
