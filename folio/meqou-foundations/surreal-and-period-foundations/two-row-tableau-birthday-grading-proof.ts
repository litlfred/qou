import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-tableau-birthday-grading",
  renamedFrom: ["prf:tableau-birthday-grading"],
  proves: "prop:two-row-tableau-birthday-grading",
});
