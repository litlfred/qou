import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polylog-weight-filtration",
  proofs: ["prf:polylog-weight-filtration"],
  title: "The filtration by weight of the values of logarithms and polylogarithms",
  lean: { ref: "qou:PolylogWeight.weight_of_values", validation: "not_checked" },
  uses: [],
  cites: ["lindemann1882"],
  tags: ["goncharov-periods", "polylogarithm", "transcendence"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the inclusion part of conj:gb-depth-period-correspondence in the form in which it is true. The former filtration contained the exponential in step 0, which item 4 excludes. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed." },
  ],
});
