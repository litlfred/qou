import { proof } from "../../schema/builders";

export default proof({
  label: "prf:r-matrix-braiding-structure",
  of: "prop:r-matrix-braiding-structure",
  title: "Proof of the Yang–Baxter equation and the braid representation",
  uses: ["prop:r-matrix-braiding-structure", "prop:braid-action-tensor"],
  cites: ["drinfeld1985", "kassel1995", "jimbo1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The proof block no longer carries a lean.ref (it named `BraidKnotOctonion.r_matrix_braiding_structure`): the argument below is a sketch of the cited theorem (provedIn kassel1995 on the proposition), not a reading of a Lean proof. Owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"; formalisation bean qou-saiv." },
  ],
});
