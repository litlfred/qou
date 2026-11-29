import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c), accompanied by generic field infrastructure in QOU.MathlibInfra.LorentzBoostPhase and QOU.Observations.DeBroglieBoostedReebPhase." },
    { kind: "note", date: "2026-11-28", body: "Provenance: de Broglie (1925, Ch. I, pp. 30-42, Ann. Phys. 10(3), 22-128, DOI 10.1051/anphys/192510030022) derives the relativistic phase-harmony wave omega_0 * gamma(t - v x / c^2) = (E t - p x)/hbar and wavelength lambda_dB = h / p from Lorentz boost of the rest-frame internal frequency omega_0 = m c^2 / hbar." },
  ],
  label: "def:double-slit-q-phase",
  defines: ["double-slit-q-phase"],
  lean: { ref: "qou:QOU.Experimental.double_slit_q_phase",
    validation: "not_checked",
  },
  title: "$q$-deformed path phase",
  uses: [
    "def:aether-parameter",
    "def:categorical-reeb",
    "def:categorical-q-ext-deriv",
    "def:quantum-planck-constant",
    "rem:meridian-exceptional-divisor-note",
    "rem:q-laplacian-expansion",
  ],
  cites: [
    "debroglie1925",
    "bach2013",
  ],
  tags: ["double-slit", "phase", "q-deformation", "interference", "de-broglie"],
});
