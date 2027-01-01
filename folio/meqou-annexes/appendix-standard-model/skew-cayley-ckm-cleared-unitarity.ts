import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-cayley-ckm-cleared-unitarity",
  lean: { ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_cleared_statement", validation: "trivial" },
  title: "Cleared two-sector skew-Cayley unitarity, real determinant, and the $(0,2)$ entry",
  uses: ["meqou-foundations:prop:cleared-skew-cayley-unitarity", 
    "thm:nearest-neighbor-complex-cayley-su3"
  ],
  cites: [
    "edge1978"
  ],
  proofs: [
    "prf:skew-cayley-ckm-cleared-unitarity"
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "unitarity-triangle"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 5 of `thm:weinberg-dim5-rg-and-chiral-ckm-alpha` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is the new statement theorem `skewCayley_ckm_cleared_statement`, which conjoins `skewCayley_ckm_unitarity_and_unit_det` and `skewCayley_vub_cleared_interference_and_bring_z5`."
    }
  ],
});
