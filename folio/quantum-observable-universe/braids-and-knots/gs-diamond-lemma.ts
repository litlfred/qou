import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-diamond-lemma",
  title: "Diamond lemma for Gröbner--Shirshov bases over a commutative ring",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.Diamond.reductionUnique",
    validation: "leanok",
  },
  uses: ["def:hecke-normal-form"],
  provedIn: { cite: "bergman1978", locator: "Thm. 1.2" },
  cites: ["bergman1978", "bokutchenli2011"],
  tags: ["groebner-shirshov", "diamond-lemma", "normal-form", "rewriting"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Proved in the UGB Lean package: `UGB.GrobnerShirshov.Diamond.reductionUnique` (uniqueness of normal forms up to coefficientwise equality) and `UGB.GrobnerShirshov.Diamond.isGrobnerShirshovBasis_iff_compositionsTrivial` (the composition criterion), both in `DiamondLemma.lean`, over any commutative ring with unit leading coefficients. Placed in this paper rather than in the unital Gröbner bases paper by the owner ruling of 2026-11-28 (that paper keeps only Leitner--Pawloski's own items) and the owner's card answer of 2026-12-19 (bean `qou-5pw4`).",
    },
  ],
});
