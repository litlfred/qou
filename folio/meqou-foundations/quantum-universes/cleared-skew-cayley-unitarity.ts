import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cleared-skew-cayley-unitarity",
  title: "Cleared two-sector skew-Cayley unitary, real cubic determinant, and the $(0,2)$ entry",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_cleared_statement",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:cleared-skew-cayley-unitarity"],
  cites: ["edge1978"],
  tags: ["skew-cayley", "unitarity", "ring-first", "pentagon"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:skew-cayley-ckm-cleared-unitarity`) under bean `qou-axp1` Tranche A5a; particle-free `[CommRing R]` cleared skew-Cayley unitary backed directly by `QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_cleared_statement`.",
    },
  ],
});
