import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from prop: to rem: and false entries corrected (owner card 2026-12-07, 'Draft all fixes as PRs'). Corrected: R1 preserves the link type and hence the volume (was 'changes'); R1 on a closed braid is Markov stabilisation, so its algebra entry now says so; the 'R2 (q-deformed)' row is the Hecke quadratic relation, an identity in H_A(q), so it is relabelled and its trace entry is 'preserved' (was 'changes'); Markov II multiplies the trace by z or by z - (q - q^-1) depending on the sign. The sector columns are bookkeeping of the action model and are not proved, so the table is a remark. The skein row keeps the normalisation of def:crossing-energy, which differs from the Hecke normalisation of the other rows; reconciling them is left to the owner. The Lean file is a placeholder class; the ref is kept." },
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
