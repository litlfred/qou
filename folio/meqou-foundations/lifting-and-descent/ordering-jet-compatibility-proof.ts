import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordering-jet-compatibility",
  title: "Proof of the admissible ordering extends through the jet tower",
  uses: ["prop:ordering-jet-compatibility", "prop:jet-prolongation"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean file proves the word-level statements without `sorry`: `QOU.Torsion.degLex_wellFounded` for well-foundedness over a finite alphabet, `ordering_extends` for the extension along an order-preserving relabelling of letters, `ordering_compatible` for two-sided compatibility under concatenation, and `direct_limit_terminates` for accessibility of every word of a finite level. The identification of the Hecke basis of $A_n$ with such words is not formalised." },
  ],
});
