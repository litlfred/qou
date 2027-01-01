import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-handedness",
  label: "prf:sm-handedness",
  title: "Proof of Handedness, after Lee, Yang and Wu",
  lean: { ref: "qou:QOU.StandardModel.StrandGrid.handedness", validation: "leanok" },
  uses: ["prop:sm-handedness", "prop:sm-charge"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Handedness was axiom S3 of the earlier list, after Lee, Yang and Wu; it is now a theorem and keeps its name. Epic qou-x2v3." },
  ],
});
