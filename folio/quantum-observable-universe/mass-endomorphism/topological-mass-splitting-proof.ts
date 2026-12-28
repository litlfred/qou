import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-splitting",
  title: "Proof: the traces read the descended part, the form reads the rest",
  uses: ["prop:topological-mass"],
  lean: { ref: "qou:MathlibExt.AugmentedMassSplit.topological_mass_every_item" },
});
