import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: QOU.CategoricalDqSquared.categorical_dq_squared proves the expansion over any commutative ring $R$ for $R$-linear endomorphisms $d$, $\\pi_V$ of an $R$-module with $d^2 = 0$; categorical_dq_squared_vanishes proves both vanishing cases. The contact-projection reading of $\\pi_V$ is not used." },
  ],
  label: "prop:categorical-dq-squared",
  lean: { ref: "qou:QOU.CategoricalDqSquared.categorical_dq_squared",
    validation: "not_checked",
  },
  title: "The square of $d_q$ and its vanishing cases",
  tags: ["exterior-derivative", "deformation"],
  uses: ["def:aether-parameter", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-dq-squared"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-dq-squared-0.svg", blockIndex: 0, hash: "fdcf22bc0345" },
  ],

});
