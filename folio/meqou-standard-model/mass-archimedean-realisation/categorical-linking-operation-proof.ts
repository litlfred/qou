import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-linking-operation",
  of: "prop:categorical-linking-operation",
  title: "Proof: properties of the categorical linking operation",
  uses: ["prop:categorical-linking-operation", "meqou-foundations:prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.BraidsAndKnots.linking_operation_properties" },
});
