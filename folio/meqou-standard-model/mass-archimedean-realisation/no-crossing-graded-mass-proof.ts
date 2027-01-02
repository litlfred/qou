import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-crossing-graded-mass",
  title: "Proof that crossings do not multiply the mass",
  uses: ["prop:no-crossing-graded-mass", "meqou-geometry-and-mass:prop:log-mass-slope-not-volume"],
});
