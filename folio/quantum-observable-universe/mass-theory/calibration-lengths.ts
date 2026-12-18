import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:calibration-lengths",
  title: "The three calibration lengths: $\\lambda_C$, the width length $L_\\beta$, and $\\bar\\lambda_\\pi$",
  lean: {
    ref: "qou:QOU.FluidDynamics.CalibrationLengths.calibration_lengths_statement",
  },
  defines: ["width-length"],
  proofs: ["prf:calibration-lengths"],
  uses: [
    "rem:calibration-inputs",
    "thm:jones-markov-trace",
    "rem:energy-scale-planck",
  ],
  tags: [
    "calibration",
    "length",
    "units",
    "two-row-markov-trace",
    "classical-limit",
    "bar-involution",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Owner ruling 2026-12-14 (card tap 14:11:07Z, \"lambda_C, L-beta, lambda_pi\"; row in docs/coordination/owner-rulings.md): the three calibration lengths are $(\\lambda_C, L_\\beta, \\bar\\lambda_\\pi)$. Preregistered audit of the five CAL-2 candidates: docs/audits/length-dimensional/2026-12-14-cal-lengths-findings.md (PR #14249, issue #14248). Comparison only, never in the proof: at the proton pin $f_\\beta(q_0) = 1.14909$, $L_\\beta = 443.73$ fm against $\\hbar c/Q_\\beta^{\\mathrm{AME}} = 252.23$ fm, the $-43\\%$ $Q_\\beta$ cell inverted; a diagnostic, not a ranking." },
  ],
});
