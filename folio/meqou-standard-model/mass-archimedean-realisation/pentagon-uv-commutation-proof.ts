import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pentagon-uv-commutation",
  title: "Proof that the jet grading, and not the descent, gives the pentagon $q$",
  uses: ["prop:pentagon-uv-commutation"],
});
