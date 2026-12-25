import QOU.Transcendental.SpecialFunctions.QPolylog.TendstoTrunc
import Mathlib.Tactic.FinCases

/-!
# Schlesinger, Corollary 3

The case of depth one of the quasi-shuffle product.

Archimedean step: T3 schlesinger_corollary_3

-- Ref: [schlesinger2001] https://arxiv.org/abs/math/0111022 (§2, Corollary 3)
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **[schlesinger2001] Corollary 3**:
`Li₁(x; q) Li₁(y; q) = Li_{1,1}(x, y; q) + Li_{1,1}(y, x; q) + Li₂(xy; q)`, whenever the two series on
the left converge absolutely (then all five converge), for example for `‖q‖, ‖x‖, ‖y‖ < 1` (`summable_qTerm`).

Cited result: arxiv-math-0111022v1#corollary:3 -/
theorem schlesinger_corollary_3 {q : A} (x y : A)
    (hx : Summable fun k => ‖qTerm q 1 x k‖) (hy : Summable fun k => ‖qTerm q 1 y k‖) :
    ∃ s t u v w : A, HasQLi q ![1] ![x] s ∧ HasQLi q ![1] ![y] t ∧ HasQLi q ![1, 1] ![x, y] u ∧
      HasQLi q ![1, 1] ![y, x] v ∧ HasQLi q ![2] ![x * y] w ∧ s * t = u + v + w := by
  have hxy : Summable fun k => ‖qTerm q 2 (x * y) k‖ := by
    have h := (Summable.mul_of_nonneg hx hy (fun _ => norm_nonneg _) fun _ => norm_nonneg _).comp_injective
      (i := fun k : ℕ => (k, k)) fun a b h => congrArg Prod.fst h
    refine h.of_nonneg_of_le (fun _ => norm_nonneg _) fun k => ?_
    rw [← qTerm_mul q 1 1 x y]
    exact norm_mul_le _ _
  obtain ⟨s, hs, t1⟩ := tendsto_trunc ![qTerm q 1 x] (by simpa using hx)
  obtain ⟨t, ht, t2⟩ := tendsto_trunc ![qTerm q 1 y] (by simpa using hy)
  obtain ⟨u, hu, t3⟩ := tendsto_trunc ![qTerm q 1 x, qTerm q 1 y] (by simpa [Fin.forall_fin_two] using ⟨hx, hy⟩)
  obtain ⟨v, hv, t4⟩ := tendsto_trunc ![qTerm q 1 y, qTerm q 1 x] (by simpa [Fin.forall_fin_two] using ⟨hy, hx⟩)
  obtain ⟨w, hw, t5⟩ := tendsto_trunc ![qTerm q 2 (x * y)] (by simpa using hxy)
  have e1 : ∀ f : ℕ → A, (List.ofFn fun i : Fin 1 => (![f] : Fin 1 → ℕ → A) i.rev) = [f] :=
    fun f => by simp [List.ofFn_succ]
  have e2 : ∀ f g : ℕ → A, (List.ofFn fun i : Fin 2 => (![f, g] : Fin 2 → ℕ → A) i.rev) = [g, f] :=
    fun f g => by simp [List.ofFn_succ, Fin.rev]
  rw [e1] at t1 t2 t5
  rw [e2] at t3 t4
  refine ⟨s, t, u, v, w, ?_, ?_, ?_, ?_, ?_, tendsto_nhds_unique (t1.mul t2) (((t3.add t4).add t5).congr fun N => by
    rw [trunc_mul_trunc]
    simp only [stuffle, List.map_cons, List.map_nil, List.nil_append, List.cons_append,
      List.sum_cons, List.sum_nil, qTerm_mul]
    ring)⟩
  · rw [hasQLi_iff]; convert hs using 1; funext i; fin_cases i; rfl
  · rw [hasQLi_iff]; convert ht using 1; funext i; fin_cases i; rfl
  · rw [hasQLi_iff]; convert hu using 1; funext i; fin_cases i <;> rfl
  · rw [hasQLi_iff]; convert hv using 1; funext i; fin_cases i <;> rfl
  · rw [hasQLi_iff]; convert hw using 1; funext i; fin_cases i; rfl

end QOU.SpecialFunctions.QPolylog
