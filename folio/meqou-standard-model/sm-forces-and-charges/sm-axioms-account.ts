import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-axioms-account",
  title: "What follows, and what the axioms leave out",
  tags: ["assumptions", "scope", "axioms"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "meqou-foundations:prop:fundamental-strand-degree", "meqou-foundations:prop:strand-dimension-duality", "meqou-foundations:thm:crossing-from-loop-value", "prop:sm-charge", "prop:sm-anomalies", "prop:sm-handedness", "prop:sm-constituents-complete", "meqou-foundations:prop:independent-strands-meet", "meqou-foundations:prop:elementary-strand-force", "meqou-foundations:rem:elementary-strand-scope", "prop:three-generations-even-ladder"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Accounts for every line of the retired table rem:sm-fc-assumptions. Epic qou-x2v3." },
  ],
});
