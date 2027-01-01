import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "lean.ref now names a theorem about the Ocneanu Markov trace on the Hecke tower, over any commutative ring: it exists, is unique, and satisfies every trace row (bean qou-mybv). The old target `reidemeister_action_table` carried all seven rows as class fields. The sector and volume columns are not in Lean." },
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
  lean: { ref: "qou:QOU.MassTheory.Backing.BraidMoveTraces.reidemeister_trace_column",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/reidemeister-action-table-0.svg", blockIndex: 0, hash: "3a409e244182" },
  ],

});
