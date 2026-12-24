import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-normal-form-basis",
  title: "Normal-form words of a Gröbner--Shirshov basis are a basis of the quotient",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.NFBasis.normalFormBasis_of_isGrobnerShirshovBasis",
    validation: "leanok",
  },
  uses: ["prop:gs-diamond-lemma"],
  cites: ["bokutchenli2011", "bergman1978"],
  tags: ["groebner-shirshov", "normal-form", "pbw", "basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The converse is proved in prop:gs-composition-diamond (issue #18672)." },
    { kind: "status", date: "2026-12-22", body: "`provedIn` removed: the statement is proved here from the diamond lemma, whose proof is now written out, and in Lean." },
    {
      kind: "status",
      date: "2026-12-19",
      body: "Proved in the UGB Lean package: `UGB.GrobnerShirshov.NFBasis.normalFormBasis_of_isGrobnerShirshovBasis` (`NormalFormBasisProof.lean`), concluding `UGB.GrobnerShirshov.NormalFormBasis` (`Quotient.lean`) from the diamond lemma. Only the direction (i) implies (iii) is formalised; the converse is stated there as `CompositionDiamond` and not proved. Bean `qou-5pw4`.",
    },
  ],
});
