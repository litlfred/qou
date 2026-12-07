import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:tilting-module-rigidity",
  renamedFrom: ["lem:tilting-module-rigidity"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Demoted from lem: to conj: (owner card 2026-12-07, 'Draft all fixes as PRs'). The statement does not fix which spectrahedron, which tilting category, or what 'uniquely determined by tilting modules' means, and the Lean lemma closes from the class field module_forces_words, which is the claim. A precise statement is for the owner; the Lean ref is kept." },
  ],
  title: "Tilting module rigidity",
  lean: {
    ref: "qou:QOU.Archimedean.tilting_module_rigidity",
    validation: "not_checked",
  },
  tags: [
    "cemetery-group",
    "tilting-module",
    "rigidity",
  ],
  uses: ["prop:spectrahedral-phase-collapse"],
});
