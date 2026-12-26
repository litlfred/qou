import { proof } from "../../schema/builders";

export default proof({
  label: "prf:string-tension-u-adic-order",
  of: "prop:string-tension-u-adic-order",
  title: "Proof of the string tension is an integer u-adic order: one per plaquette, eight in twist units for the fundamental",
  lean: { ref: "qou:QOU.StandardModel.ColourStringTensionValuation.natTrailingDegree_strongCouplingSum" },
  uses: ["prop:string-tension-u-adic-order"],
});
