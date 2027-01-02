import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strength-of-the-line",
  title: "Proof that binding the strands to the line fixes the strength of the line",
  of: "prop:strength-of-the-line",
  uses: ["prop:strength-of-the-line", "prop:matter-without-roots", "prop:sm-charge", "meqou-foundations:prop:elementary-strand-force", "rem:standard-model-strands-suffice", "meqou-foundations:def:bound-to-a-line"],
});
