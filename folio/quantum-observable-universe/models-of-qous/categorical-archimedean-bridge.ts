import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-archimedean-bridge",
  lean: { ref: "qou:QOU.categorical_archimedean_bridge",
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
    "ex:brings-surface",
    "ex:cosmological-limits",
    "ex:instanton",
    "ex:irreducible-connection",
    "ex:self-dual-curvature",
    "rem:c-aether-via-levi",
    "ex:reeb-decomposition",
    "rem:gr-aether-geometry",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration categorical_archimedean_bridge proves the commuting square only by projecting the field bridge of the structure CategoricalArchimedeanBridge, so it assumes the conclusion; the correspondence between $\\pi_V \\circ d$ and $\\varTheta \\wedge \\mathcal{L}_\\xi$ under $\\tau$ is not formalised." },
  ],
});
