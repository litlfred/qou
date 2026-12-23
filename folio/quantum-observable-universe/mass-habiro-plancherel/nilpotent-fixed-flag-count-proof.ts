import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nilpotent-fixed-flag-count",
  title: "Proof: complete flags fixed by a nilpotent matrix",
  of: "prop:nilpotent-fixed-flag-count",
  uses: ["prop:nilpotent-fixed-flag-count"],
});
