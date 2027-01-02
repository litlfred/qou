import MathlibExt.WeightFiltration

/-!
# When the filtration by weight grows at the second step

`B` is an algebra over `F`, and `v k` the set of the elements of weight `k`. Suppose that step `1` has the
property of Roy's theorem: if `x₁, x₂` are independent over `F` and `y₁, y₂, y₃` are independent over `F`, then some
product `xᵢ yⱼ` is not in step `1`. Then a transcendental element `l` of step `1` gives an element of step `2` that is
not in step `1` (`exists_second_step`).

Proof: take `x = (1, l)` and `y = (1, l, l²)`. So `l²` or `l³` is not in step `1`. If `l²` were in step `1`, then
`l³ = l · l²` would be a product of two elements of step `1`.
-/

set_option autoImplicit false

namespace MathlibExt.WeightFiltration

variable {F B : Type*} [CommRing F] [CommRing B] [Algebra F B] {v : ℕ → Set B}

/-- The first powers of a transcendental element are independent. -/
lemma powers_independent {l : B} (h : Transcendental F l) (m : ℕ) :
    LinearIndependent F fun i : Fin m => l ^ (i : ℕ) := by
  refine Fintype.linearIndependent_iff.2 fun g hg i => ?_
  have h0 := transcendental_iff.1 h (∑ i : Fin m, Polynomial.monomial (i : ℕ) (g i)) (by
    rw [map_sum, ← hg]
    exact Finset.sum_congr rfl fun i _ => by rw [Polynomial.aeval_monomial, Algebra.smul_def])
  have h1 := congrArg (fun p => Polynomial.coeff p i) h0
  simpa [Polynomial.finsetSum_coeff, Polynomial.coeff_monomial, Fin.val_inj] using h1

theorem exists_second_step
    (roy : ∀ (x : Fin 2 → B) (y : Fin 3 → B), LinearIndependent F x → LinearIndependent F y →
      ∃ i j, x i * y j ∉ weight F v 1)
    {l : B} (hl : l ∈ weight F v 1) (ht : Transcendental F l) :
    ∃ y ∈ weight F v 2, y ∉ weight F v 1 := by
  by_contra hno
  have key : ∀ {x y : B}, x ∈ weight F v 1 → y ∈ weight F v 1 → x * y ∈ weight F v 1 :=
    fun {x y} hx hy => by
      by_contra h
      exact hno ⟨x * y, by simpa only [one_add_one_eq_two] using mul_mem_weight hx hy, h⟩
  have hpow : ∀ k : ℕ, l ^ k ∈ weight F v 1 := fun k => by
    induction k with
    | zero => rw [pow_zero]; exact one_mem_weight 1
    | succ k ih => rw [pow_succ]; exact key ih hl
  obtain ⟨i, j, h⟩ := roy _ _ (powers_independent ht 2) (powers_independent ht 3)
  exact h (by rw [← pow_add]; exact hpow _)

end MathlibExt.WeightFiltration
