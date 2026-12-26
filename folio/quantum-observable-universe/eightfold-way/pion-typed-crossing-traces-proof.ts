import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pion-typed-crossing-traces",
  of: "prop:pion-typed-crossing-traces",
  title: "Proof of the pion typed-crossing traces",
  uses: ["prop:pion-typed-crossing-traces"],
  lean: { ref: "qou:QOU.EightfoldWay.PionTypedCrossing.zD_inv" },
});
