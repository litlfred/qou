import { definition } from "../../schema/builders";

export default definition({
  label: "def:standard-model",
  title: "The Standard Model",
  defines: ["standard-model", "weak-force", "strong-force", "hypercharge-force"],
  tags: ["sector", "force", "weak", "strong", "hypercharge", "axioms"],
  lean: { ref: "qou:QOU.StandardModel.Axioms", validation: "leanok" },
  uses: ["prop:fundamental-strand-degree", "def:quantum-observable-universe", "def:fundamental-object", "def:flavoured-quantum-observable-universe", "def:strand-force", "def:strand-degree", "def:strand-sector", "def:independent-strands", "def:elementary-strand", "def:exterior-states"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Replaces def:standard-model-sectors and the table rem:sm-fc-assumptions, both retired to fsh-guts. The Lean structure states S0 and S1 for one generation, with degree 3 for W, as S0 says by the owner tap \"Say it in S0\" (17:36 UTC); S2 has no Lean counterpart. Epic qou-x2v3." },
  ],
});
