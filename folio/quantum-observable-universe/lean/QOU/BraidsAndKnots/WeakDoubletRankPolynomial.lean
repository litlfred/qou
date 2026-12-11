import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Eval.Defs

open Polynomial

namespace QOU.BraidsAndKnots.WeakDoublet

/-- A polynomial over an infinite domain that takes only finitely many values
on an infinite set of points is constant on that set's closure: here, if
`p.eval x` lies in a finite set `S` for every `x` in an infinite set `T`,
then `p` is a constant polynomial. -/
theorem poly_constant_of_finite_values {R : Type*} [CommRing R] [IsDomain R]
    (p : R[X]) (S : Finset R) (T : Set R) (hT : T.Infinite)
    (h : ∀ x ∈ T, p.eval x ∈ S) : ∃ k : R, p = C k := by
  classical
  have : ∃ k ∈ S, {x ∈ T | p.eval x = k}.Infinite := by
    by_contra hcon
    push_neg at hcon
    apply hT
    have : T ⊆ ⋃ k ∈ S, {x ∈ T | p.eval x = k} := by
      intro x hx
      simp only [Set.mem_iUnion]
      exact ⟨p.eval x, h x hx, hx, rfl⟩
    refine Set.Finite.subset ?_ this
    exact Set.Finite.biUnion S.finite_toSet (fun k hk => Set.not_infinite.mp (hcon k hk))
  obtain ⟨k, -, hk⟩ := this
  refine ⟨k, ?_⟩
  have hz : p - C k = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    refine Set.Infinite.mono ?_ hk
    intro x hx
    simp [Polynomial.IsRoot, hx.2]
  exact sub_eq_zero.mp hz

end QOU.BraidsAndKnots.WeakDoublet
