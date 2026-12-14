import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-operator-tower-graph",
  of: "prop:vertex-operator-tower-graph",
  title: "Proof of the tower-graph proposition",
  uses: ["prop:vertex-operator-tower-graph", "prop:vertex-operator-path-action", "thm:jones-markov-trace"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerStar.star_formula" },
});
