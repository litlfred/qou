import QOU.Transcendental.SpecialFunctions.QPolylog.Subalgebra
import QOU.Transcendental.SpecialFunctions.QPolylog.SummableQTerm

/-!
# Schlesinger, Lemma 2

The case `n ≥ 1`, `‖z‖ < 1`, `‖q‖ < 1` of `exists_subalgebra_span_qLi`.

Archimedean step: T3 schlesinger_lemma_2

-- Ref: [schlesinger2001] https://arxiv.org/abs/math/0111022 (§2, Lemma 2)
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **[schlesinger2001] Lemma 2**: the linear span of the `Li_{n₁,…,n_m}(z₁,…,z_m; q)`, `n_i ≥ 1` and
`‖z_i‖ < 1`, is an algebra (with unit, the empty polylogarithm). All
these series converge (`exists_hasQLi`). The paper takes
`S = ℚ` and `A = ℂ`; it holds for every commutative ring `S` of scalars and every commutative Banach ring `A`.

Cited result: arxiv-math-0111022v1#lemma:2 -/
theorem schlesinger_lemma_2 (S : Type*) [CommRing S] [Algebra S A] {q : A} (hq : ‖q‖ < 1) :
    ∃ B : Subalgebra S A, Subalgebra.toSubmodule B = Submodule.span S
      {a | ∃ (m : ℕ) (n : Fin m → ℕ) (z : Fin m → A), (∀ i, 0 < n i ∧ ‖z i‖ < 1) ∧
        HasQLi q n z a} :=
  exists_subalgebra_span_qLi S q {d | 0 < d.1 ∧ ‖d.2‖ < 1}
    (fun _ hd _ he => ⟨Nat.add_pos_left hd.1 _, (norm_mul_le _ _).trans_lt
      (mul_lt_one_of_nonneg_of_lt_one_left (norm_nonneg _) hd.2 he.2.le)⟩)
    fun d hd => summable_qTerm hq hd.2 d.1

end QOU.SpecialFunctions.QPolylog
