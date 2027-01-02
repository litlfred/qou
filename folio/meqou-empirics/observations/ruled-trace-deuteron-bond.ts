import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Stated 2026-12-04 (thread "Test the nuclear binding conjectures"); it was listed as
 * "not yet stated as a conjecture". Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:ruled-trace-deuteron-bond",
  renamedFrom: ["conj:ruled-trace-deuteron-bond"],
  title: "The ruled-trace deuteron bond",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.RuledTraceDeuteronBond" },
  tags: ["binding", "deuteron", "tower-unit"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was def:ruled-trace-deuteron-bond. Its hypothesis is a choice of the model, so under the one-rule ruling of 2027-01-01 it is a definition, and the accuracy row that rests on it is Selected (owner card tap 2027-01-02 09:27:09Z, \"Yes, all three, one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM6SeHCoTvEdeWyyCVCKvnGW). Old text in fsh-guts retired-blocks/one-rule-2027-01-02-observations. No number changed." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Since 2026-12-04\" (the adopted energy unit $m_e/f$)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `RuledTraceBond` and theorem `binding_eq_ruled` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | Lean: class `RuledTraceDeuteronBond` and theorem `tower_unit_over_U1` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    { kind: "note", date: "2026-12-07", body: "Tracked by bean qou-9i35." },
  ],
});
