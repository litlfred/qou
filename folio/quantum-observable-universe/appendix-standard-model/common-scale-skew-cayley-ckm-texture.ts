import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:common-scale-skew-cayley-ckm-texture",
  lean: {
    ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.ComplexSkewCayleyJarlskogClass",
  },
  title:
    "Common-scale two-sector complex skew-Cayley realization of the three-generation CKM flavor basis",
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "prop:even-strand-generation",
    "prose:sm-params-ckm",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "wolfenstein1983",
    "fritzsch-xing1995",
    "fritzsch-xing2000",
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "cp-violation",
    "conditional",
    "flavor",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "`[Conditional]` bridge hypothesis carried by `ComplexSkewCayleyJarlskogClass` in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` with `0` global instances, conditional implication `complex_skew_cayley_jarlskog_derived`, and concrete `ℤ` consistency witness `complexSkewCayleyJarlskogClass_consistent_int` (`(a_u, a_d, w_{23}, c_d) = (1, 2, (1, 0), 3)`, giving `jarlskogPlaquette1122 V = 161280 ≠ 0`).",
    },
  ],
});
