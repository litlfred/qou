import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-no-hidden-label",
  label: "prf:sm-no-hidden-label",
  title: "Proof that the neutrino carries no hidden label",
  lean: { ref: "qou:QOU.NeutrinoFromStrands.no_hidden_label", validation: "leanok" },
  uses: ["prop:sm-no-hidden-label", "meqou-foundations:def:universal-frame"],
});
