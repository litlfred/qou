import { definition } from "../../schema/builders";

export default definition({
  label: "def:alpha-preformation-unity",
  renamedFrom: ["conj:alpha-preformation-unity"],
  title: "Formation probability of an α cluster, taken to be one",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.AlphaPreformationUnity" },
  tags: ["alpha-decay", "preformation", "wkb"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no number changed. The bound on the width is now `prop:alpha-width-below-wkb`, and the comparison for beryllium-8 is `rem:alpha-preformation-reading`. The former text held three versions of the statement; the owner's restatement as a bound (2026-12-04) is kept as the range of S. The Lean class holds the product and that range; it contains neither S = 1 nor a sign for the barrier width, which the bound takes as a hypothesis. Bean qou-7rzo. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-density/`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Conjecture (restated by the owner, 2026-12-04, as a bound).\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`width_eq_wkb`) | Lean: class `AlphaPreformationUnity` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean). | Lean: class `AlphaPreformationUnity`, theorems `AlphaPreformationUnity.width_le`, `width_le_wkb` and `no_preformation_of_width_gt` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean). | A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 (\"Keep tapped forms, bin the others\")." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-7rzo: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
