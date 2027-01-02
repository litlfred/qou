import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-diamond-lemma",
  title: "Diamond lemma for Gröbner--Shirshov bases over a commutative ring",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.Diamond.diamond_lemma",
    validation: "leanok",
  },
  uses: ["def:hecke-normal-form"],
  cites: ["bergman1978", "bokutchenli2011"],
  tags: ["groebner-shirshov", "diamond-lemma", "normal-form", "rewriting"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 1 Option C Anick-Koszul prose integration: noted that the leading-monomial obstruction set O governs both Bergman normal forms and Anick's n-chain free resolution (q-invariant Hilbert series and Anick bidegrees; Regime I quadratic Koszul collapse vs Regime II cubic-braid spectral quantization) in QOU.GrobnerShirshov.AnickKoszulUnification (#21838).",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
    { kind: "status", date: "2026-12-22", body: "`provedIn` removed: the proof of Bergman's lemma is written out in full, along the same steps as the Lean. `lean.ref` is `diamond_lemma`, which states both claims together." },
    {
      kind: "status",
      date: "2026-12-19",
      body: "Proved in the UGB Lean package: `UGB.GrobnerShirshov.Diamond.reductionUnique` (uniqueness of normal forms up to coefficientwise equality) and `UGB.GrobnerShirshov.Diamond.isGrobnerShirshovBasis_iff_compositionsTrivial` (the composition criterion), both in `DiamondLemma.lean`, over any commutative ring with unit leading coefficients. Placed in this paper rather than in the unital Gröbner bases paper by the owner ruling of 2026-11-28 (that paper keeps only Leitner--Pawloski's own items) and the owner's card answer of 2026-12-19 (bean `qou-5pw4`).",
    },
  ],
});
