import { proof } from "../../schema/builders";

export default proof({
  label: "prf:self-crossings-and-odd-cycles",
  of: "prop:self-crossings-and-odd-cycles",
  title: "Proof: Components without net self-crossing have an odd number of strands",
  uses: ["prop:self-crossings-and-odd-cycles"],
  lean: { ref: "qou:QOU.MassTheory.NeutralWordOddCycles.odd_of_mem_cycleType" },
});
