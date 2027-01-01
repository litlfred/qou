import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-is-two-colour-trace",
  title: "The mass is the coloured Jones polynomial at two colours",
  lean: { ref: "qou:QOU.MassTheory.ColouredTraceRingMass.mass_eq_colouredJones" },
  uses: ["def:mass-identity"],
  cites: ["murakami-murakami2001"],
  proofs: ["prf:mass-is-two-colour-trace"],
  tags: ["mass", "coloured-jones", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 19:27Z, \"Yes, Lean and the page text\". In `BraidKnotOctonion/ColouredTraceTwoColours.lean`: `jonesOp_two` (the crossing), `rep_two` (the representations), `tr_mul_tens` and `tr_loop` (the weight), `jonesFn_eq_colouredJones` (the framing-corrected form). In `QOU/MassTheory/ColouredTraceRingMass.lean`: `mass_eq_colouredJones` (the statement, with $c = n + 1$ and $u = [2]^{-1}$). In the Lean the number of components enters as the exponent $n + 1$; that it counts the components of the closure is part of the definition of the mass, not of the theorem. Compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters." },
  ],
});
