import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy, \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\"), applying Carl's Jan 1 rule (ruling PR #22398): conjecture to remark, marked as a reading. A phase transition at a density rho_c has no defined object in the paper (rho_c, colour-tube overlap and CFL breaking are not defined), so the statement is a physical reading. The link invariants quoted (lk, mu-bar(123), Vol 7.32772) are known facts and stay as context; the sentence that the jump in mu-bar forces a first-order transition now reads as the reading it is. The vacuous Lean ref QOU.Archimedean.first_order_transition (|1 - 0| = 1) is dropped from the block; the Lean file stays. Pre-edit text in fsh-guts retired-text/habiro-plancherel-relabels-2027-01-01." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (physical model); VACUOUS-LEAN.** ρ_c, colour-tube overlap and CFL breaking are not defined. Lean `first_order_transition` is |1 − 0| = 1. \"μ̄ jumps, so the transition is first order\" is a non sequitur. Also conflicts with def:borromean-quark (\"no diquark is stable\"). Topological facts quoted (lk, μ̄, Vol(𝓑₃) = 7.32772…) are correct. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:color-superconductivity-borromean",
  renamedFrom: ["conj:color-superconductivity-borromean"],
  title:
    "Color superconductivity as Borromean-to-Hopf topological reconfiguration (a reading)",
  tags: [
    "tier:E",
    "reading",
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
    "rem:deconfinement-golden-threshold",
    "def:borromean-quark",
  ],
  cites: [
    "alford1999",
  ],
});
