import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electroweak-boson-linking-count",
  title: "On the electroweak triplet the linked vector bosons are exactly the three massive ones",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.massive_vector_linked",
    validation: "not_checked",
  },
  proofs: ["prf:electroweak-boson-linking-count"],
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["higgs-mechanism", "linking-number", "ew-symmetry-breaking", "electroweak"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former conj:categorical-higgs-mechanism under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). The count was already proved in Lean (`linkingNumber_values`, `massive_vector_linked`, `card_massive_vector`, `higgs_candidate_linked` in the block-local file of rem:categorical-higgs-mechanism). The reading stays in rem:categorical-higgs-mechanism." },
  ],
});
