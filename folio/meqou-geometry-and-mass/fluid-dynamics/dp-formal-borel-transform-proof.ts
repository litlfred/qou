import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dp-formal-borel-transform",
  renamedFrom: ["prf:formal-borel-divided-power-basis"],
  title: "Proof of the divided-power formal Borel basis isomorphism",
  of: "thm:dp-formal-borel-transform",
  uses: ["thm:dp-formal-borel-transform"],
});
