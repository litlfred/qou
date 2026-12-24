import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the six conditional transfer-matrix Q_beta benchmark rows
 * (`beta_tm_rows`) in Table 3.4a of ACCURACY.md.
 * Axiomatised as a content-bearing Lean class with zero global instances.
 */
export default conjecture({
  label: "conj:beta-transfer-matrix-per-quark-scale",
  title:
    "Step scale $3c = \\hbar_q m_e$ of the bare monotone transfer-matrix beta shift, one step per crossing of the electron word",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.BetaTransferMatrixPerQuarkScaleClass",
  },
  tracking: ["qou-10v9", "qou-78fk"],
  tags: ["beta-decay", "transfer-matrix", "energy-scale"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Tracked by milestone qou-10v9 / qou-2tzh: formalises the conditional step scale postulate 3 * stepScale = (1 - q^-1) * m_e behind beta_tm_rows in QOU/Nuclear/FccGamowTellerSelection.lean (BetaTransferMatrixPerQuarkScaleClass, 0 instances, constructive rational witness trivialModelBetaTransferMatrixPerQuarkScale).",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Tracked by bean qou-78fk. The count 3 is proved in QOU/Nuclear/BetaStepScale.lean: an additive energy gives every crossing the same value (step_eq), so the electron word carries 3c (electron_eq). The factor hbar_q is not derived; not_both_scales shows that 3c = m_e and 3c = hbar_q m_e exclude each other for m_e != 0 over a domain.",
    },
  ],
});
