import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-is-qou",
  title: "Proof of Bring's surface is a quantum observable universe",
  lean: { ref: "qou:QOU.Brings.brings_qou_every_item" },
  uses: [
    "prop:brings-is-qou",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:thm:qu-to-qou",
    "meqou-foundations:prop:yekutieli-lifting",
    "lem:brings-euler-characteristic",
    "lem:brings-riemann-hurwitz",
  ],
  cites: [
    "woronowicz1987-twisted-su2",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem proves, over any nontrivial commutative ring with $30$ a unit, the invertibility of $2,3,5,6,120$, rank $3$ for the Woronowicz cotangent module, the vanishing of every Casimir intertwiner at $q=1$, the genus and Euler characteristic by the adjunction formula, total ramification $14$, and, for any family $\\kappa$ obeying the Kummer criterion, the list of obstructed levels. It takes the Kummer criterion as a hypothesis on $\\kappa$, and does not formalise the non-degeneracy of the Haar state or the assembly of these items into a quantum observable universe." },
  ],
});
