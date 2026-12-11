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
  tracking: ["qou-x7wk"],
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
    {
      kind: "status",
      date: "2026-12-11",
      body: "Superseded variants removed (owner card 2026-12-11, \"Apply all\"): the statement and the proof each held two back-to-back variants; the first (realisation hypothesis on the weight decomposition) went to fsh-guts (superseded-variants/models-of-qous, bin commit 25d551cdc8f) and the current one (contact projections, derived tau ∘ pi_V) stays. The Lean does not encode the result: formalisation bean qou-x7wk.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration categorical_archimedean_bridge proves the commuting square only by projecting the field bridge of the structure CategoricalArchimedeanBridge, so it assumes the conclusion; the correspondence between $\\pi_V \\circ d$ and $\\varTheta \\wedge \\mathcal{L}_\\xi$ under $\\tau$ is not formalised." },
  ],
});
