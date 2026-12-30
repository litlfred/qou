import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-vev-tree-factor-pointer",
  title: "Choice of the tree factor at the electroweak fixed point",
  interprets: "ident:electroweak-vev-fixed-point",
  tags: ["electroweak", "higgs-vev"],
  uses: [
    "ident:electroweak-vev-fixed-point",
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
  ],
});
