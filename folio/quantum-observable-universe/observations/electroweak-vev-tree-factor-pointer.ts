import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-vev-tree-factor-pointer",
  title: "Choice of the tree factor at the electroweak fixed point",
  interprets: "conj:electroweak-vev-fixed-point",
  tags: ["electroweak", "higgs-vev"],
  uses: [
    "conj:electroweak-vev-fixed-point",
    "conj:electroweak-higgs-torus-link-triplet",
  ],
});
