import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-normal-forms",
  title: "Proposition 3.1.5",
  lean: { ref: "leitner2005:GroebnerShirshov.isCompl_remainderModule", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `GroebnerShirshov.isCompl_remainderModule` and `GroebnerShirshov.quotientEquivRemainder` (`Leitner2005/RingTheory/GroebnerShirshov/FieldNormalForms.lean`). Over a field, for every subspace $I$ of an algebra with a well-ordered monomial basis, $A = I \\oplus O(I)$ and $A/I \\cong O(I)$. Proved by well-founded induction on the leading monomial. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["groebner-shirshov", "normal-forms"],
  uses: ["def:admissible-system"],
  tracking: ["qou-wq2k"],
  provedIn: { cite: "li2002", locator: "Ch. 2, §2.3, Thm. 3.1" },
  cites: ["leitner2005", "li2002"],
});
