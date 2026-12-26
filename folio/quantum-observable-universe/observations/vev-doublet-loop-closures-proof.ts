import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vev-doublet-loop-closures",
  of: "prop:vev-doublet-loop-closures",
  title: "Proof that the doublet loop has two closures",
  uses: ["prop:vev-doublet-loop-closures"],
  lean: { ref: "qou:QOU.StandardModel.VevPivotalTwist.twisted_loop_eq_eps" },
});
