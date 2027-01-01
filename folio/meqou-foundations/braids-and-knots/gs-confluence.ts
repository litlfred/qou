import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-confluence",
  title: "Confluence of reduction modulo a Gröbner--Shirshov basis",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.confluence",
    validation: "leanok",
  },
  uses: ["prop:gs-diamond-lemma"],
  cites: ["bergman1978", "shirshov1962"],
  tags: ["groebner-shirshov", "confluence", "rewriting"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "`provedIn` removed: the statement is proved here from the diamond lemma, whose proof is now written out, and in Lean." },
    {
      kind: "status",
      date: "2026-12-19",
      body: "Proved in the UGB Lean package: `UGB.GrobnerShirshov.confluence` and `normal_form_unique` (`CompositionLemma.lean`), both derived from `Diamond.reductionUnique`. Bean `qou-5pw4`.",
    },
  ],
});
