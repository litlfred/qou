import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:state-sum-degree",
  title: "The degree of isospin times spin counts crossings for adequate diagrams",
  lean: { ref: "qou:QOU.Nuclear.StateSumDegree.degree_eq" },
  proofs: ["prf:state-sum-degree"],
  uses: ["def:dequantised-action", "thm:kauffman-crossing", "prop:least-action-principle", "prop:alternating-word-degree", "meqou-standard-model:def:quark-spin"],
  cites: ["kauffman1987", "murasugi1987", "lickorish1997"],
  tags: ["least-action", "kauffman-bracket", "alternating", "spin", "mirror", "crossing-number", "lean-proved"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 22:05:00Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMW3z6K61CvPzk5yYCjr3CZF), verbatim option \"Open it\" on \"Open a PR with the two pages on the q-ILP and least action?\". Owner card tap 2027-01-02 20:26:48Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJHVDJUsxZnDjKcV4wmN1R), verbatim option \"Yes, draft them, q-ILP unchanged\". Lean QOU/Nuclear/StateSumDegree.lean: item 1 is `degree_le`, item 2 `degree_eq`, item 3 `fewest_iff`, item 4 `one_trace`; `hopf` checks the conditions on one diagram. There the diagram enters only through the numbers of loops: that the trace of a braid is this sum over states is not in Lean. That reduced alternating diagrams satisfy the conditions is cited and not in Lean. Audit: docs/audits/2027-01-02-q-ilp-from-the-action.md." },
  ],
});
