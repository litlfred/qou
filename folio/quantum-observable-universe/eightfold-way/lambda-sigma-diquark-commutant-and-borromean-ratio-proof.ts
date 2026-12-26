import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lambda-sigma-diquark-commutant-and-borromean-ratio",
  of: "prop:lambda-sigma-diquark-commutant-and-borromean-ratio",
  title: "Proof of the diquark commutant and the Borromean-to-one-crossing ratio",
  uses: ["prop:lambda-sigma-diquark-commutant-and-borromean-ratio"],
  lean: { ref: "qou:QOU.EightfoldWay.LambdaSigmaTwoChannelBracketAndUSpinSynthesis.diquark_projectors_linear_independent" },
});
