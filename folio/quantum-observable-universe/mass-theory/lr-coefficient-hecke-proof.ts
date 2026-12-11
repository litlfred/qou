import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lr-coefficient-hecke",
  title: "Proof of the Littlewood–Richardson rule for Iwahori–Hecke branching",
  uses: ["prop:lr-coefficient-hecke"],
  cites: ["wenzl1988", "geckpfeiffer2000", "ram1991", "macdonald1995"],
});
