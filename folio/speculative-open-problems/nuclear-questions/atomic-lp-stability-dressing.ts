import { remark } from "../../schema/builders";

export default remark({
  label: "rem:atomic-lp-stability-dressing",
  renamedFrom: ["meqou-standard-model:rem:atomic-lp-stability-dressing", "meqou-standard-model:prop:atomic-lp-stability"],
  interprets: "meqou-standard-model:def:atomic-braid",
  title: "A test that says nothing about the stability of atoms",
  lean: { ref: "qou:QOU.ParticleInteractions.atomic_lp_stability_solvable", validation: "not_checked" },
  tags: ["stability", "atomic-braid", "negative-result"],
  uses: ["meqou-standard-model:def:atomic-braid", "meqou-standard-model:def:lp-stable"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Takes the place of prop:atomic-lp-stability and of the old remark, which said that the Borromean dressing stabilises hydrogen. Two errors there: the test holds for no element that the trace tells apart from a scalar, dressed or not; and the braid (sigma_1 sigma_2)^3, which acts as 1 on the two-dimensional representation of H_3(q), is the full twist, not the Borromean braid (sigma_1 sigma_2^{-1})^3, which does not act as 1. The Lean proves the two-strand example; the general argument is not formalised." },
  ],
});
