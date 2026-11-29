import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `IdealKnotGas` is a structure carrying the gas data, not a theorem; the sibling theorems such as `ideal_gas_full` take the equation of state $P_qV_q = NT_q(1 + \\hbar_q^2\\langle\\mathfrak{S}_q\\rangle/[2]_q)$ as a hypothesis, so the equation of state for $N$ non-interacting particle knots is not derived." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:quantum-ideal-gas-law",
  title: "Quantum ideal gas law",
  tags: [
    "ideal-gas",
    "statistical-mechanics",
    "equation-of-state",
    "q-anomaly",
    "noether",
    "hydrogen",
  ],
  lean: { ref: "qou:QOU.Information.IdealKnotGas",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-pressure",
    "def:quantum-volume",
    "rem:noether-theorem-callout",
  ],
});
