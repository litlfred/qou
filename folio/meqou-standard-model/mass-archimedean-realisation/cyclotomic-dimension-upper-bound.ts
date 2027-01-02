import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cyclotomic-dimension-upper-bound",
  proofs: ["prf:cyclotomic-dimension-upper-bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Split from `conj:cyclotomic-depth3-dimension-synthesis` and `conj:cyclotomic-dimension-synthesis-all-depths` (bean qou-skf0): the upper-bound count is proved here; equality (the lower bound) stays conjectural." },
  ],
  title: "Upper bound for the cyclotomic polylogarithm dimension count at a prime",
  lean: {
    ref: "qou:QOU.BraidKnot.CyclotomicDimensionUpperBound.finrank_newSpan_le_pred",
    validation: "not_checked",
  },
  uses: [
    "meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality",
    "prop:cyclotomic-orbit-sum-all-depths",
  ],
  cites: ["lewin1981"],
  tags: ["cyclotomic", "dimension-synthesis", "upper-bound", "polylogarithm"],
});
