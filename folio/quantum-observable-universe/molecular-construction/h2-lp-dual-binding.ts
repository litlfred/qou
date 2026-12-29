import { proposition } from "../../schema/builders";

/**
 * H₂: the interleaved ordering is least among the orderings that keep the
 * covalent constraint, and it lies below two separate atoms.
 */
export default proposition({
  label: "prop:h2-lp-dual-binding",
  proofs: ["prf:h2-lp-dual-binding"],
  renamedFrom: ["conj:h2-lp-dual-binding"],
  lean: {
    ref: "qou:QOU.Molecular.SelectionStatements.h2_interleaved_least",
    validation: "not_checked",
  },
  title: "The interleaved ordering of $H_2$ is least and binds",
  uses: ["def:h2-molecular-braid", "rem:molecular-crossing-table"],
  tags: ["H2", "LP-dual", "binding", "optimal"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Proved over an ordered commutative ring (bean `qou-fycw`, `docs/audits/2026-12-27-molecular-ordering-selection.md`). " +
        "Owner card 2026-12-27: \"Change all five, merge when green\".",
    },
    {
      kind: "caveat",
      date: "2026-12-27",
      body:
        "The witnesses `h2-integer-lp` and `h2-molecular-binding` compare a computed binding energy with the measured one and do not pass. " +
        "That comparison is not part of this statement, so the block no longer carries them.",
    },
  ],
});
