import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:reidemeister-action-table",
  renamedFrom: ["prop:reidemeister-action-table"],
  title:
    "Reidemeister moves on the categorical action: an accounting table",
  tags: [
    "reidemeister",
    "hecke-algebra",
    "lagrangian",
    "action",
    "writhe",
    "volume",
    "energy",
    "mass",
    "invariant",
  ],
  lean: { ref: "qou:QOU.MassTheory.reidemeister_action_table",
    validation: "not_checked",
  },
  uses: ["thm:markov-trace-factorization"],
});
