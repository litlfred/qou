import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-bond-cycle-negative-trace",
  of: "prop:closed-bond-cycle-negative-trace",
  title: "Proof: A bond that closes a cycle can make the trace of a bonded word negative",
  uses: ["prop:closed-bond-cycle-negative-trace"],
  lean: { ref: "qou:QOU.Nuclear.BondWordReadingsTrace.tr_ggE_neg" },
});
