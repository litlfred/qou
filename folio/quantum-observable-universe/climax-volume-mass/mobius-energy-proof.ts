import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mobius-energy",
  title: "Proof of Categorical recovery of Möbius energy",
  uses: [
    "prop:mobius-energy",
    "lem:mobius-energy-frobenius-kernel",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The proof is conditional on the kernel lemma's two reductions and on the hypotheses (R) (the antipode self-pairing reproduces the arc-length subtraction up to a curve-independent term) and (N) (the trace and line-element factors give 1/4 |rho'(s)||rho'(t)| at q = 1). Lean `QOU.MassTheory.MobiusEnergy` carries the classical limit as the structure field `classicalLimit`, so it derives neither (R) nor (N)." },
  ],
  lean: { ref: "qou:QOU.MassTheory.MobiusEnergy",
    validation: "not_checked",
  },
});
