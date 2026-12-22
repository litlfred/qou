import { proposition } from "../../schema/builders";

/**
 * p²/p⁴ term ratio R = (E(¹S) − E(¹D)) / (E(¹D) − E(³P)): one configuration
 * forces R = 3/2; in the first-order n = 2 complex of carbon the ³P and ¹D
 * blocks differ by a scalar, so mixing moves R only through ¹S; the
 * electron–electron kernel is Fock's chordal kernel at the pole.
 * Bean qou-zf1c, milestone qou-zfm0.
 */
export default proposition({
  label: "prop:p-shell-term-ratio",
  title: "The p-shell term ratio: one-configuration value, the carbon shift, and Fock's pole kernel",
  lean: {
    ref: "qou:QOU.Observations.PShellTermRatio.p_shell_term_ratio_statement",
    validation: "not_checked",
  },
  uses: ["prop:rydberg-scale-balance"],
  cites: ["condon-shortley1935", "fock1935", "layzer1959"],
  tags: ["atomic-spectra", "term-energies", "carbon", "oxygen", "slater-integrals", "fock", "particle-hole", "zero-fit"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Bean qou-zf1c (milestone qou-zfm0). Owner card 2026-12-11 19:13Z: open the math PR (Lean + compute + note), not Conditional. Compute and witness: computations/p_shell_term_ratio.py, computations/p-shell-term-ratio.witness.json. Preregistered before any comparison.",
    },
  ],
});
