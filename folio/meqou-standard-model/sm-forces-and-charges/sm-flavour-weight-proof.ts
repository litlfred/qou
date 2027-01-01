import { proof } from "../../schema/builders";

export default proof({
  of: "cor:sm-flavour-weight",
  label: "prf:sm-flavour-weight",
  title: "Proof of the flavour weight of the sixteen states",
  lean: { ref: "qou:QOU.StandardModel.FlavourWeightFromStrands.flavour_weight_from_strands", validation: "leanok" },
  uses: ["cor:sm-flavour-weight", "meqou-foundations:prop:characters-and-weights"],
});
