import { proof } from "../../schema/builders";

export default proof({
  label: "prf:staged-surreal-lawvere-cuts",
  of: "thm:staged-surreal-lawvere-cuts",
  title: "Proof of staged rational Lawvere cuts and the W0-to-W2 obstruction",
  uses: ["thm:staged-surreal-lawvere-cuts"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): All three parts are proved in Lean without `sorry` and without real numbers; the declaration named for the theorem bundles all three parts, with the support and the two extreme coefficients of Part 1 stated over an arbitrary commutative ring, as in the statement." },
  ],
});
