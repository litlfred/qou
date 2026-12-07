import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mobius-energy",
  title: "Proof of Categorical recovery of Möbius energy",
  uses: [
    "prop:mobius-energy",
    "lem:mobius-energy-frobenius-kernel",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Proof rewritten as conditional on the kernel lemma's two reductions and on two hypotheses named in the prose: (R) the antipode self-pairing reproduces the arc-length subtraction up to a curve-independent term, and (N) the trace and line-element factors give 1/4 |rho'(s)||rho'(t)| at q = 1. The earlier gauge-fixing step (SU(2) on the CP^1 fibre implies ambient Moebius invariance) and the Seifert-surface Euler-characteristic correction were dropped: the first does not follow, the second depends on the chosen surface. Lean `QOU.MassTheory.MobiusEnergy` carries the classical limit as the structure field `classicalLimit`, so it does not derive (R) or (N); the statement block now names (R), (N) and the kernel reductions as hypotheses." },
  ],
  lean: { ref: "qou:QOU.MassTheory.MobiusEnergy",
    validation: "not_checked",
  },
});
