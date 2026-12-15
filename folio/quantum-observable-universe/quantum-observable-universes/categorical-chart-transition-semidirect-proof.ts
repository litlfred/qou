import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-chart-transition-semidirect",
  title: "Proof that the chart-transition group is a semidirect product",
  uses: ["prop:categorical-chart-transition-semidirect", "prop:categorical-coordinate-ring"],
});
