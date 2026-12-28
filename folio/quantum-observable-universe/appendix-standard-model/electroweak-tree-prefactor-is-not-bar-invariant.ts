import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electroweak-tree-prefactor-is-not-bar-invariant",
  title: "The electroweak and electromagnetic tree terms pick up q squared under the bar involution, so the factor q needs a bar breaking source, and only one genus affine counting rule fits both sectors",
  lean: { ref: "qou:QOU.StandardModel.EwVevGaps.ewTreeR_bar_invariant_imp" },
  uses: ["def:bar-involution", "ident:electroweak-higgs-torus-link-triplet"],
  tags: ["vev", "bar-involution", "tree", "counting-rule"],
  proofs: ["prf:electroweak-tree-prefactor-is-not-bar-invariant"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers ElectroweakVevGaps. Any commutative ring with q a unit; a domain for the converse. Sorry-free, no measured value." },
  ],
});
