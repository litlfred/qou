import { proposition } from "../../schema/builders";

/** The simple H_n(R, q)-modules are the D^λ over R/𝔪, λ restricted for q mod 𝔪; R any commutative ring, q any unit. */
export default proposition({
  label: "prop:hecke-simple-modules-restricted",
  title: "The simple modules of the Hecke algebra are labelled by restricted partitions",
  proofs: ["prf:hecke-simple-modules-restricted"],
  lean: { ref: "qou:QOU.BraidKnot.MurphyRestricted.simple_modules_every_item", validation: "leanok" },
  uses: ["prop:murphy-basis"],
  cites: ["dipper-james1986", "mathas1999"],
  tags: ["hecke-algebra", "root-of-unity", "simple-modules", "cellular", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnot.MurphyRestricted.simple_modules_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "New: the paper cited this classification (conj:root-of-unity-mtc-truncation item 1, conj:crystal-graph-realization). Lean: item 1 is gram_eq_zero, item 2 exists_isUnit_gram, item 3 simple_classification (BraidKnotOctonion/MurphyRestricted.lean; also radical_ne_top_iff_restricted over a commutative ring whose [m] are zero or units, and restricted_iff for the least e), item 4 simple_classification_anyRing (BraidKnotOctonion/MurphySimpleAnyRing.lean). Lean numbers the algebra by its generators: IwahoriHecke R q n is H_{n+1}. The computation with words is HeckeTemperleyLieb/RowWords*.lean, the link to the Gram form BraidKnotOctonion/MurphyWordVector.lean. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
});
