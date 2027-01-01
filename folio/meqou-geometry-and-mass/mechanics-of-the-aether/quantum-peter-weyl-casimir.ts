import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-peter-weyl-casimir",
  renamedFrom: ["conj:quantum-peter-weyl-casimir"],
  title: "The $SU_q(2)$ matrix coefficients are $\\Delta_q$-eigenfunctions with the $q$-Casimir eigenvalue",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.OqSU2.SpinCorep.casimir_spectrum",
    validation: "not_checked",
  },
  proofs: ["prf:quantum-peter-weyl-casimir"],
  uses: ["prop:quantum-peter-weyl"],
  cites: ["klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved (qou-gq26); it was conj:quantum-peter-weyl-casimir. Δ_q is now defined, as the Casimir operator of U_q(sl_2) acting on A, which is the reading the earlier text named. The sentence on the quantum dimension [2j+1]² of the eigenspace is removed, because the statement counts matrix coefficients. The Lean theorem takes the parameter in the form q = s², because [j]_q at half-integer j is an expression in s; for real q > 1 the root s exists. `casimirEigenvalue` is the same eigenvalue written in q alone." },
    { kind: "status", date: "2026-12-15", body: "Split from part (c) of the former conj:quantum-peter-weyl when parts (a) and (b) became the cited prop:quantum-peter-weyl (owner card \"All six as proposed\", 2026-12-15; issue #14952). Statement unchanged; it waits on one definition of Δ_q. Tracked by qou-gq26." },
  ],
  tags: ["peter-weyl", "casimir", "spectral-theory", "quantum-group"],
});
