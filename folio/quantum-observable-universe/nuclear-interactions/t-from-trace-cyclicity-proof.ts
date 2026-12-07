import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t-from-trace-cyclicity",
  of: "prop:t-from-trace-cyclicity",
  title: "Proof that word reversal preserves every trace on the Hecke algebra",
  uses: ["prop:t-from-trace-cyclicity"],
  cites: ["geckpfeiffer2000", "jones1987"],
  lean: { ref: "qou:QOU.BraidsAndKnots.TFromTraceCyclicityAll.markovTrace_orientationReversal" },
});
