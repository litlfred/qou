import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-hecke-plancherel-weights",
  renamedFrom: ["prop:plancherel-weight-boundedness"],
  title: "Plancherel rank sum and boundedness for a split Hecke algebra over a commutative ring",
  lean: {
    ref: "qou:QOU.SchurWeyl.SplitTraceWeights.hecke_plancherel",
    validation: "leanok",
  },
  uses: ["prop:hecke-separable-quantum-integers"],
  proofs: ["prf:split-hecke-plancherel-weights"],
  cites: ["geckpfeiffer2000", "wedderburn1908"],
  tags: ["plancherel", "boundedness", "probability-distribution", "wedderburn", "ring-first"],
});
