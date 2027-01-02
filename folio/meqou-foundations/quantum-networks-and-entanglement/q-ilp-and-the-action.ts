import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-ilp-and-the-action",
  title: "How far the q-ILP is a least-action problem",
  interprets: "def:fixed-strand-q-ilp",
  uses: ["def:fixed-strand-q-ilp", "def:categorical-action", "prop:state-sum-degree", "prop:aether-second-label", "prop:priced-least-action", "rem:super-time-open", "meqou-standard-model:def:quark-spin"],
  tags: ["ilp", "least-action", "nucleon", "bond", "crossing-number", "selection-rule"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 22:05:00Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMW3z6K61CvPzk5yYCjr3CZF), verbatim option \"Open it\" on \"Open a PR with the two pages on the q-ILP and least action?\". Owner card tap 2027-01-02 20:26:48Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJHVDJUsxZnDjKcV4wmN1R), verbatim option \"Yes, draft them, q-ILP unchanged\". Lean QOU/Nuclear/ActionSeesWords.lean: `retract`, `central_of_seen`, `seen_of_central`. The numbers for two nucleons are computed from exact characters, outside Lean: computations/probes/q_ilp_action (`joined.py`, `value.py`). That least action also joins neutrons: docs/audits/2027-01-02-whole-braid-action.md. Audit: docs/audits/2027-01-02-q-ilp-from-the-action.md." },
  ],
});
