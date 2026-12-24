import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-are-cells-corrected",
  title: "Proof of Theorem 5.7, corrected",
  of: "thm:fl-leaves-are-cells-corrected",
  uses: ["thm:fl-leaves-are-cells-corrected", "fl-spheroid-and-flag", "fl-matrix-subgroups"],
  cites: ["fothleitner2003"],
});
