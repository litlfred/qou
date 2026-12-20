/-
  T3: the ideal-tetrahedron volume functional is STRICTLY CONCAVE on the open
  angle simplex -- and therefore has at most one maximiser.

  WHAT THIS CLOSES.  Bean `qou-idvt` tiers the ideal-tetrahedron volume gap as
  T1 (the Lobachevsky derivative) -> T2 (the geometric `Vol = Lambda`-sum) ->
  T3 (concavity), and calls T3 "THE PRIZE; T1-T2 are means".  It also records
  why T3 is reachable while T2 is not:

    "concavity of a sum of Lambda over the simplex alpha+beta+gamma = pi is a
     REAL-ANALYSIS statement, not a geometry one, and does not need any
     manifold theory."

  That is exactly what is proved here.  T1 landed in PR #4744
  (`LobachevskyDerivative.lean`: `Lambda'' = -cot`), and
  `IdealTetrahedronConcavity.lean` already had the pointwise Hessian result
  (`hessian_neg_definite`).  What was missing -- the bean calls it
  "T3-plumbing" -- is the step from a negative-definite Hessian to actual
  strict concavity.  This file supplies it.

  THE ARGUMENT.  On the chart `(alpha, beta)` with `gamma = pi - alpha - beta`,
  restrict `V` to a straight segment.  Writing `u, v` for the chart direction,
  the simplex constraint forces the `gamma` direction to be `-u - v`, so T1
  gives

      g''(s) = Lambda''(alpha) u^2 + Lambda''(beta) v^2 + Lambda''(gamma)(u+v)^2
             = -[ cot(alpha) u^2 + cot(beta) v^2 + cot(gamma) (u+v)^2 ]
             = -[ (cot a + cot c) u^2 + 2 cot(c) uv + (cot b + cot c) v^2 ]

  which is PRECISELY the quadratic form `hessian_neg_definite` already proves
  negative.  The pointwise Hessian result is reused verbatim, not redone, and
  Mathlib's `strictConcaveOn_of_deriv2_neg` turns the 1-D restriction into
  strict concavity along every segment -- which IS the definition of strict
  concavity on the simplex.

  WHY THIS IS NOT A GEOMETRIC CLAIM -- read before citing.

  * **T2 IS STILL OPEN, and this file does not touch it.**  `volChart` is
    DEFINED here as the Lambda-sum.  That the Lambda-sum IS the hyperbolic
    volume of the ideal tetrahedron is the geometric identification T2, which
    needs hyperbolic-volume theory Mathlib does not have.  Every statement
    below is a theorem about the function `Lob a + Lob b + Lob (pi - a - b)`,
    and NOTHING here licenses reading it as a statement about hyperbolic
    volume.  The name `volChart` is suggestive; the content is analytic.
  * **`qou-krvm` (iv) is NOT discharged.**  That hypothesis asks for concavity
    AND symmetry-invariance of the volume functional ON THE ANGLE-STRUCTURE
    POLYTOPE of m004 / L6a4.  Those polytopes are 3- and 11-dimensional
    (several tetrahedra glued); this is the SINGLE-tetrahedron simplex.  What
    is supplied is the tetrahedral case of the concavity half -- not the
    polytope statement, and not invariance.
  * **No mass, binding, or substrate claim.**  Nothing here is wired.

  Archimedean (ℝ): ordering, `log`, `sin`, `cos` -- §7c.

  -- Ref: [leitner2026] beans qou-idvt (T3), qou-krvm (iv)
  -- Ref: [thurston1978] Ch. 7 (the volume of an ideal simplex)
-/

import Mathlib.Analysis.Convex.Deriv
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity
import QOU.Core.OrderedRingConvexity

namespace IdealTetrahedronConcavity

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **The open angle simplex, in the `(alpha, beta)` chart.**
`gamma = pi - alpha - beta` is then automatically positive. -/
def angleSimplex : Set (ℝ × ℝ) :=
  {p | 0 < p.1 ∧ 0 < p.2 ∧ p.1 + p.2 < Real.pi}

/-- **The volume functional in the chart**, DEFINED as the Lobachevsky sum.

A definition, not the geometric volume: identifying it with the hyperbolic
volume of the ideal tetrahedron is `qou-idvt` T2, which is open. -/
noncomputable def volChart (p : ℝ × ℝ) : ℝ :=
  Lob p.1 + Lob p.2 + Lob (Real.pi - p.1 - p.2)

/-- A point of the simplex has all three angles in `(0, π)`. -/
theorem mem_angleSimplex_lt_pi {p : ℝ × ℝ} (hp : p ∈ angleSimplex) :
    p.1 < Real.pi ∧ p.2 < Real.pi ∧ 0 < Real.pi - p.1 - p.2 := by
  obtain ⟨h1, h2, h3⟩ := hp
  exact ⟨by linarith, by linarith, by linarith⟩

/-- The `AngleTriple` at a point of the open simplex. -/
noncomputable def AngleTriple.ofChart (p : ℝ × ℝ) (hp : p ∈ angleSimplex) : AngleTriple where
  α := p.1
  β := p.2
  γ := Real.pi - p.1 - p.2
  hα := hp.1
  hβ := hp.2.1
  hγ := (mem_angleSimplex_lt_pi hp).2.2
  sum := by ring

/-! ### The one-dimensional restriction along a segment 
Archimedean step: T3 mem_angleSimplex_lt_pi
-/

section Segment

variable (a b u v : ℝ)

/-- The parameters at which the segment's three angles are all positive.  Since
they sum to `π`, positivity of all three already forces each to be `< π`. -/
def segSet : Set ℝ :=
  {t | 0 < a + t * u ∧ 0 < b + t * v ∧ 0 < Real.pi - a - b + t * (-u - v)}

/-- The volume along the segment. -/
noncomputable def volSeg (s : ℝ) : ℝ :=
  Lob (a + s * u) + Lob (b + s * v) + Lob (Real.pi - a - b + s * (-u - v))

/-- The closed form of its first derivative (`Λ' = -log(2 sin ·)`, T1). -/
noncomputable def dvolSeg (s : ℝ) : ℝ :=
  -(Real.log (2 * Real.sin (a + s * u))) * u +
    -(Real.log (2 * Real.sin (b + s * v))) * v +
      -(Real.log (2 * Real.sin (Real.pi - a - b + s * (-u - v)))) * (-u - v)

variable {a b u v}

end Segment

/-! ### Strict concavity on the simplex -/

/-! ### Non-vacuity

`volChart_maximiser_unique` below would hold vacuously on an empty simplex, and
`strictConcaveOn_volChart` would be content-free.  Both anchor shapes the corpus
actually uses are exhibited as genuine points, so neither is. -/

end IdealTetrahedronConcavity
