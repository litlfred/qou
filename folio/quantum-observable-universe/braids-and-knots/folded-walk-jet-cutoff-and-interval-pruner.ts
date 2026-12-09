import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:folded-walk-jet-cutoff-and-interval-pruner",
  title:
    "Asymmetric folded-walk Hecke jet cutoff and sound ordered-ring Cauchy interval enclosure",
  cites: ["ram2006", "schwer2006", "kapovich-leeb-millson2008"],
  tags: [
    "hecke-algebra",
    "alcove-walk",
    "jet-cutoff",
    "interval-enclosure",
    "markov-trace",
    "weyl-chamber",
  ],
  proofs: ["prf:folded-walk-jet-cutoff-and-interval-pruner"],
  lean: {
    ref: "qou:QOU.PreTranscription.FoldedWalkJetCutoff.folded_walk_jet_cutoff_and_interval_pruner",
    validation: "leanok",
  },
  uses: [
    "thm:jones-markov-trace",
    "prop:trace-locality-meets-gs-non-locality",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Compute Accelerator 4 (qou-ca4f, parent qou-spz0): Stage-T2 pre-fibre formalization in QOU/PreTranscription/FoldedWalkJetCutoff.lean (0 sorry, 0 custom axioms, 0 classical, 0 Matrix, 0 ModuleCat, 0 Field, 0 field_simp, 0 Real imports), including folded_walk_damping_ratio, folded_walk_term_refactor, foldedWalkPruned_exact_in_jet_ring, folded_walk_cauchy_tail_bound, s12_trivial_sector_refutes_unit_trace_bound, and CandidateKite.checkAdmissible; backed at 85 dps by computations/hecke/folded_walk_jet_engine.py and folded-walk-jet-engine.witness.json.",
    },
  ],
});
