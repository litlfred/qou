import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-carrier-component-count",
  title: "The W word σ₀⁴ closes to two components and the weak-table word (σ₀σ₁)⁵ to one",
  lean: { ref: "qou:QOU.StandardModel.WeakCarrierComponents.w_ne_t35_components" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  cites: ["rolfsen"],
  tags: ["electroweak", "torus-link", "braid-closure", "components"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeakCarrierComponents (bean qou-odi6). Finite permutations, decided. The component count of a closure is cited (Rolfsen), not formalised. Sorry-free, no measured value." },
  ],
});
