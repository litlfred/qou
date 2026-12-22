/-
  Concavity of the ideal-tetrahedron volume: the Hessian is negative definite.
  Bean `qou-idvt` T3 — the piece that unblocks `qou-krvm` hypothesis (iv).

  WHY THIS IS HERE.  `qou-krvm` (iv) asks for Rivin's theorem: the hyperbolic
  volume functional is concave on the angle-structure polytope.  `qou-7y3g` and
  `qou-idvt` both recorded this as a "large Mathlib gap" — no ideal-simplex
  volume, no Mostow rigidity, build hyperbolic geometry first.

  **It is not that hard, for the tetrahedron.**  Writing `Λ` for the Lobachevsky
  function, the ideal-tetrahedron volume is `Λ(α) + Λ(β) + Λ(γ)` on the simplex
  `α + β + γ = π`, and `Λ'' = -cot`.  Parametrising by `(α, β)` with
  `γ = π - α - β`, the Hessian is

      f_αα = -(cot α + cot γ)      f_αβ = -cot γ      f_ββ = -(cot β + cot γ)

  and the whole theorem reduces to two trigonometric identities, both proved
  below with no geometry whatsoever:

    * `cot_cyclic_sum_eq_one` — `cot α cot β + cot β cot γ + cot γ cot α = 1`
      whenever `α + β + γ = π`.  Hence `det H = 1 > 0`, EXACTLY — not merely
      positive, and not degenerating anywhere on the simplex.
    * `cot_add_cot_pos` — `cot α + cot γ = sin β / (sin α sin γ) > 0`.  Hence
      `f_αα < 0`.

  Negative definiteness follows (`hessian_neg_definite`).  Note this holds at
  EVERY interior point, including `(π/4, π/4, π/2)` — the regular ideal
  octahedron's triple, where `cot γ = 0` and the Hessian looks degenerate but
  `det` is still exactly `1`.  That point is the one `L6a4AngleStructure` proves
  is L6a4's unique symmetric point, so the awkward case is the one that matters.

  WHAT IS PROVED HERE, AND WHAT IS NOT.

  * PROVED, sorry-free: both identities, and that the Hessian matrix is negative
    definite at every interior point of the simplex.
  * NOT PROVED, and NOT claimed: that this implies `Λ(α)+Λ(β)+Λ(γ)` is strictly
    concave.  That is the standard second-derivative test, and taking it in Lean
    needs the `C²` / `ContDiff` machinery (bean `qou-idvt` T3-plumbing, open).
  * `Λ` therefore does NOT appear below.  Nothing here is stated in terms of a
    volume; the file is about a 2x2 matrix of cotangents.  That is deliberate —
    it is the honest scope, and it keeps the result usable the moment T2 lands.

  UPDATE 2026-08-08 — the `Λ` half of that note was stale and is corrected.
  It read "T1-T2, still open — the corpus has `Cl_2` in
  `ClausenFunctionMathlibFiller` but no `Λ`".  In fact `BlochWignerLobachevsky.Lob`
  (`= Cl_2 (2*t)/2`) already existed in `BlochWignerLobachevsky`, and **T1 is now
  done**: `Λ'' = -cot` — the identity this docstring states in prose above and
  whose absence was the stated reason `Λ` could not appear — is proved in
  `QOU/Archimedean/LobachevskyDerivative.lean` (`deriv_deriv_Lob`, sorry-free).

  What that changes here: nothing in the statements below, deliberately.  What it
  changes for a reader: the cotangents in this file are now KNOWN to be `Λ''`,
  so the Hessian is the Hessian of the Lobachevsky volume sum rather than of an
  unnamed function.  The remaining gap to `qou-krvm` (iv) is T2 (the *geometric*
  identification `Vol = Λ(α)+Λ(β)+Λ(γ)`) and T3-plumbing (the second-derivative
  test) — NOT `Λ` or its second derivative.

  Also worth knowing before using `Λ'' = -cot` here: **`Λ` is not concave on
  `(0,π)`** — `Λ''` is positive on `(π/2,π)` (`deriv_deriv_Lob_pos`).  The
  concavity below comes from the SUM, via `cot_add_cot_pos`; the octahedral
  triple `(π/4,π/4,π/2)` sits exactly at that sign change.

  A shape-coordinate entry point now exists too:
  `IdealTetrahedronShapeBridge.AngleTriple.ofShape` builds an `AngleTriple` from
  any `z` with `Im z > 0`, so every theorem below applies at a shape parameter.

  So this does not close `qou-krvm` (iv).  It removes the part everyone assumed
  was the hard part.

  Archimedean (ℝ): trigonometry and ordering throughout — §7c.

  -- Ref: [rivin1994] https://doi.org/10.2307/2118572 (concavity of hyperbolic
  --      volume on the angle-structure polytope — the qou-krvm (iv) source)
  -- Ref: [leitner2026] beans qou-idvt (T3), qou-krvm (iv)
-/

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

namespace IdealTetrahedronConcavity

/-! Archimedean step: T3 `α_lt_pi`. The remaining 11 statement(s) of this file are one per module in the `IdealTetrahedronConcavity/` chain; import `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron` for all of them. -/

open Real

/-- The dihedral-angle triple of an ideal tetrahedron: three positive angles
summing to `π`.  (Positivity plus the sum forces each to lie in `(0, π)`.) -/
structure AngleTriple where
  α : ℝ
  β : ℝ
  γ : ℝ
  hα : 0 < α
  hβ : 0 < β
  hγ : 0 < γ
  sum : α + β + γ = Real.pi

namespace AngleTriple

variable (t : AngleTriple)

theorem α_lt_pi : t.α < Real.pi := by have := t.sum; linarith [t.hβ, t.hγ]


end AngleTriple
end IdealTetrahedronConcavity
