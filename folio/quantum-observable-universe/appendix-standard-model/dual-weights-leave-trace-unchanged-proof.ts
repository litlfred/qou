import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dual-weights-leave-trace-unchanged",
  of: "prop:dual-weights-leave-trace-unchanged",
  title: "Proof of on three strands, replacing every Cartan weight by its dual leaves the weighted trace of every braid word unchanged, sector by sector",
  lean: { ref: "qou:QOU.StandardModel.AntiparticleDualWeightTrace.trace_dual_sector" },
  uses: ["prop:dual-weights-leave-trace-unchanged"],
});
