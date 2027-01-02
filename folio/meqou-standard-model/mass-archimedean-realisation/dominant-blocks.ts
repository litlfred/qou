import { definition } from "../../schema/builders";

export default definition({
  label: "def:dominant-blocks",
  defines: ["trace-dominant-block", "psd-dominant-block"],
  title: "Trace-dominant and PSD-dominant blocks, and the nuclear braid",
  lean: { ref: "qou:QOU.BraidKnot.BlockLowerBound.IsPSDDominant", validation: "leanok" },
  uses: ["meqou-foundations:prop:murphy-basis", "meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition", "def:atom-word"],
  cites: ["mathas1999"],
  tags: ["hecke-algebra", "wedderburn-decomposition", "markov-trace", "psd-cone", "atom-braid"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: `BlockLowerBound.IsTraceDominant`, `LowerBound`, `IsPSDDominant`, `Crossing`, and `NucleusTraceOrthogonality.nucleusElt` for the nuclear braid. The word is the canonical atom braid of the compute code (word of 2026-09-05), with the weight t = 1/2 + delta/4 of the colour-weighted bond left as a parameter in [0, 1]. The Lean generators sigma_i satisfy (sigma_i - q^2)(sigma_i + 1) = 0, and g_i = q^(-1) sigma_i." },
  ],
});
