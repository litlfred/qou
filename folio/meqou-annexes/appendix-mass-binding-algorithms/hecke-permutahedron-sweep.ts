import { algorithm } from "../../schema/builders";

export default algorithm({
  label: "alg:hecke-permutahedron-sweep",
  title:
    "Hecke Right Multiplication as a Permutahedron Edge Sweep ($\\mathcal{L}_0$)",
  uses: ["meqou-foundations:def:hecke-normal-form", "alg:hecke-gs-monotone-transfer"],
  cites: ["iwahori1964", "bokut2001", "kangleeleeoh2002"],
  lean: {
    ref: "qou:QOU.GrobnerShirshov.FlagPanel.panel_quadratic",
    validation: "not_checked",
  },
  computation: {
    engine: "python+rust",
    script: "crates/gs-basis/examples/dense_permutahedron_bench.rs",
    witness: [
      "computations/probes/permutahedron_sweep/dense-permutahedron-sweep.witness.json",
      "computations/probes/permutahedron_sweep/flag-graph-gs.witness.json",
    ],
    status: "verified",
  },
  tags: ["mba", "groebner-shirshov", "permutahedron", "flag-graph", "graph-rewriting"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Verification witnesses: `dense-permutahedron-sweep.witness.json` and `flag-graph-gs.witness.json`." },
    {
      kind: "note",
      date: "2026-11-29",
      body:
        "Provenance. Implementation `crates/gs-basis/src/hecke_dense.rs` (`DensePermutahedron`), PR #10380, merged as 75ca9746d6c5a0783d60a5b95f2c7ac5e040d0bd. Lean `QOU/GrobnerShirshov/FlagPanelQuadratic.lean` (`clique_adj_sq`, `panel_quadratic`, `twistEdge_sq`, `twistEdge_mul`) and `ElectricalTL.lean`, PR #10381, merged as 5dedf117a. Benchmark witness from `cargo run --release -p gs-basis --example dense_permutahedron_bench`; flag-graph check from `computations/probes/permutahedron_sweep/flag_graph_gs_check.py` (exact integers). Issue #10379; beans qou-86d0 (port to hecke-engine), qou-q3em (annex figures), qou-ebld (exposition) under epic qou-tpzf. Owner request 2026-11-29: 'make sure to update algorithms (with provenance) in annex'.",
    },
  ],
});
