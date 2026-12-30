import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:even-twist-action-convexity",
  label: "rem:even-twist-action-convexity-reading",
  title: "What least action decides for the electroweak triple",
  uses: [
    "prop:even-twist-action-convexity",
    "thm:ew-triplet-far-commuting-minimal",
    "ident:electroweak-higgs-torus-link-triplet",
  ],
});
