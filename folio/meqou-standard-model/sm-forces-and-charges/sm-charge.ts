import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-charge",
  title: "Charge, after Georgi and Glashow",
  tags: ["hypercharge", "anomaly", "one-generation", "axioms"],
  proofs: ["prf:sm-charge"],
  cites: ["georgi-glashow1974"],
  lean: { ref: "qou:QOU.StandardModel.StrandGrid.charges_fixed", validation: "leanok" },
  uses: ["def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Charge was axiom S2 of the earlier list, after Georgi and Glashow; it is now a theorem and keeps its name. Epic qou-x2v3." },
  ],
});
