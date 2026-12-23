import { definition } from "../../schema/builders";

export default definition({
  label: "def:cluster-n-body-term",
  defines: ["cluster-n-body-term"],
  title: "The $n$-body term of the atomic braid, by cluster (Möbius) expansion",
  uses: ["def:atomic-braid", "thm:jones-markov-trace"],
  tags: ["cluster-expansion", "body-order", "mobius-inversion", "atomic-braid"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Adopted by owner card tap 17:28:14Z 2026-12-15, option \"Cluster (Mobius) definition\" (thread \"Define and report the T3 braid conjectures\", issue #14939)." },
  ],
});
