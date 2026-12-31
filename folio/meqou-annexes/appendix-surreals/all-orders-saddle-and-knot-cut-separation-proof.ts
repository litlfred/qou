import { proof } from "../../schema/builders";

export default proof({
  label: "prf:all-orders-saddle-and-knot-cut-separation",
  of: "thm:all-orders-saddle-and-knot-cut-separation",
  title: "Proof of three-tier saddle growth, $4_1$ Galois parity and five-knot separation",
  uses: ["thm:all-orders-saddle-and-knot-cut-separation", "thm:staged-surreal-lawvere-cuts"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean module proves all of this without `sorry` and without real numbers: the tier implications, the uniqueness of $V$, $c_0$ and every $\\omega_k$, the reflection split, the parity and quadratic relation for the eight stored values, the slope-gap obstruction and the pairwise non-isomorphism of the five model cuts. $\\square$" },
  ],
  citedSteps: [{ cite: "zagier2010" }, { cite: "garoufalidis2018" }],
});
