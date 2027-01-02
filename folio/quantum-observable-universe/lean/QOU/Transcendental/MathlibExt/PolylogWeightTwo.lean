import QOU.Transcendental.MathlibExt.PolylogWeight

/-!
# The filtration of the periods by weight grows at the second step

`periods 1` is the span over the algebraic numbers of `1` and the logarithms of algebraic numbers. Roy's
strong six exponentials theorem is about this space: if `x₁, x₂` are independent over the algebraic numbers,
and so are `y₁, y₂, y₃`, then one of the six products `xᵢ yⱼ` is not in it. It enters as the hypothesis
`roy` and is not proved here.

`exists_weight_two`: then some number of weight `2` is not in `periods 1`. Proof: let `λ = log 2`, which is
transcendental, and take `x = (1, λ)` and `y = (1, λ, λ²)`. The products are `1, λ, λ²` and `λ, λ², λ³`. So `λ²` or
`λ³` is not in `periods 1`. If `λ²` were in `periods 1`, then `λ³ = λ · λ²` would be a product of two
elements of `periods 1`, so it would be in `periods 2`.

Archimedean step: T3 `exists_weight_two`

-- Ref: [roy1992] D. Roy, *Matrices whose coefficients are linear forms in logarithms*,
--      J. Number Theory 41 (1992), 22-47.
-/

set_option autoImplicit false

namespace PolylogWeight

open Complex MathlibExt.WeightFiltration

/-- The first powers of a transcendental number are independent over the algebraic numbers. -/
lemma powers_independent {l : ℂ} (h : Transcendental ℚ l) (m : ℕ) :
    LinearIndependent Alg fun i : Fin m => l ^ (i : ℕ) := by
  have : Algebra.IsAlgebraic ℚ Alg :=
    inferInstanceAs (Algebra.IsAlgebraic ℚ (algebraicClosure ℚ ℂ))
  have ht : Transcendental Alg l := h.extendScalars Alg
  refine Fintype.linearIndependent_iff.2 fun g hg i => ?_
  have h0 := transcendental_iff.1 ht (∑ i : Fin m, Polynomial.monomial (i : ℕ) (g i)) (by
    rw [map_sum, ← hg]
    exact Finset.sum_congr rfl fun i _ => by rw [Polynomial.aeval_monomial, Algebra.smul_def])
  have h1 := congrArg (fun p => Polynomial.coeff p i) h0
  simpa [Polynomial.finsetSum_coeff, Polynomial.coeff_monomial, Fin.val_inj] using h1

lemma mul_mem_two {x y : ℂ} (hx : x ∈ periods 1) (hy : y ∈ periods 1) : x * y ∈ periods 2 := by
  have h := mul_mem_weight hx hy
  rwa [one_add_one_eq_two] at h

theorem exists_weight_two
    (roy : ∀ (x : Fin 2 → ℂ) (y : Fin 3 → ℂ), LinearIndependent Alg x → LinearIndependent Alg y →
      ∃ i j, x i * y j ∉ periods 1) :
    ∃ y ∈ periods 2, y ∉ periods 1 := by
  by_contra hno
  have key : ∀ y ∈ periods 2, y ∈ periods 1 := fun y hy => by
    by_contra h; exact hno ⟨y, hy, h⟩
  obtain ⟨l, hexp⟩ : ∃ l : ℂ, exp l = 2 := ⟨Complex.log 2, exp_log two_ne_zero⟩
  have hl0 : l ≠ 0 := fun h => by rw [h, exp_zero] at hexp; norm_num at hexp
  have halg : IsAlgebraic ℚ (exp l) := by rw [hexp]; exact_mod_cast isAlgebraic_natCast (R := ℚ) (A := ℂ) 2
  have h1 : l ∈ periods 1 := (weight_of_values.2.1 l hl0 halg).1
  have ht : Transcendental ℚ l := fun h => transcendental_exp h hl0 halg
  have h2 : l * l ∈ periods 1 := key _ (mul_mem_two h1 h1)
  have h3 : l * (l * l) ∈ periods 1 := key _ (mul_mem_two h1 h2)
  have h0 : (1 : ℂ) ∈ periods 1 := one_mem_weight 1
  have hle : ∀ k, k ≤ 3 → l ^ k ∈ periods 1
    | 0, _ => by rw [pow_zero]; exact h0
    | 1, _ => by rw [pow_one]; exact h1
    | 2, _ => by rw [pow_two]; exact h2
    | 3, _ => by rw [pow_succ', pow_two]; exact h3
    | k + 4, h => absurd h (by omega)
  obtain ⟨i, j, h⟩ := roy _ _ (powers_independent ht 2) (powers_independent ht 3)
  exact h (by rw [← pow_add]; exact hle _ (by omega))

end PolylogWeight
