import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-swap-split-bundle-ratio",
  title: "Proof of braid-relation scalar uniqueness and split $(3, 2)$ exchange ratios",
  of: "prop:braid-swap-split-bundle-ratio",
  uses: ["prop:braid-swap-split-bundle-ratio"],
});
