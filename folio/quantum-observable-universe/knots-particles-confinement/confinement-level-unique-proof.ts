import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-level-unique",
  title: "Proof of the uniqueness of the confinement level",
  uses: ["prop:confinement-level-unique", "def:confinement-level"],
});
