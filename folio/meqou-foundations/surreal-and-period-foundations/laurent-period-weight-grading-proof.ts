import { proof } from "../../schema/builders";

export default proof({
  label: "prf:laurent-period-weight-grading",
  renamedFrom: ["prf:period-weight-grading"],
  proves: "prop:laurent-period-weight-grading",
});
