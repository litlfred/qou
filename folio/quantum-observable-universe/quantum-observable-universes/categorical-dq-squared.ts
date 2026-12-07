import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The second paragraph earlier began \"Where $\\pi_V$ is the vertical projection $\\varTheta_A \\wedge \\iota_\\xi$ of the Reeb decomposition\"; it now reads \"Since $\\pi_V$ is the contact projection\", the conditional having been settled by the ruling." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:categorical-dq-squared",
  lean: { ref: "qou:QOU.categorical_dq_squared",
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
