import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-level-exists",
  title: "Proof of Existence of the confinement level",
  uses: ["prop:confinement-level-exists", "def:confinement-level"],
});
