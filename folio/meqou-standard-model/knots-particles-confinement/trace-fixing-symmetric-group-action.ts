import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-fixing-symmetric-group-action",
  title: "Symmetric groups act on $H_n(q)$ and fix the Markov trace",
  lean: { ref: "qou:QOU.Observations.TraceFixingAction.exists_traceFixing_action" },
  proofs: ["prf:trace-fixing-symmetric-group-action"],
  uses: ["meqou-foundations:prop:hecke-standard-basis", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional"],
  tags: ["hecke-algebra", "markov-trace", "symmetric-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-uuqg. Replaces `conj:n-v-bring-action`, whose Lean class `NVBringAction` rested on opaque constants. The well-defined part of that conjecture (a faithful trace-fixing action of $S_5$, and the factor $120$) is a case of this proposition and holds for every $S_k$ with $k < n!$, so it does not select $S_5$. The assumption that the prefactor of $N_v$ is $120$ is stated in `conj:n-v-leading-order-derivation` and stays open (bean qou-5lib)." },
  ],
});
