import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-transport-sign-twist",
  of: "prop:colour-transport-sign-twist",
  title: "Proof: a colour singlet carried with the strand sign-twists the flavour braiding",
  lean: { ref: "qou:QOU.EightfoldWay.ColourTransportSignTwist.trace_flavour_sub_twist" },
  uses: ["prop:colour-transport-sign-twist"],
});
