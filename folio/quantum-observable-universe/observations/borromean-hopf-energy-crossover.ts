import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration borromean_hopf_energy_crossover is a definition of the three-part claim as a proposition over a context with opaque $V_B$ and energy comparison; it is not proved." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:borromean-hopf-energy-crossover",
  renamedFrom: ["prop:borromean-hopf-energy-crossover"],
  title:
    "Energy crossover between Borromean and Hopf-diquark phases",
  tags: [
    "borromean",
    "hopf",
    "diquark",
    "energy-crossover",
    "critical-density",
    "phase-transition",
    "color-superconductivity",
  ],
  lean: { ref: "qou:QOU.Archimedean.borromean_hopf_energy_crossover",
    validation: "not_checked",
  },
  uses: ["def:hopf-diquark", "def:hadron"],
});
