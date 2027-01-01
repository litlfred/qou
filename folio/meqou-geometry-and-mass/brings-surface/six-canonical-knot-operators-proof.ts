import { proof } from "../../schema/builders";

export default proof({
  label: "prf:six-canonical-knot-operators",
  title: "Proof of the $S_3$ realisation by the six canonical knot operators",
  uses: [
    "prop:six-canonical-knot-operators",
    "def:q-reeb-flow-on-color-coords",
    "rem:six-canonical-knot-operators-context",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): Steps 2-3 = six_canonical_knot_operators; wordPerm, wordPerm_append, letterPerm_involutive, wordPerm_braid_relation, boundaryPerm_eq_wordPerm; Step 1 is not in the Lean" },
  ],
});
