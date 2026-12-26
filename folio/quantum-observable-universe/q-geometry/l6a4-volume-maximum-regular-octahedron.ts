import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:l6a4-volume-maximum-regular-octahedron",
  title:
    "On the Borromean-rings angle polytope the regular-octahedron point is the unique maximiser of the Lobachevsky volume",
  lean: {
    ref: "qou:QOU.Knot.L6a4VolumeMaximum.vol_lt_regularOctahedron",
    validation: "not_checked",
  },
  uses: ["prop:l6a4-angle-structure-symmetric-point"],
  cites: ["rivin1994", "futer-gueritaud-angled"],
  proofs: ["prf:l6a4-volume-maximum-regular-octahedron"],
  tags: [
    "angle-structures",
    "borromean-rings",
    "ideal-octahedron",
    "lobachevsky",
    "volume-maximisation",
    "rivin-concavity",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/BraidKnotOctonion/L6a4VolumeMaximum/VolLtRegularOctahedron.lean (`vol_lt_regularOctahedron`; the chain is L6a4VolumeMaximum.lean and the L6a4VolumeMaximum/ steps), no sorry and no axiom. Proof route: `segment_subset` with `QOU.Core.L6a4SegmentLine.pos_on_segment` (the segment stays in the open polytope), `lineTerm_tan`, `lineTerm_concaveOn`, `strictConcaveOn_tetVolLine` (Theorem rivin-concavity-one-tetrahedron), `hasDerivAt_line` with `log_two_sin_quarter` and `deriv_line_zero` (zero first derivative), then `StrictConcaveOn.slope_lt_deriv`. Core module covered (shard 2, W5): L6a4SegmentLine. The non-strict companion is `vol_le_regularOctahedron`. `vol` is the Lobachevsky sum by definition; its identification with the hyperbolic volume is not claimed (qou-idvt).",
    },
  ],
});
