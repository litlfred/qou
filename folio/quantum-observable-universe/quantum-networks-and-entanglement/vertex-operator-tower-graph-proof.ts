import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-operator-tower-graph",
  of: "prop:vertex-operator-tower-graph",
  title: "Proof of the tower-graph proposition",
  uses: ["prop:vertex-operator-tower-graph", "prop:vertex-operator-path-action", "thm:jones-markov-trace"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerStar.star_formula" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The steps are checked in Lean as `pivot_on_block`, `block_pivot_inverse`, `expect_central_commutes`, `blockCentreScalar_of_endBlock`, `edge_weight_exists`, `star_formula` and `edge_weight_mul_markov`." },
  ],
});
