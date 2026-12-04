import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (physical model); VACUOUS-LEAN.** ρ_c, colour-tube overlap and CFL breaking are not defined. Lean `first_order_transition` is |1 − 0| = 1. \"μ̄ jumps, so the transition is first order\" is a non sequitur. Also conflicts with conj:borromean-quark (\"no diquark is stable\"). Topological facts quoted (lk, μ̄, Vol(𝓑₃) = 7.32772…) are correct. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "conj:color-superconductivity-borromean",
  title:
    "Color superconductivity as Borromean-to-Hopf topological reconfiguration",
  lean: {
    ref: "qou:QOU.Archimedean.first_order_transition",
    validation: "not_checked",
  },
  tags: [
    "tier:E",
    "color-superconductivity",
    "diquark",
    "cooper-pair",
    "borromean",
    "hopf",
    "CFL",
    "color-flavor-locking",
    "neutron-star",
  ],
  uses: [
    "prop:borromean-hopf-energy-crossover",
    "rem:deconfinement-golden-threshold",
    "conj:borromean-quark",
  ],
  cites: [
    "alford1999",
  ],
});
