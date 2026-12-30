import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Stated 2026-12-04 (thread "Test the nuclear binding conjectures"); it was listed as
 * "not yet stated as a conjecture". Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:alpha-preformation-unity",
  title: "The α-cluster formation probability is one",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.AlphaPreformationUnity" },
  tags: ["alpha-decay", "preformation", "wkb"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Conjecture (restated by the owner, 2026-12-04, as a bound).\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`width_eq_wkb`) | Lean: class `AlphaPreformationUnity` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | Lean: class `AlphaPreformationUnity`, theorems `AlphaPreformationUnity.width_le`, `width_le_wkb` and `no_preformation_of_width_gt` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-7rzo: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
