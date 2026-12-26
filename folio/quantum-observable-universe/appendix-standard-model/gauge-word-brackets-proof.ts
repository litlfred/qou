import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-word-brackets",
  of: "prop:gauge-word-brackets",
  title: "Proof of brackets of single-pair gauge words are scalar multiples of the generator bracket, and a cyclic trace kills the triple vertex when the outer word commutes with an inner one",
  lean: { ref: "qou:QOU.StandardModel.GaugeSelfCouplingBracket.wwgamma_reduces" },
  uses: ["prop:gauge-word-brackets"],
});
