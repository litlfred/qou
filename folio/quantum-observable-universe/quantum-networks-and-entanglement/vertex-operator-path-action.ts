import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-operator-path-action",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.path_action_every_item" },
  title: "The vertex operator on the Bratteli graph: modes act level by level, with Markov weights on the edges",
  uses: ["def:vertex-operator", "thm:jones-markov-trace"],
  cites: ["goodman-delaharpe-jones1989", "wenzl1988", "murphy1992"],
  proofs: ["prf:vertex-operator-path-action"],
  tags: ["vertex-operator", "bratteli-graph", "tower-graph", "conditional-expectation", "quantum-dimension"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.path_action_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    {
      kind: "status",
      date: "2026-12-10",
      body:
        "Owner card 2026-12-10, \"A: Bratteli path action\". Lean, sorry-free, ring-first (T2): " +
        "`QOU/QuantumObservableUniverses/VertexOperatorTowerGraph.lean` (`mode_eq_left_mul`, " +
        "`bratteli_edge_weights`) on `VertexOperatorModes.lean` (`mode_mul_right`). The path " +
        "(cell) modules of the Bratteli graph are cited (Murphy 1992; Goodman, de la Harpe and " +
        "Jones 1989), not formalised. Tracking for the general level: qou-vtg1.",
    },
  ],
});
