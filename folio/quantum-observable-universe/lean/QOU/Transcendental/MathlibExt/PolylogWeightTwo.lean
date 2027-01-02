import MathlibExt.WeightFiltrationSecondStep
import QOU.Transcendental.MathlibExt.PolylogWeight

/-!
# The filtration of the periods by weight grows at the second step

`periods 1` is the span over the algebraic numbers of `1` and the logarithms of algebraic numbers. Roy's
strong six exponentials theorem is about this space: if `x₁, x₂` are independent over the algebraic numbers,
and so are `y₁, y₂, y₃`, then one of the six products `xᵢ yⱼ` is not in it. It enters as the hypothesis
`roy` and is not proved here.

`exists_weight_two`: then `(log 2)²` or `(log 2)³` is in `periods 2` and not in `periods 1`. Proof: let `λ = log 2`, which is
transcendental, and take `x = (1, λ)` and `y = (1, λ, λ²)`. The products are `1, λ, λ²` and `λ, λ², λ³`. So `λ²` or
`λ³` is not in `periods 1`. If `λ²` were in `periods 1`, then `λ³ = λ · λ²` would be a product of two
elements of `periods 1`, so it would be in `periods 2`.

Archimedean step: T3 `exists_weight_two`

The algebra is `WeightFiltration.exists_second_step`.

-- Ref: [roy1992] D. Roy, *Matrices whose coefficients are linear forms in logarithms*,
--      J. Number Theory 41 (1992), 22-47.
-/

set_option autoImplicit false

namespace PolylogWeight

open Complex MathlibExt.WeightFiltration

theorem exists_weight_two
    (roy : ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ), LinearIndependent Alg x → LinearIndependent Alg y →
      ∃ i j, x i * y j ∉ periods 1) :
    (log 2 ^ 2 ∈ periods 2 ∧ log 2 ^ 2 ∉ periods 1) ∨
      log 2 ^ 3 ∈ periods 2 ∧ log 2 ^ 3 ∉ periods 1 := by
  have hexp : exp (log 2) = 2 := exp_log two_ne_zero
  generalize log (2 : ℂ) = l at hexp ⊢
  have hl0 : l ≠ 0 := fun h => by rw [h, exp_zero] at hexp; norm_num at hexp
  have halg : IsAlgebraic ℚ (exp l) := by
    rw [hexp]; exact_mod_cast isAlgebraic_natCast (R := ℚ) (A := ℂ) 2
  have : Algebra.IsAlgebraic ℚ Alg :=
    inferInstanceAs (Algebra.IsAlgebraic ℚ (algebraicClosure ℚ ℂ))
  have ht : Transcendental ℚ l := fun h => transcendental_exp h hl0 halg
  exact exists_second_step roy (weight_of_values.2.1 l hl0 halg).1 (ht.extendScalars Alg)

end PolylogWeight
