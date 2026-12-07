import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "(Resolved 2026-12-07: QOU.CategoricalDqSquared.categorical_dq_squared now proves the expansion of d_q² over any commutative ring, and categorical_dq_squared_vanishes both vanishing cases.) Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:categorical-dq-squared",
  lean: { ref: "qou:QOU.CategoricalDqSquared.categorical_dq_squared",
    validation: "not_checked",
  },
  title: "The square of $d_q$ and its vanishing cases",
  tags: ["exterior-derivative", "deformation"],
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-dq-squared"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-dq-squared-0.svg", blockIndex: 0, hash: "fdcf22bc0345" },
  ],

});
