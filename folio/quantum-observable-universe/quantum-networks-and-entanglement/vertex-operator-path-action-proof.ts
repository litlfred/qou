import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-operator-path-action",
  of: "prop:vertex-operator-path-action",
  title: "Proof of the path-action proposition",
  uses: ["prop:vertex-operator-path-action", "def:vertex-operator", "thm:jones-markov-trace"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.path_action_every_item" },
});
