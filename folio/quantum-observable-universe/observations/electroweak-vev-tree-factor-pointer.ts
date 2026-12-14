import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-vev-tree-factor-pointer",
  title: "Where the tree factor of the electroweak fixed point is chosen",
  interprets: "conj:electroweak-vev-fixed-point",
  tags: ["electroweak", "higgs-vev"],
  uses: [
    "conj:electroweak-vev-fixed-point",
    "conj:electroweak-higgs-torus-link-triplet",
  ],
});
