import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garsia-procesi-springer",
  of: "thm:garsia-procesi-springer",
  title: "Proof that the Garsia–Procesi ring carries Springer's representation",
  uses: ["thm:garsia-procesi-springer", "meqou-foundations:prop:nilpotent-fixed-flag-point-count", "thm:specht-module-recognition"],
  lean: { ref: "qou:QOU.Springer.springer_gp_ring" },
});
