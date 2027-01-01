import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uqsl3-colour-ribbon-twist",
  of: "prop:uqsl3-colour-ribbon-twist",
  title: "Proof of the colour ribbon twist",
  uses: ["prop:uqsl3-colour-ribbon-twist"],
  lean: { ref: "qou:QOU.EightfoldWay.UqSl3.colour_ribbon_twist" },
});
