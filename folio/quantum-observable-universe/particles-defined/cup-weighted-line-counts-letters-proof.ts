import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cup-weighted-line-counts-letters",
  of: "prop:cup-weighted-line-counts-letters",
  title: "Proof of on the cup-weighted line the first-order trace counts letters, so it depends on the written word and the line is not a braid representation at first order",
  lean: { ref: "qou:QOU.StandardModel.CupLineWordArtefacts.trace_F_letters" },
  uses: ["prop:cup-weighted-line-counts-letters"],
});
