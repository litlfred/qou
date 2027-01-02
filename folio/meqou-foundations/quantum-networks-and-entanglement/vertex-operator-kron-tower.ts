import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-operator-kron-tower",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.vertex_operator_kron_tower" },
  title: "The vertex operator on the Kron tower: exact through old strands, a defect on the new strand",
  uses: ["def:vertex-operator", "def:electrical-network", "prop:kron-reduction"],
  cites: ["dorfler-bullo2013", "jones1983"],
  proofs: ["prf:vertex-operator-kron-tower"],
  tags: ["vertex-operator", "kron-reduction", "tower-graph", "conditional-expectation", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.vertex_operator_kron_tower. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-12-10",
      body:
        "Owner card 2026-12-10, \"B: Kron tower with defect\". Lean, sorry-free, ring-first: item 1 " +
        "`QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.mode_zero_elim` (new); item 2 reuses `MathlibExt/Electrical/MarkovKron.lean` " +
        "(`newStrand_pivot_mul_inv`, `condExp_newStrand_moments`, `peeled_pivot_defect`, `peeled_pivot_inv_iff`, `markov_defect_factor`), item 3 " +
        "`MathlibExt/Electrical/MarkovKronLadder.lean` (`defect_factor_eq`). The existence of the " +
        "conditional expectation for the Hecke tower at general rank is an input, as in MarkovKron.",
    },
  ],
});
