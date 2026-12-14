import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE; INTENT-MISMATCH.** \"Simultaneously determines nuclear shell structure and thermodynamic phase behaviour\" is not a mathematical statement. The displayed decomposition of V^{⊗n} into ℓ(λ) ≤ 2 blocks is quantum Schur–Weyl duality (Jimbo 1986), a theorem. The Lean proves the parity of an ad hoc polynomial A²+7A+5Z, unrelated to the title (sublimation). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "refined-framing", date: "2026-11-15", body: "Filed as a conjecture by owner ruling (2026-11-15): the claim that one Hecke decomposition determines both nuclear shell structure and thermodynamic phase behaviour is not proved. The Lean sibling proves only the parity count $n_K(\mathcal{A}(Z,N)) \equiv Z \pmod 2$ (`crossing_parity_eq_Z`), which is used by [rem:crossing-parity-test](#rem:crossing-parity-test)." },
  ],
  label: "conj:composite-crossing-parity",
  title: "Sublimation from shell-filling representation theory",
  tracking: ["qou-rfp0", "qou-3nva"],
  tags: [
    "sublimation",
    "shell-structure",
    "young-diagram",
    "hecke-representation",
    "phase-transition",
    "magic-numbers",
  ],
  lean: { ref: "qou:QOU.Information.crossing_parity_eq_Z",
    validation: "not_checked",
  },
  uses: [
    "def:borromean-quark",
    "prop:shell-structure-eigenvalues",
    "rem:noble-gas-characterization",
  ],
});
