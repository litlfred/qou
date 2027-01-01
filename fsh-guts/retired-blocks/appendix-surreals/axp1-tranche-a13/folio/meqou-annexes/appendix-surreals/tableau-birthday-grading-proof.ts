import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tableau-birthday-grading",
  of: "prop:tableau-birthday-grading",
  title: "Proof that the birthday grading of a tableau sum has one degree",
  uses: ["prop:tableau-birthday-grading", "prop:hoefsmit-is-surreal-construction"],
});
