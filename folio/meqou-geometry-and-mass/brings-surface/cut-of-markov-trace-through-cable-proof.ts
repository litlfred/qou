import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cut-of-markov-trace-through-cable",
  of: "prop:cut-of-markov-trace-through-cable",
  title: "Proof: The Markov trace cut through a cable of strands",
  uses: ["prop:cut-of-markov-trace-through-cable"],
  cites: ["jones1987", "ram2003"],
  lean: { ref: "qou:QOU.MassTheory.MTower.CableTransferCut.transfer_cut" },
});
