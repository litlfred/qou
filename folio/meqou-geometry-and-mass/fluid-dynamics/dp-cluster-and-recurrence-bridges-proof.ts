import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dp-cluster-and-recurrence-bridges",
  title: "Proof of the divided-power recurrence, cumulant, torsion, and Habiro jet bridges",
  of: "thm:dp-cluster-and-recurrence-bridges",
  uses: ["thm:dp-cluster-and-recurrence-bridges", "thm:dp-generating-functions-and-cumulants"],
});
