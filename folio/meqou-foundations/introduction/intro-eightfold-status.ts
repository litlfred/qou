import { table } from "../../schema/builders";

/**
 * Reader-facing summary of Eightfold Way and first-generation Standard Model
 * multiplet derivation status (bean qou-intr). Grounded in
 * docs/audits/2026-11-27-8fold-sm-derivation-status.md,
 * QOU/EightfoldWay/NeutralLeptonFixesCharges.lean,
 * QOU/EightfoldWay/FermiPairWedge.lean,
 * QOU/EightfoldWay/StrandSlotSeparatesGen1.lean,
 * QOU/StandardModel/EvenStrandGeneration.lean, and
 * QOU/BringsSurface/EssentialSeparatingLeptonCount.lean.
 */
export default table({
  label: "tbl:intro-eightfold-status",
  title: "Derivation status of the Eightfold Way and first-generation multiplet structure",
  uses: [
    "meqou-standard-model:chap:eightfold-way",
    "meqou-annexes:app:standard-model",
    "meqou-annexes:prop:neutral-lepton-fixes-charges",
    "prop:exclusion-channel-exterior-square",
    "meqou-annexes:prop:even-strand-generation",
    "meqou-annexes:prop:strand-slot-separates-gen1",
    "meqou-annexes:prop:slot-from-even-shape",
    "meqou-standard-model:conj:weinberg-angle-categorical",
    "sec:introduction-named-choices",
  ],
  tags: ["introduction", "eightfold-way", "standard-model", "summary-table"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Breaking spurion m_s/m_hat audit reference: PR #11808." },
  ],
});
