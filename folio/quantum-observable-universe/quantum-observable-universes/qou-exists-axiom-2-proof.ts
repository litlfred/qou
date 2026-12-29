import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-exists-axiom-2",
  title: "Proof of axiom N1 (invariant states) for QOU existence",
  uses: ["lem:qou-exists-axiom-2", "prop:spin-labels"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `exists_axiom_2_observability` states the result as `maxTrivSubmodule = \u22a5` (the largest submodule on which $\\mathfrak{sl}_2$ acts trivially is zero) and proves it by this entrywise test against $E_{01}$ and $E_{10}$, cancelling the factor $2$ with the trace condition." },
  ],
});
