import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-network-trace-lower-bound",
  title: "A network of nucleons with cup–cap bonds and at most one bond per strand keeps a definite share of the free trace at $q = 1$",
  lean: { ref: "qou:QOU.Nuclear.BondNetwork.bond_network_every_item" },
  proofs: ["prf:bond-network-trace-lower-bound"],
  uses: ["prop:bonded-tree-trace"],
  tags: ["nuclear-binding", "bond-network", "classical-limit", "bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.BondNetwork.bond_network_every_item (QOU/Nuclear/BondNetworkEveryItem.lean); before, it named traceT_lower only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `BondNetwork.traceT_eq'` and `traceT_free` (part a), `traceT_lower` and `two_mul_bonds_le` (b, with `exists_removal`), `N_tetra` and `tetra_trace_neg` (c). `traceT_eq` gives 2^A Z = 2^(E+F) N over every commutative ring. `BondNetworkReadout` replaces the logarithm by order statements on powers." },
  ],
});
