import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartIsMaxOnRegular

/-
  T4: the REGULAR ideal tetrahedron maximises the Lobachevsky volume sum.

  This is `qou-idvt` T4 ("the regular triple maximises T2 ... and feeds
  `qou-7y3g`"), obtained from T3's strict concavity plus the symmetry of the
  functional.  Milnor's classical theorem, in the analytic form the corpus can
  state without hyperbolic-volume theory.

  THE MATHLIB GAP THIS FILLS.  Two small facts about `Λ` that Mathlib lacks and
  the corpus had not yet stated -- both immediate from Clausen lemmas already
  in the tree, which is why this is a thin fill rather than new theory:

    `continuous_Lob`  : `Λ` is continuous            (from `QOU.Knot.continuous_Cl_2`)
    `Lob_pi_sub`      : `Λ(π - t) = -Λ(t)`           (from `QOU.Knot.Cl_2_two_pi_sub`)

  `Lob_pi_sub` is the load-bearing one: it makes the volume sum vanish on the
  ENTIRE boundary of the closed simplex, which is what confines the maximum to
  the interior and so makes T3's uniqueness applicable at all.

  THE ARGUMENT.
    1. The closed simplex is compact and `volChart` is continuous, so a maximum
       exists on it.
    2. On the boundary the sum is `0` (each degenerate face kills it, via
       `Lob_pi_sub` and `Lob_zero`).
    3. At the regular point the value is `3Λ(π/3) = Cl₂(π/3) > 0` -- reusing
       the corpus's own `three_Lob_pi_div_three` and `Cl_2_pi_div_three_pos`.
    4. So the maximiser lies in the OPEN simplex, where T3 says it is unique.
    5. `volChart` is invariant under the two generating angle swaps, so the
       unique maximiser is fixed by both -- forcing it to be `(π/3, π/3)`.

  Step 5 is the standard symmetry argument, and it is legitimate here only
  because step 4 supplied EXISTENCE: uniqueness alone would let the "maximiser"
  be vacuous.

  WHAT THIS IS NOT -- read before citing.

  * **Still not a hyperbolic-volume statement.**  As in
    `IdealTetrahedronVolumeConcavity`, `volChart` is DEFINED as the Λ-sum.  That
    the Λ-sum is the ideal tetrahedron's volume is `qou-idvt` T2, still open and
    still needing hyperbolic-volume theory Mathlib does not have.  So this says
    "the regular triple maximises this analytic function", NOT "the regular
    ideal tetrahedron has maximal hyperbolic volume" -- the latter is the former
    ONLY modulo T2.
  * **`qou-7y3g` is NOT closed.**  That bean wants `Vol(4₁) = 2 × V_tet` as a
    statement about the manifold's volume.  What lands here is the `V_tet` side:
    the maximum value is exactly `Cl₂(π/3)`, so `2 × (the max) = 2 Cl₂(π/3)`,
    the number the bean records numerically.  The bridge from "the manifold's
    volume" to "twice this maximum" is the geometric content, untouched.
  * **`qou-krvm` (iv) is NOT discharged** -- see the sibling file's header.
  * **Nothing wired.**  No mass, binding, or substrate claim.

  Archimedean (ℝ): ordering, `sin`, `cos`, `log` -- §7c.

  -- Ref: [milnor1982] Hyperbolic geometry: the first 150 years (the regular
  --      ideal simplex maximises volume)
  -- Ref: [leitner2026] beans qou-idvt (T4), qou-7y3g

-/

/-!

The earlier steps of this file are a chain of modules under `LobachevskyMaximum/`, one
archimedean step each (issue #12834).

Archimedean step: T1 volChart_max_value
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **The maximum VALUE is exactly `Cl₂(π/3)`.**

`qou-7y3g` records `Vol(4₁) = 2 × V_tet` numerically with
`V_tet = Cl₂(π/3)`; this supplies the `V_tet` side exactly.  The bridge to the
manifold's volume is the geometric content and is NOT supplied. -/
theorem volChart_max_value :
    volChart ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) = Cl_2 (Real.pi / 3) := by
  have hval : volChart ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ)
      = 3 * (Cl_2 (2 * (Real.pi / 3)) / 2) := by
    unfold volChart Lob
    rw [show Real.pi - Real.pi / 3 - Real.pi / 3 = 2 * (Real.pi / 3) / 2 * 2 - Real.pi / 3
      by ring]
    ring_nf
  rw [hval, three_Lob_pi_div_three]

end IdealTetrahedronConcavity
