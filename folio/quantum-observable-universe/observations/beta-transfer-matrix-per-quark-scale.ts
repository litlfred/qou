import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the six conditional transfer-matrix Q_beta benchmark rows
 * (`beta_tm_rows`) in Table 3.4a of ACCURACY.md.
 * Axiomatised as a content-bearing Lean class with zero global instances.
 */
export default conjecture({
  label: "conj:beta-transfer-matrix-per-quark-scale",
  title:
    "Per-quark Habiro step scale $3c = \\hbar_q m_e$ of the bare monotone transfer-matrix beta shift",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.BetaTransferMatrixPerQuarkScaleClass",
  },
  tracking: ["qou-10v9"],
  tags: ["beta-decay", "transfer-matrix", "energy-scale"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Tracked by milestone qou-10v9 / qou-2tzh: formalises the conditional per-quark scale postulate 3 * stepScale = (1 - q^-1) * m_e behind beta_tm_rows in QOU/Nuclear/FccGamowTellerSelection.lean (BetaTransferMatrixPerQuarkScaleClass, 0 instances, constructive rational witness trivialModelBetaTransferMatrixPerQuarkScale).",
    },
  ],
});
