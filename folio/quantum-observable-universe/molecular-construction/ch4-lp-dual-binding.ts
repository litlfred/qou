import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ch4-lp-dual-binding",
  proofs: ["prf:ch4-lp-dual-binding"],
  renamedFrom: ["conj:ch4-lp-dual-binding"],
  lean: {
    ref: "qou:QOU.Molecular.SelectionStatements.ch4_no_symmetric_ordering",
    validation: "not_checked",
  },
  title: "No strand ordering of $CH_4$ is symmetric in the hydrogens",
  uses: ["def:ch4-molecular-braid"],
  tags: ["CH4", "LP-dual", "tetrahedral", "S4-symmetry"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Replaces the conjecture that a symmetric ordering is the only minimiser, which is false (bean `qou-5mbg`, `docs/audits/2026-12-27-molecular-ordering-selection.md`). " +
        "Owner card 2026-12-27: \"Change all five, merge when green\".",
    },
  ],
});
