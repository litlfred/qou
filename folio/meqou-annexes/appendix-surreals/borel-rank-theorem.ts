import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borel-rank-theorem",
  title: "Borel's rank theorem for orders in number fields",
  lean: { ref: "qou:KTheory.borel_rank_theorem", validation: "not_checked" },
  uses: ["meqou-geometry-and-mass:thm:number-order-borel-rank"],
  cites: ["borel1974"],
  tags: ["borel-theorem", "k-theory", "arithmetic-groups", "number-fields"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added on the owner's card of 2026-12-23 (\"Add the theorem and proof\"). Proved in Lean with no hypothesis left (bean qou-g7f9, issue #17599): `KTheory.borel_rank_theorem` in QOU/MathlibExt/BorelRankFields.lean, from `KTheory.quillenRankTheorem` and `KTheory.quillenRankTheorem_fraction`. The hypotheses on $R$ are the class `IsNumberOrder`; $r_1$ and $r_2$ are `ComplexHoms.realCount` and `ComplexHoms.pairCount`." },
  ],
});
