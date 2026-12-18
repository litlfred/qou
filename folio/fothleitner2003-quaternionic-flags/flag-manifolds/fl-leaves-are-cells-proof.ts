import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-are-cells",
  title: "Proof of Theorem 5.7",
  of: "thm:fl-leaves-are-cells",
  uses: ["thm:fl-leaves-are-cells", "prop:fl-leaves-in-cells"],
  cites: ["fothleitner2003"],
});
