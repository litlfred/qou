import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hund-from-positive-repulsion",
  of: "prop:hund-from-positive-repulsion",
  title: "Proof that a positive repulsion gives Hund's filling rule",
  lean: { ref: "qou:QOU.Molecular.HundFromPositiveRepulsion.energy_eq_paired" },
  uses: ["prop:hund-from-positive-repulsion"],
});
