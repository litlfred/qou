/-
  T3-plumbing: the ideal-tetrahedron volume is STRICTLY CONCAVE on the angle
  simplex.  Bean `qou-idvt` T3-plumbing — the piece that turns the already-proved
  negative-definite Hessian (`IdealTetrahedronConcavity.hessian_neg_definite`)
  into the concavity statement that `qou-krvm` (iv) actually asks for.

  WHAT WAS ALREADY DONE, AND WHAT THIS ADDS.

  * `IdealTetrahedronConcavity` (T3-core) proved the 2x2 cotangent Hessian of the
    volume sum is negative definite at every interior point of the simplex — as a
    statement about a matrix of cotangents, deliberately NOT about a function.
  * `LobachevskyDerivative` (T1) proved `Λ'(t) = -log(2 sin t)` and
    `Λ''(t) = -cot t` on `(0, π)`.
  * This file (T3-plumbing) runs the multivariable second-derivative test: the
    Lobachevsky volume `V(α, β) = Λ(α) + Λ(β) + Λ(π-α-β)` is `StrictConcaveOn` the
    open angle simplex `{α > 0, β α + < π}`.

  THE ARGUMENT.  There is no multivariable Hessian-test lemma in Mathlib, so the
  concavity is reduced to lines.  Fix a base point `x` and direction `v = y - x`,
  and restrict:

      g(s) = V(x + s·v) = Λ(A s) + Λ(B s) + Λ(C s),
        A s = x₁ + s·v₁,  B s = x₂ + s·v₂,  C s = π - A s - B s.

  Differentiating twice through `Λ'' = -cot`,

      g''(s) = -v₁²·cot(A s) - v₂²·cot(B s) - (v₁+v₂)²·cot(C s),

  which is EXACTLY the negative-definite Hessian quadratic form of
  `hessian_neg_definite` evaluated in the direction `(v₁, v₂)` — an algebraic
  identity, checked by `nlinarith`/`ring`, once
  `(v₁+v₂)²·cot γ = v₁²·cot γ + 2 v₁v₂·cot γ + v₂²·cot γ` is expanded.  So `g''< 0`
  whenever `v ≠ 0`, `g` is strictly concave on `[0,1]` by
  `strictConcaveOn_of_deriv2_neg`, and unpacking that at the endpoints `0, 1`
  gives the defining inequality of `StrictConcaveOn ℝ simplex V`.

  WHAT IS PROVED, AND WHAT IS NOT.

  * PROVED, sorry-free: `tetVol_strictConcaveOn` — the volume sum `V` is strictly
    concave on the open simplex.  Symmetry-invariance (permuting equal angles)
    is immediate: `V` is a symmetric function of `(α, β, γ)`, so any coordinate
    permutation preserving the simplex fixes `V` (`tetVol_symm₁₂` records the
    `α ↔ β` swap; the full `S₃` action follows the same way).  Together these are
    the two properties `qou-krvm` (iv) requires of the volume functional — for
    the tetrahedral case.
  * NOT PROVED, and NOT claimed: T2 — that this `Λ`-sum IS the hyperbolic volume
    of the ideal simplex.  That is a geometric identification (Mostow / the
    Lobachevsky volume formula), not an analytic one, and nothing here supplies
    it.  So this does not by itself close `qou-krvm` (iv); it removes the
    analytic obstruction (concavity + invariance of the sum), leaving only the
    geometric identification T2.

  Archimedean (ℝ): `Λ`, `sin`, `cos`, ordering, second derivatives — §7c.

  -- Ref: [rivin1994] https://doi.org/10.2307/2118572 (strict concavity of the
  --      hyperbolic volume on the angle-structure polytope — qou-krvm (iv))
  -- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8
  --      (Lobachevsky function Λ and the ideal-simplex volume Λ(α)+Λ(β)+Λ(γ))
  -- Ref: [thurston1978] Ch. 7 (ideal-simplex volume, Lobachevsky function)
  -- Ref: [leitner2026] beans qou-idvt (T3-plumbing), qou-krvm (iv)
-/

import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.TetVolStrictConcaveOn
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.DerivDerivLobPos
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!

This file is split into a chain under `IdealTetrahedronVolumeConcave/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
