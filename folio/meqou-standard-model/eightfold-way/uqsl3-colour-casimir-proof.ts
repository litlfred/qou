import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uqsl3-colour-casimir",
  of: "prop:uqsl3-colour-casimir",
  title: "Proof of the colour quantum Casimir",
  uses: ["prop:uqsl3-colour-casimir"],
  lean: { ref: "qou:QOU.EightfoldWay.UqSl3Casimir.casX_E1" },
});
