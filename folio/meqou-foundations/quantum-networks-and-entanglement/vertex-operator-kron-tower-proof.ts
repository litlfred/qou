import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-operator-kron-tower",
  of: "prop:vertex-operator-kron-tower",
  title: "Proof of the Kron-tower proposition",
  uses: ["prop:vertex-operator-kron-tower", "def:vertex-operator", "prop:kron-reduction"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.vertex_operator_kron_tower" },
});
