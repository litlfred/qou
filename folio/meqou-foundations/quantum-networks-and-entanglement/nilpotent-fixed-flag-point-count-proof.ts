import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nilpotent-fixed-flag-point-count",
  renamedFrom: ["prf:nilpotent-fixed-flag-count"],
  of: "prop:nilpotent-fixed-flag-point-count",
  title: "Proof: complete flags fixed by a nilpotent matrix",
  uses: ["prop:nilpotent-fixed-flag-point-count"],
});
