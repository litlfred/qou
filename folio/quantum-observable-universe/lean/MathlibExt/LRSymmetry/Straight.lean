import MathlibExt.LRSymmetry.Defs

/-!
# LR tableaux of straight shape, and the link to `lrCoeff`
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

/-- The only LR tableau of straight shape `κ` is the one with row `i` filled by
    `i`; so `#LR_n(κ, ρ) = [κ = ρ]` when `ρ` has at most `n` rows. -/
theorem LRcount_bot (kappa rho : YoungDiagram) (hrho : rho.card ≤ n) :
    LRcount n kappa ⊥ rho = if kappa = rho then 1 else 0 := sorry

/-- `lrCoeff` counts the same tableaux with entries in any `Fin n` large enough. -/
theorem lrCoeff_eq_LRcount {la mu nu : YoungDiagram} (hle : la ≤ nu) (hmu : mu.card ≤ n) :
    lrCoeff la mu nu = LRcount n nu la mu := sorry

end LittlewoodRichardson
