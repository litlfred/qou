import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:half-twist-weak-doublet-no-go",
  title: "A half twist cannot carry a left-handed weak doublet",
  lean: { ref: "qou:QOU.StandardModel.HalfTwistWeakDoubletNoGo.no_quark_doublet" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  cites: ["kassel2008"],
  tags: ["chirality", "weak-doublet", "half-twist", "braid-closure"],
  proofs: ["prf:half-twist-weak-doublet-no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HalfTwistWeakDoubletNoGo (audit docs/audits/2026-12-15-braid-word-per-chiral-fermion.md, claims R2, R3, S6). Natural numbers and finite types only. That the half twist induces the strand reversal is cited (Garside 1969; Kassel–Turaev §1.3), not formalised. Sorry-free, no measured value." },
  ],
});
