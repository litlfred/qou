import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-nucleon-trace-mirror",
  of: "prop:two-nucleon-trace-mirror",
  title: "Proof: Mirror symmetry of the traces over two nucleon labels, and their range",
  uses: ["prop:two-nucleon-trace-mirror"],
  lean: { ref: "qou:QOU.QBeta.PairTermSectorSymmetry.readout_sectorSymm" },
});
