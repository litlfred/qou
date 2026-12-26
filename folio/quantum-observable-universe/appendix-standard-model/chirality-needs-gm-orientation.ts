import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chirality-needs-gm-orientation",
  title: "Selecting the matter half needs an orientation of the multiplicative group",
  lean: { ref: "qou:QOU.StandardModel.ChiralityNeedsGmOrientation.sum_odd_eq_sum_even_of_symmetric" },
  uses: ["prop:matter-half-from-parity"],
  tags: ["appendix", "standard-model", "chirality", "exterior-algebra", "bar-involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers ChiralityNeedsGmOrientation. Structural (scope b): finite sums over subsets of Fin 5, charges in a commutative ring. Does not derive the chirality. Sorry-free." },
  ],
});
