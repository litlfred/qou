import { remark } from "../../schema/builders";

export default remark({
  label: "rem:exclusion-forces-convention-d",
  title:
    "On the exclusion state space the Markov move forces the production trace",
  interprets: "rem:tl-is-the-xxz-chain",
  uses: ["rem:tl-is-the-xxz-chain"],
  cites: ["bufetov2020", "jones1985", "jimbo1986"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.HeckeASEP.markovPartialTrace_scalar_iff",
  },
  computation: {
    script: "computations/asep_hecke_probe.py",
    engine: "sympy",
    status: "verified",
  },
  tags: [
    "exclusion-process",
    "convention-d",
    "markov-trace",
    "spatially-one-dimensional",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-30", body: "Added on the owner's card choice 'Add the remark (Recommended)' (bean qou-asp1, epic qou-asep, PR #10498). Audit: docs/audits/2026-11-30-asep-hecke-exploration.md. Sufficiency of the weight (1, q^2) at every level was already proved in BraidKnotOctonion/TensorMarkovModel.lean (trace_markov); this remark adds the converse and the stochastic reading." },
  ],
});
