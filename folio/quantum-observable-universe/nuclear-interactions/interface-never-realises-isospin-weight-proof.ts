import { proof } from "../../schema/builders";

export default proof({
  label: "prf:interface-never-realises-isospin-weight",
  of: "cor:interface-never-realises-isospin-weight",
  title: "Proof that the interface never realises an isospin weight",
  uses: ["cor:interface-never-realises-isospin-weight", "prop:interface-band-between-isospin-weights"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.interface_never_equals_isospin_weight" },
});
