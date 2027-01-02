import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cyclotomic-dimension-equality",
  proofs: ["prf:cyclotomic-dimension-equality"],
  title: "When the cyclotomic dimension bound is reached",
  lean: { ref: "qou:MathlibExt.CyclotomicDimensionOnePair.criterion", validation: "not_checked" },
  uses: ["prop:cyclotomic-dimension-upper-bound"],
  tags: ["cyclotomic", "dimension-synthesis", "polylogarithm"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the reduction of conj:cyclotomic-dimension-synthesis-all-depths to an independence. The Lean is for any rational vector space W, subspace L and two families of vectors; that the wrong-parity values, and for odd n the sum of the others, lie in L_n is proved in prf:cyclotomic-dimension-upper-bound. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed." },
  ],
});
