import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-stable-sublattice-ranks",
  title: "Ranks of S5-stable lattices in the homology of Bring's surface are multiples of 4",
  lean: { ref: "qou:QOU.ShellCondensation.BringLatticeRanks.four_dvd_finrank_of_isotypic" },
  proofs: ["prf:bring-stable-sublattice-ranks"],
  uses: ["prop:ckm-fibre-is-h1-multiplicity-plane"],
  tags: ["brings-surface", "magic-numbers", "period-lattice"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, q-difference cluster). Lean, sorry-free: `BringLatticeRanks.finrank_dvd_of_isotypic` (every submodule of an isotypic module has rank divisible by the rank of the type) and its case `four_dvd_finrank_of_isotypic`, stated for an abstract semisimple module. That the homology of Bring's surface is such a module enters as the hypothesis; `bring_H1_character` checks the characters of S5 from the given numbers of fixed points, and `magic_not_four_dvd` the four magic numbers. The author note of 2026-11-28 on conj:magic-numbers-bring said that the first form of the conjecture allows any rank; this is corrected there." },
  ],
});
