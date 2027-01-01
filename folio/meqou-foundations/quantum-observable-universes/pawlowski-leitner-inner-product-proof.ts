import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pawlowski-leitner-inner-product",
  title: "Proof of the inner product on intertwiner spaces",
  uses: [
    "prop:pawlowski-leitner-inner-product",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, `pl_conj`, `pl_nonneg` with `pl_eq_zero_iff`, and `pl_gt` are these three steps for matrices $N \\times m$ with $m$ of size $2j+1$, and `pawLei_pos_def` bundles them." },
  ],
});
