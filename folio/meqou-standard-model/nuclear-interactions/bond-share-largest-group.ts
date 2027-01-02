import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-share-largest-group",
  title: "Read on a largest group of mutually bonded nucleons, a bond has share one half when its ends have a common neighbour",
  lean: {
    ref: "qou:QOU.Nuclear.BondLargestGroup.bond_largest_group",
    validation: "leanok",
  },
  uses: ["prop:bond-share-closed-strands"],
  cites: ["temperley-lieb1971", "jones1983"],
  tags: ["nuclear-binding", "temperley-lieb"],
  proofs: ["prf:bond-share-largest-group"],
});
