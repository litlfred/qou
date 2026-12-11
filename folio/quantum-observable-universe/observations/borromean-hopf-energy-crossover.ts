import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated symbolically (owner card 2026-12-11, \"Apply all\"): V_B > 0 is a free parameter, parts (1)-(2) are the cleared equivalences (q^2+1)(q-1)^2 < 2 V_B q^3 and 2 V_B q^3 < 3(q^2+1)(q-1)^2, and the numbers at V_B = 7.32772 are an illustration only. The Lean ref now points to the proved theorem borromean_hopf_crossover_symbolic (ordered field, no division) instead of the unproved def borromean_hopf_energy_crossover, whose third conjunct asserted |E_D| > |E_B| unconditionally; that def is kept. Part (3) (compression energy) is not formalised.",
    },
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
  lean: { ref: "qou:QOU.Archimedean.borromean_hopf_crossover_symbolic",
    validation: "not_checked",
  },
  uses: ["def:hopf-diquark", "def:hadron"],
});
