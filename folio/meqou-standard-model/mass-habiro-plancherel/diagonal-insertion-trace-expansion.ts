import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:diagonal-insertion-trace-expansion",
  title:
    "Tensor-picture diagonal-insertion expansion and $\\varepsilon$-adic jet truncation",
  lean: {
    ref: "qou:QOU.MassTheory.trace_insertion_truncation_mod_eps_pow",
    validation: "not_checked",
  },
  uses: [
    "meqou-geometry-and-mass:prop:markov-trace-frobenius-selection",
    "rem:categorical-trace-is-the-markov-trace",
  ],
  cites: ["jones1987", "reshetikhin-turaev1990"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/probes/interleaved_c2_c3_and_a5_a6_insertion_probe.py",
    witness:
      "computations/probes/interleaved-c2-c3-and-a5-a6-insertion-probe.witness.json",
    status: "verified",
  },
  tags: [
    "markov-trace",
    "diagonal-insertion",
    "jet-truncation",
    "hecke-algebra",
    "two-row-markov-trace",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Closes bean qou-qqm4 on the live interleaved nucleon braid words (`intra_order = borromean`). Formalised over arbitrary `[CommRing R]` (`q : Rˣ`, zero field division, zero Real/Complex imports) in `QOU/MassTheory/DiagonalInsertionExpansionCommRing.lean` (`rHeckeUnit_hecke_quad`, `qtrace_rHeckeUnit`, `diagPartUnit_eps_jet`, `prod_add_eq_sum_insertionWord`, `trace_insertion_truncation_mod_eps_pow`, `hbar_jet_cubic_from_eps`, `quotient_shift_identity`, `chain_over_atom_orders_two_and_three`). Reusable cycle-factorized engine in `computations/diagonal_insertion_trace_engine.py`.",
    },
  ],
});
