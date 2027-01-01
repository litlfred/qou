import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the six conditional transfer-matrix Q_beta benchmark rows
 * (`beta_tm_rows`) in Table 3.4a of ACCURACY.md.
 * Axiomatised as a content-bearing Lean class with zero global instances.
 */
export default definition({
  label: "def:beta-transfer-matrix-per-quark-scale",
  renamedFrom: ["conj:beta-transfer-matrix-per-quark-scale"],
  title: "Step scale $3c = \\hbar_q m_e$ of the bare transfer-matrix beta shift (a choice of the model)",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.BetaTransferMatrixPerQuarkScaleClass",
  },
  tracking: ["qou-10v9", "qou-78fk"],
  uses: ["prop:beta-step-scale-additivity"],
  tags: ["beta-decay", "transfer-matrix", "energy-scale"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:beta-transfer-matrix-per-quark-scale. Additivity fixes the logarithmic law only up to the constant c (exists_additive), and the factor hbar_q is not derived, so 3c = hbar_q m_e is a choice: a definition. The proved facts (equal step per crossing, electron word 3c, every c occurs, 3c = hbar_q m excludes 3c = m) are now prop:beta-step-scale-additivity. The six beta_tm_rows rest on the choice and are Selected (rule of 2026-12-10). Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (b2d4eda519). Bean qou-78fk. No number changes." },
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
