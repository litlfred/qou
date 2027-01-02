import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-archimedean-bridge",
  lean: { ref: "qou:QOU.categorical_archimedean_bridge_square",
    validation: "not_checked",
  },
  title: "Categorical--geometric correspondence",
  tags: ["bridge", "fibre-functor", "contact-geometry"],
  uses: [
    "def:spatial-realization-functor",
    "def:categorical-q-ext-deriv",
    "def:categorical-reeb",
  ],
  proofs: ["prf:categorical-archimedean-bridge"],
  examples: [
    "ex:calabi-yau",
    "ex:ale",
    "meqou-geometry-and-mass:ex:brings-surface",
    "ex:cosmological-limits",
    "ex:instanton",
    "ex:irreducible-connection",
    "ex:self-dual-curvature",
    "rem:c-aether-via-levi",
    "ex:reeb-decomposition",
    "rem:gr-aether-geometry",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `categorical_archimedean_bridge_square` derives the statement from its hypotheses: forms are modules over a commutative ring, $\\tau$ is linear and intertwines $d$, $\\iota_\\xi$ and wedging with the contact form, and $\\mathcal{L}_\\xi$ satisfies Cartan's formula. It proves $\\tau \\circ \\pi_V = (\\varTheta \\wedge \\iota_\\xi) \\circ \\tau$, the commuting square, the Cartan rewriting of the bottom arrow, and on horizontal images the arrow $\\varTheta \\wedge \\mathcal{L}_\\xi$ and the image of $d_q$, with the coefficients $q^{-1}$ and $1 - q^{-1}$ as ring elements. The older `categorical_archimedean_bridge`, which assumed the square as a structure field, stays in the file and is no longer the linked declaration." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-archimedean-bridge-0.svg", blockIndex: 0, hash: "0757ac995174" },
  ],

});
