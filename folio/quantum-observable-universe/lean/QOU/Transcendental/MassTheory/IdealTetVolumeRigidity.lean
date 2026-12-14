import QOU.Transcendental.MassTheory.IdealTetVolumeRigidity.EqDivMulBlochD

/-!
# Ideal-tetrahedron volume = a multiple of Bloch–Wigner, by rigidity (T2 route)

Categorify audit 2026-11-15, item 2. The T2 identity (`MostowIdealTetVolume`) is proved there
by integrating over the chimney, and its obtuse case by analytic continuation
(`TetVolAnalytic`). This file gives the other route: **any** function of the shape parameter
that has the three properties below is `c · D`, by PR #7946's rigidity theorem
(`blochSuslinRigidity_blochD`), and the constant is fixed by one value.

For the hyperbolic volume `V(z)` of the ideal tetrahedron with vertices `0, 1, z, ∞`, the three
inputs are geometric:

1. **Continuity** of `V` in `z` off `{0, 1}` (`hc`).
2. **Symmetries** (`hs`): `V(z̄) = −V(z)` (orientation reversal) and `V(1/z) = −V(z)` (the
   relabelling that inverts the shape parameter, with orientation).
3. **The five-term relation** (`h5`): the 2–3 move cuts one polytope into two tetrahedra or
   into three, so the signed volumes satisfy Suslin's relation. This uses only finite additivity
   and isometry invariance of volume.

**What is proved here.** The implication: (1)–(3) ⟹ `V = (V(i)/D(i))·D` on `ℂ ∖ {0,1}`,
acute and obtuse shapes at once, with no integral. **What is not proved here.** (1)–(3) for the
Lean hyperbolic volume: they are the remaining geometric propositions of this route, and none is
assumed as an axiom.

-- Ref: [leitner2026] /mnt/project-files/qou-categorify-audit/analytic-steps-ranked-2026-11-15.md item 2

The earlier steps of this file are a chain of modules under `IdealTetVolumeRigidity/`, one
archimedean step each (issue #12834).

Archimedean step: T1 eq_blochD_of_value_at_I
-/

namespace QOU.Archimedean.IdealTetVolumeRigidity

open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof

/-- **The calibrated form.** If moreover `V(i) = D(i)` (the regular ideal octahedron's
quarter, i.e. the right-angled shape), then `V = D` on `ℂ ∖ {0,1}`. -/
theorem eq_blochD_of_value_at_I (V : ℂ → ℝ) (hc : ContinuousOn V {0, 1}ᶜ)
    (hs : BlochSymmetric V) (h5 : SuslinFiveTerm V) (hI : V I = blochD I) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → V z = blochD z := by
  intro z h0 h1
  rw [eq_div_mul_blochD V hc hs h5 z h0 h1, hI, div_self blochD_I_pos.ne', one_mul]

end QOU.Archimedean.IdealTetVolumeRigidity
