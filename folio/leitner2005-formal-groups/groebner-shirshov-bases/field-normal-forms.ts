import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-normal-forms",
  title: "Proposition 3.1.5",
  lean: { ref: "leitner2005:GroebnerShirshov.RingNormalForms.isCompl_remainderModule_iff", validation: "leanok" },
  proofs: ["prf:field-normal-forms"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Proved here instead of cited, and over every commutative ring: `isCompl_remainderModule_iff` (`Leitner2005/RingTheory/GroebnerShirshov/RingNormalForms.lean`) shows that A = I + O(I) is a direct sum exactly when every leading monomial of I is that of an element of I with leading coefficient 1; `quotientEquivRemainder_of_monic` and `free_quotient_of_monic` give the quotient, `proposition_3_1_5` is the case of a field, and `hasMonicLeads_span_singleton_iff` is the example. Issue #18683." },
    { kind: "note", date: "2026-12-04", body: "Lean: `GroebnerShirshov.isCompl_remainderModule` and `GroebnerShirshov.quotientEquivRemainder` (`Leitner2005/RingTheory/GroebnerShirshov/FieldNormalForms.lean`). Over a field, for every subspace $I$ of an algebra with a well-ordered monomial basis, $A = I \\oplus O(I)$ and $A/I \\cong O(I)$. Proved by well-founded induction on the leading monomial. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["groebner-shirshov", "normal-forms"],
  uses: ["def:admissible-system"],
  cites: ["leitner2005", "li2002"],
});
