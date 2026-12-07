import { proof } from "../../schema/builders";

export default proof({
  label: "prf:assembly-projector-exists",
  title: "Proof of Existence of the symmetric-block assembly projector",
  uses: [
    "prop:assembly-projector-exists",
    "def:molecular-assembly-projector",
    "def:parabolic-hecke-subalgebra",
  ],
  cites: ["wenzl1988"],
});
