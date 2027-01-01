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
    "meqou-foundations:thm:jones-markov-trace",
    "prop:qbeta-counit-closed-form",
    "rem:energy-scale-planck",
  ],
  tags: [
    "calibration",
    "length",
    "units",
    "two-row-markov-trace",
    "classical-limit",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Item 3: the $O((q-1)^2)$ is replaced by the exact remainder $2t^2N(t)/(25(q+1)S_{16}(q))$, the new last conjunct of the referenced theorem (from `widthLength_jet` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators). The strict inequality for $q > 1$ is read off the signs." },
    { kind: "status", date: "2026-12-22", body: "Restated on the full-twist nucleon difference (owner card 2026-12-22 14:37Z 'Restate, retire cos-resummation'; bean qou-hpwf). L_beta uses tr_M^{z_D} of the full-twist Delta: f_beta = 4q^6(q^2+1)^2/((q+1)S16(q)), f_beta(1) = 4/5, slope -66/25. The short-model items (f_beta(1) = 1, slope 3/2, bar weight 3) do not hold for the new Delta and are in fsh-guts at retired-blocks/delta-short-model-consumers-2026-12-22/, with the old Lean." },
    { kind: "note", date: "2026-12-14", body: "Owner ruling 2026-12-14 (card tap 14:11:07Z, \"lambda_C, L-beta, lambda_pi\"; row in docs/coordination/owner-rulings.md): the three calibration lengths are $(\\lambda_C, L_\\beta, \\bar\\lambda_\\pi)$. Preregistered audit of the five CAL-2 candidates: docs/audits/length-dimensional/2026-12-14-cal-lengths-findings.md (PR #14249, issue #14248). Comparison only, never in the proof: at the proton pin $f_\\beta(q_0) = 1.14909$, $L_\\beta = 443.73$ fm against $\\hbar c/Q_\\beta^{\\mathrm{AME}} = 252.23$ fm, the $-43\\%$ $Q_\\beta$ cell inverted; a diagnostic, not a ranking." },
  ],
});
