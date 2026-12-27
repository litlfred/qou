import { corollary } from "../../schema/builders";

export default corollary({
  tracking: ["qou-rsid"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "qou-rsid option A (owner card 2026-12-26): the periodic reading of the Reeb identification is refuted for algebraic Weil data. The Gelfond-Schneider theorem that it uses is proved in Lean (MathlibExt.GelfondSchneider.transcendental_cpow, #20539). Lean QOU/Transcendental/BringsSurface/ReebPeriodicGelfondSchneider.lean. The non-periodic identification stays open." },
    { kind: "status", date: "2026-12-18", body: "fix14 f6: the open Reeb identification (Lean class HasReebSpectralCoords, no instance) is now tracked by bean qou-rsid, successor of the completed qou-qspc (which built the carrier ReebSpectrum and the class). Citations in the statement, proof and Lean docstrings moved to qou-rsid." },
    { kind: "status", date: "2026-12-18", body: "Restale fix pass (owner standing rule 2026-12-11, rule 2: hidden hypothesis stated). The Reeb identification alpha_i = q^{rho_i} is now an explicit hypothesis of the statement (Lean class HasReebSpectralCoords, no instance, bean qou-qspc); the sum Re rho_i = 4 is item 2. lean.ref moved from spectral_half_line (arbitrary exponents) to spectral_half_line_package (reeb_spectrum_on_critical_line + reeb_spectrum_sum_re_of_isWeilZeta). Narrative proof prf:spectral-half-line added." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "cor:spectral-half-line",
  title: "All fundamental Reeb modes lie on the critical line",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.spectral_half_line_package",
    validation: "not_checked",
  },
  uses: ["quantum-observable-universe:thm:hasse-weil-bound", "quantum-observable-universe:def:categorical-reeb-derivation", "quantum-observable-universe:def:local-q-zeta-function"],
  tags: ["critical-line", "spectral", "half-line", "reeb-spectrum"],
});
