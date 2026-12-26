import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-braid-index-corollaries",
  of: "prop:jones-braid-index-corollaries",
  title: "Proof of Jones's Corollaries 9 and 11",
  uses: ["prop:jones-braid-index-corollaries", "prop:markov-theorem", "prop:jones-trace-form-nondegenerate"],
  cites: ["jones1985"],
  authorNotes: [
    { kind: "note", date: "2026-12-26", body: "The nondegeneracy step at the roots of unity is the Lean `QOU.LinkCarrier.eq_zero_of_trace_form` (lean/QOU/BraidsAndKnots/JonesPositiveRoot.lean), which takes an arbitrary `MarkovTower` over a domain; it compares that trace with the one built by `exists_markovTower` through `tau_mapTL_tower`. That comparison is the uniqueness of the Markov trace used in the narrative; uniqueness is not a block on main." },
  ],
  lean: { ref: "qou:QOU.LinkCarrier.jones_corollary_9",
    validation: "not_checked",
  },
});
