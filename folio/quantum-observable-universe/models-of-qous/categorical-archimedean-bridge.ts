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
    { kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. The hypothesis earlier read: \"with :refterm[weight decomposition]{#weight-decomposition} $\\pi_H, \\pi_V$ [...] Assume that the realisation carries the weight decomposition to the contact splitting $\\Omega^k(M) = \\Omega^k_H(M) \\oplus \\varTheta \\wedge \\Omega^{k-1}_H(M)$, where $\\Omega^k_H(M) = \\{\\alpha : \\iota_\\xi\\alpha = 0\\}$; that is, $\\tau \\circ \\pi_V = (\\varTheta \\wedge \\iota_\\xi) \\circ \\tau$.\" With $\\pi_V$ the contact projection, $\\tau \\circ \\pi_V = (\\varTheta \\wedge \\iota_\\xi) \\circ \\tau$ follows from $\\tau$ carrying the Reeb data to the Reeb data compatibly with wedge, contraction and $d$, which is now the hypothesis." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration categorical_archimedean_bridge proves the commuting square only by projecting the field bridge of the structure CategoricalArchimedeanBridge, so it assumes the conclusion; the correspondence between $\\pi_V \\circ d$ and $\\varTheta \\wedge \\mathcal{L}_\\xi$ under $\\tau$ is not formalised." },
  ],
});
