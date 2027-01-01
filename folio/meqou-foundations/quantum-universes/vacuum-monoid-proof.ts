import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-monoid",
  title: "Proof that closed diagrams commute and act on every hom-set",
  uses: ["prop:vacuum-monoid", "def:rigid-monoidal-category"],
});
