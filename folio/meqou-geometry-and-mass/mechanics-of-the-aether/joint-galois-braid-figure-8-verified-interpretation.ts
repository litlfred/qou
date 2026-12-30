import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:joint-galois-braid-figure-8-verified",
  label: "rem:joint-galois-braid-figure-8-verified-interpretation",
  title: "Bar as a semilinear intertwiner on the figure-8 cell",
  uses: [
    "prop:joint-galois-braid-figure-8-verified",
    "thm:joint-galois-braid-cells",
    "meqou-annexes:rem:b1-figure-8-row-depth-reading",
  ],
});
