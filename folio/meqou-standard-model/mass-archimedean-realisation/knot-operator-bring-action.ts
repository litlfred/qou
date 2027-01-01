import { remark } from "../../schema/builders";

export default remark({
  label: "rem:knot-operator-bring-action",
  title:
    "Knot-operator actions on the Bring surface and $\\mathrm{SO}(3)$ structure",
  interprets: "meqou-foundations:def:brings-surface",
  uses: [
    "rem:hecke-quandle",
    "meqou-geometry-and-mass:prop:braid-jones-ratio-writhe-and-gram-invariance",
  ],
  cites: [
    "jones1987",
    "reshetikhin1991",
  ],
  tags: [
    "bring-surface",
    "knot-operator",
    "so3",
    "gram-matrix",
    "color-tube",
    "mass-tower",
  ],
});
