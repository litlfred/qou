import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-action-tensor",
  title: "Proof of Braid-group action on tensor powers",
  uses: ["prop:braid-action-tensor"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean sibling follows this argument with the generators indexed from $0$ (`gen V n i` braids factors $i$ and $i+1$ of $V^{\\otimes n}$): `far_comm` and `braid_rel` are the two relations, proved by the induction on $n$ above; `topGen_braid` is the reduction to Yang--Baxter through the coherence isomorphism; and `braid_action_tensor V m` is the homomorphism $B_{m+1} \\to \\mathrm{Aut}(V^{\\otimes(m+1)})$ out of the Artin presentation of the braid group already in the corpus.»" },
  ],
});
