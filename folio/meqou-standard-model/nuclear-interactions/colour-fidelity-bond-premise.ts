import { identification } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Stated 2026-12-04 (thread "Test the nuclear binding conjectures"); it was listed as
 * "not yet stated as a conjecture". Axiomatised as a content-bearing Lean class with no instance.
 */
export default identification({
  label: "ident:colour-fidelity-bond-premise",
  title: "The colour-fidelity bond premise",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.ColourFidelityBondPremise" },
  tags: ["binding", "colour-fidelity", "mass-tower"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`binding_zero_of_unit_ratios`) | Lean: class `ColourFidelityBondPremise` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | (`QOU.MassTheory.AmeBindingNotPairwise`) | Lean: class `ColourFidelityBondPremise` and theorem `ColourFidelityBondPremise.ratios` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-z5p7: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
