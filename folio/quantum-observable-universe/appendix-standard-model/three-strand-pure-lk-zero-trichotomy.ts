import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-pure-lk-zero-trichotomy",
  title: "A pure three-strand braid word of length at most six with all linking numbers zero is trivial or has triple linking number plus or minus one",
  lean: { ref: "qou:QOU.StandardModel.BraidWordEquality.pure_lkZero_trichotomy" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["braid-group", "pure-braid", "milnor-invariant", "artin"],
  proofs: ["prf:three-strand-pure-lk-zero-trichotomy"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers BraidWordEquality; the finite check is ThreeStrandPureBraidMilnor.upto_six_dichotomy. Artin faithfulness is proved (artinRep_injective). The identification of the Magnus coefficient with Milnor invariants of the closure is cited (Milnor 1954), not formalised. Sorry-free, no measured value." },
  ],
});
