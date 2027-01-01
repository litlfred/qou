import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:b1-soft-sharpness-theorem",
  renamedFrom: ["conj:b1-soft-sharpness-theorem"],
  title:
    "The depth-two limit at a non-real shape parameter is not zero",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.depth_two_regulator_ne_zero",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:depth-two-regulator-nonvanishing", "thm:borel-rank-theorem"],
  cites: ["bloch2000", "suslin1991"],
  tags: [
    "soft-sharpness",
    "borel-theorem",
    "polylog-non-vanishing",
    "lewin-theorem",
    "keystone-discharge",
    "graded-mikusinski",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-sdbm, issue #20628). In the Lean statement the number field is the field of fractions of a commutative domain of characteristic zero that is finite over the integers, and the indecomposable part is `KTheory.HasIndecomposableRank`, for all bilinear products with the groups $K_{2m}$, $m \\geq 1$." },
  ],
});
