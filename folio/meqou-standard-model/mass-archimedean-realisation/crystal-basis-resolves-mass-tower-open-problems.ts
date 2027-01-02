import { remark } from "../../schema/builders";

export default remark({
  label: "rem:crystal-basis-resolves-mass-tower-open-problems",
  renamedFrom: ["prop:crystal-basis-resolves-mass-tower-open-problems", "conj:crystal-basis-resolves-mass-tower-open-problems"],
  title:
    "Crystal-basis correspondence (Brundan-Kleshchev + Type-B folding) reduces three mass-tower open problems to crystal-graph combinatorics",
  uses: [
    "meqou-geometry-and-mass:prop:lusztig-canonical-basis-q-eq-1",
  ],
  cites: [
    "brundankleshchev2009",
    "kashiwara1991",
    "khovanovlauda2009",
    "lecouvey2007",
    "mayer1949",
  ],
  tags: [
    "crystal-basis",
    "klr-algebra",
    "kashiwara-crystal",
    "brundan-kleshchev",
    "type-b-folding",
    "kazhdan-lusztig",
    "chirality-factor",
    "term-7",
    "z-habiro",
    "open-problem-reduction",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.crystal_basis_reduction",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Now a remark (owner card 2027-01-01, \"A Yes, one rule (Recommended)\"; conjecture backlog, epic qou-cj90): the text says that three problems reduce to crystal-graph computations, which is a programme and not a statement with a truth value. The cited Lean is not checked and proves none of the reductions. Earlier kind and notes: Recycle Bin, retired-blocks/conjecture-lot-2027-01-01." },
    { kind: "status", date: "2026-12-28", body: "`conj:kazhdan-lusztig-classical-limit` is retired. The part used here, the value of the Kazhdan–Lusztig basis at $q = 1$, is `prop:lusztig-canonical-basis-q-eq-1`, proved in Lean, and `uses` points there. The status of this block is unchanged: its reductions are still not proved." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:kazhdan-lusztig-classical-limit` (owner: propagation runs both ways). Flip back when `conj:kazhdan-lusztig-classical-limit` is proved." },
    {
      kind: "status",
      body:
        "**Structural reduction (sorry-free conditional).** This proposition does *not* close the four open problems. It reduces three of them — chirality, Term 7, z-Habiro — to finite-graph computations on Kashiwara crystals already documented in the repository. Each reduction is sorry-free conditional on the upstream Brundan-Kleshchev / Lecouvey conjectures; the residual open content is the explicit crystal-graph computation per problem.",
    },
  ],
});
