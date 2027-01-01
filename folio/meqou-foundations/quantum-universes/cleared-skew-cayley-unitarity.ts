import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cleared-skew-cayley-unitarity",
  renamedFrom: ["prop:skew-cayley-ckm-cleared-unitarity"],
  title: "Cleared two-sector skew-Cayley unitary, real cubic determinant, and the $(0,2)$ entry",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_cleared_statement",
    validation: "trivial",
  },
  uses: [],
  proofs: ["prf:cleared-skew-cayley-unitarity"],
  cites: ["edge1978"],
  tags: ["skew-cayley", "unitarity", "ring-first", "pentagon"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`prop:skew-cayley-ckm-cleared-unitarity`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"trivial\"` (owner card 2026-12-29, RT-3 rank 3, bean qou-da6d) preserved from source.",
    },
  ],
});
