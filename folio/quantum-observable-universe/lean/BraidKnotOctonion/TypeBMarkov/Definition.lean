import BraidKnotOctonion.TypeBMarkov.Union

/-!
# The definition of a Markov trace of type `B`

`IsMarkovTrace z τ` is stated with the subalgebra that the generators `g₀, …, g_{n-1}` generate in
the union `H` of the Hecke algebras of type `B`. The source uses the Hecke algebra `H_n` itself as a
part of `H`. This file proves that the two forms agree, and that the parameter `z` is the value of
the trace on every `g_n` with `n ≥ 1`, so that a trace has at most one parameter.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, Definition 4.1
-/

set_option autoImplicit false

namespace TypeBMarkov

variable {R : Type*} [CommRing R] {P : Params R} {z : R} {τ : H P Set.univ →ₗ[R] R}

/-- **The definition of a Markov trace.** A linear map `τ : H → R` is a Markov trace with the
parameter `z` exactly when it is a trace function, `τ(1) = 1`, and `τ(h g_n) = z τ(h)` for all
`n ≥ 1` and all `h` in the Hecke algebra `H_n`.

Cited result: arxiv-math-0405508v1#definition:4.1 -/
-- Ref: [geck-lambropoulou-2004] Definition 4.1
theorem isMarkovTrace_iff : IsMarkovTrace z τ ↔
    (∀ x x', τ (x * x') = τ (x' * x)) ∧ τ 1 = 1 ∧
      ∀ n, 1 ≤ n → ∀ h : H P {i | i < n},
        τ (emb P n h * gen P Set.univ n) = z * τ (emb P n h) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, h2, fun n hn h => h3 n hn _ (range_emb (P := P) n ▸ ⟨h, rfl⟩)⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, h2, fun n hn x hx => ?_⟩
    rw [← range_emb] at hx
    obtain ⟨h, rfl⟩ := hx
    exact h3 n hn h

/-- The parameter is the value of the trace on each generator `g_n` with `n ≥ 1`. -/
theorem IsMarkovTrace.apply_gen (h : IsMarkovTrace z τ) {n : ℕ} (hn : 1 ≤ n) :
    τ (gen P Set.univ n) = z := by
  simpa [h.one] using h.markov n hn 1 (one_mem _)

/-- A Markov trace has only one parameter. -/
theorem IsMarkovTrace.parameter_unique {z' : R} (h : IsMarkovTrace z τ)
    (h' : IsMarkovTrace z' τ) : z = z' :=
  (h.apply_gen le_rfl).symm.trans (h'.apply_gen le_rfl)

end TypeBMarkov
