import { definition } from "../../schema/builders";

export default definition({
  label: "def:standard-model",
  title: "The Standard Model",
  defines: ["standard-model", "weak-force", "strong-force", "hypercharge-force"],
  tags: ["sector", "force", "weak", "strong", "hypercharge", "axioms"],
  lean: { ref: "qou:QOU.StandardModel.Axioms", validation: "leanok" },
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-foundations:def:fundamental-object", "meqou-foundations:def:strand-force", "meqou-foundations:def:strand-degree", "meqou-foundations:def:strand-sector", "meqou-foundations:def:independent-strands", "meqou-foundations:def:elementary-strand", "meqou-foundations:def:exterior-states-of-a-sum", "meqou-foundations:prop:exterior-states-of-a-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Replaces def:standard-model-sectors and the table rem:sm-fc-assumptions, both retired to fsh-guts. The Lean structure states S0 and S1 for one generation, with degree 3 for W, as S0 says by the owner tap \"Say it in S0\" (17:36 UTC); S1 has the short form \"the even part of the exterior states of W + V\" by the owner tap \"Yes, use the short S1\" (17:45 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQM1QwrS7z6E1m4VjEDaGWPFL); the Lean structure states the split list, and the splitting is prop:exterior-states-of-a-sum, in Lean in MathlibExt/ExteriorStatesOfASum.lean. \"Bigger than V\" left S0 with the owner tap \"Yes, use these three\" (17:57 UTC). The two-eigenvalue clause is the owner message of 18:11 UTC (cmsg_01CLiYvjTLE97k3bqmy2GDQMERYKFL3dbnf8mDwpRWxTQN, \"SM axioms assume non-elliptics\"); the wording for V and W is the owner tap \"V and W: two eigenvalues\" (18:18 UTC, cmsg_01CLiYvjTLE97k3bqmy2GDQMKs7SXzy2RDyhdv5upt8Y8A). It is stated directly because a crossing can have three eigenvalues without being elliptic. The Lean structure does not contain it. S2 has no Lean counterpart. Epic qou-x2v3." },
  ],
});
