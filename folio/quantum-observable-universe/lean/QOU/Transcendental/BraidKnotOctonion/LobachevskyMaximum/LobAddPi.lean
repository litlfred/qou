import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobPiSub

/-!
# `LobachevskyMaximum`, step 3 of 17: `Lob_add_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 Lob_add_pi
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### The two identities Milnor's volume proof actually consumes

Sourced from the Appendix of [milnor1982] (full text now in `library/`), which
states `Λ` is "odd, periodic of period π" and, in the orthoscheme computation,
substitutes `Λ(2a) = 2Λ(a) + 2Λ(a + π/2)` to reduce the value to `Λ(a)/2`.
Those are H4-4's inputs; both fall out of Clausen lemmas already in the tree.

Milnor's general multiplication identity `Λ(nθ) = n Σ_{k mod n} Λ(θ + kπ/n)` is
not proved here -- only the `n = 2` case below, which is what the volume proof
uses. The general case is `LobachevskyMultiplication.Lob_intCast_mul`. -/

/-- **`Λ` has period `π`** -- Milnor's Appendix, Lemma 1. Immediate from `Cl₂`'s
`2π`-periodicity, since `Λ(t) = Cl₂(2t)/2` doubles the argument. -/
theorem Lob_add_pi (t : ℝ) : Lob (t + Real.pi) = Lob t := by
  unfold Lob
  rw [show 2 * (t + Real.pi) = 2 * t + 2 * Real.pi by ring, Cl_2_add_two_pi]

end IdealTetrahedronConcavity
