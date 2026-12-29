import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tangent-tower-evaluation",
  title: "Proof that natural evaluations of the constant lift are concentrated at level zero",
  uses: ["prop:tangent-tower-evaluation"],
});
