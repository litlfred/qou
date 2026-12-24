import QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex.StrictConcaveOnTetVol
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.MathlibExt.StrictConcaveOnSegments
import ToricConicOpt.ConcaveOnSum

/-!
# `RivinConcavitySimplex`, step 3 of 3: `strictConcaveOn_totalVol`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictConcaveOn_totalVol
-/


namespace QOU.Knot.Rivin

open Real Set QOU.MathlibExt
open _root_.MathlibExt


/-- **RIVIN CONCAVITY FOR AN IDEAL TRIANGULATION.**

The total volume is strictly concave on **any** convex set of angle assignments whose
points are tetrahedron-wise admissible.

The gluing equations never appear. That is the point: they are linear, so whatever
polytope they cut out is convex, and `P` may be taken to be it. Concavity does not care
*which* convex set — only that it is one, and that each of its points gives every
tetrahedron a genuine angle triple. So this covers Rivin's angle-structure polytope, any
face of it, and any further linear restriction, without proving anything about the
gluing equations themselves.

**Where strictness comes from.** Each summand `tetVol ∘ (eval i)` is constant in every
*other* tetrahedron's angles, so as a function on `P` it is concave and not strictly so.
But two distinct angle assignments must differ at some tetrahedron `j`, and there the
summand is strictly concave by `strictConcaveOn_tetVol`. `StrictConcaveOn.sum_of_mem` is
shaped for exactly this: one strict summand carries the sum.

This is the variational statement the hyperbolic structure is characterised by — the
complete structure is the unique critical point — and hence what the volume-conjecture
work rests on downstream. -/
theorem strictConcaveOn_totalVol {n : ℕ} {P : Set (Fin n → ℝ × ℝ × ℝ)}
    (hP : Convex ℝ P) (hsub : ∀ θ ∈ P, ∀ i, θ i ∈ tetAngleSimplex) :
    StrictConcaveOn ℝ P totalVol := by
  refine strictConcaveOn_of_segments hP fun x hx y hy hxy => ?_
  -- Two distinct assignments differ at some tetrahedron.
  obtain ⟨j, hj⟩ : ∃ j, x j ≠ y j := by
    by_contra hcon
    push_neg at hcon
    exact hxy (funext hcon)
  -- The restriction to the segment is the sum of the per-tetrahedron restrictions.
  have hfun : (fun t : ℝ => totalVol (x + t • (y - x)))
      = fun t : ℝ => ∑ i, tetVol (x i + t • (y i - x i)) := by
    funext t
    simp only [totalVol, Pi.add_apply, Pi.smul_apply, Pi.sub_apply]
  rw [hfun]
  -- Every summand is concave: constant where the tetrahedron does not move, strictly
  -- concave where it does.
  have hcon : ∀ i : Fin n, i ≠ j →
      ConcaveOn ℝ (Icc (0 : ℝ) 1) (fun t : ℝ => tetVol (x i + t • (y i - x i))) := by
    intro i _
    by_cases h : x i = y i
    · have hconst : (fun t : ℝ => tetVol (x i + t • (y i - x i)))
          = fun _ : ℝ => tetVol (x i) := by
        funext t; rw [← h]; simp
      rw [hconst]
      exact concaveOn_const _ (convex_Icc 0 1)
    · exact (StrictConcaveOn.restrict_segment strictConcaveOn_tetVol
        (hsub x hx i) (hsub y hy i) h).concaveOn
  -- and the `j`-th is strictly concave.
  exact StrictConcaveOn.sum_of_mem (Finset.mem_univ j) (convex_Icc 0 1)
    (StrictConcaveOn.restrict_segment strictConcaveOn_tetVol (hsub x hx j) (hsub y hy j) hj)
    (fun i _ hij => hcon i hij)


end QOU.Knot.Rivin
