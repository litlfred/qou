import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:wenzl-qmn-synergy",
  title:
    "Wenzl-bridge + q-Murnaghan-Nakayama synergy: the character expansion of $\\mathrm{tr}_M$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.WenzlQmnSynergy.markov_trace_character_expansion",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:wenzl-level-two-markov-weight-formula"],
  proofs: ["prf:wenzl-qmn-synergy"],
  cites: ["wenzl1988", "halverson_ram_1998", "ram1991"],
  tags: [
    "wenzl-bridge",
    "q-murnaghan-nakayama",
    "markov-trace",
    "compute-speedup",
    "atom-knot-id",
    "synergy",
  ],
});
