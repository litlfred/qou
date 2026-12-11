import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:group-like-quantum-stress",
  title: "Group-like elements carry no quantum stress",
  tags: ["quantum-pressure", "hopf-algebra", "group-like", "fluid-dynamics"],
  lean: {
    ref: "qou:Coalgebra.quantumStress_of_comul_eq",
    validation: "not_checked",
  },
  uses: ["prop:discrete-quantum-pressure"],
  proofs: ["prf:group-like-quantum-stress"],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner cards 2026-12-10, verbatim: \"Lemma: zero pressure on group-likes (Recommended)\", \"Yes, stronger form (Recommended)\", \"Proposition + Lean core (Recommended)\". Lean: MathlibExt/GroupLikeQuantumPressure.lean (`Coalgebra.rightConv`, `rightConv_of_comul_eq`, `quantumStress_of_comul_eq`), any algebra over a commutative ring, no division. No physical claim." },
  ],
});
