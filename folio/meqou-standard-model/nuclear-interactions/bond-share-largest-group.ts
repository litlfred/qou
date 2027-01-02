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
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:34:24Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVQz5Ldj6pRHVf7eFDPnFi3), option \"Yes, and rewrite the page\" on \"Open a math PR that replaces two bond-share choices by one rule?\". That a nuclear bond is read this way is a choice, named in `def:bond-share-is-contact-count`. Audit: `docs/audits/2027-01-02-bond-largest-group.md`." },
  ],
});
