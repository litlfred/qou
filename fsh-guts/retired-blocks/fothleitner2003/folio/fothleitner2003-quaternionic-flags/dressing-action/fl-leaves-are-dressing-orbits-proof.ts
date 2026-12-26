import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-are-dressing-orbits",
  title: "Proof of Theorem 7.2",
  of: "thm:fl-leaves-are-dressing-orbits",
  uses: ["thm:fl-leaves-are-dressing-orbits", "prop:fl-leaves-in-cells", "fl-bruhat-decomposition", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
