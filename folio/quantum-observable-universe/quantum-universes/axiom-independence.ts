import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:axiom-independence",
  lean: { ref: "qou:TwistedFrobeniusHopf.AxiomIndependence.axiom_independence_every_item" },
  title: "Which QU axioms are restrictions",
  uses: ["def:quantum-universe", "def:frobenius-hopf-aether", "def:snake-identity"],
  cites: ["deligne1990", "deligne2002-categories-tensorielles", "woronowicz1988", "woronowicz1989"],
  tags: ["axiom-independence", "pedagogy"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxq. Lean: TwistedFrobeniusHopf/AxiomIndependence.lean, over every commutative ring; the coaction in every balanced braided monoidal category. Corrected: the first three axioms are not mutually independent. A bialgebra always has the trivial frame coaction, the first axiom concerns an order on words and not the category, and the two traces agree exactly when the square of the Nakayama automorphism is the identity." },
    { kind: "status", date: "2026-12-29", body: "After the second reading: the trace axiom is shown to be a restriction by the Haar pairing of O_q(SU(2)) on its spin truncations (oq_traces_differ); the group algebra of S_3 shows only that a Frobenius form does not suffice. The group algebra R[G] with |G| not a unit replaces the truncated polynomial ring as a non-semisimple Hopf algebra with normalised symmetric integral (card_isUnit_of_semisimple)." },
  ],
});
