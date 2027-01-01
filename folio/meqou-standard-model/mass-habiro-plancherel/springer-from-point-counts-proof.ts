import { proof } from "../../schema/builders";

export default proof({
  label: "prf:springer-from-point-counts",
  title: "Proof: Springer's theorem for $GL_n$ from point counts",
  of: "thm:springer-from-point-counts",
  uses: ["thm:springer-from-point-counts", "prop:nilpotent-fixed-flag-count", "thm:specht-module-recognition", "prop:nilpotent-jordan-form-over-a-ring"],
});
