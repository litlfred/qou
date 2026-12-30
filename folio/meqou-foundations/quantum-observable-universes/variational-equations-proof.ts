import { proof } from "../../schema/builders";

export default proof({
  label: "prf:variational-equations",
  title: "Proof of Variational equations of the categorical action",
  lean: { ref: "qou:QOU.VariationalEquations.variational_equations" },
  uses: ["prop:variational-equations", "prop:positive-definite-dagger"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `variational_equations` proves the abelian finite case of item (2), that the first variation of the gauge action vanishes in every direction iff $d_1^{\\mathsf T} d_1 A = J$, and item (3), that vanishing first variation under a non-degenerate pairing gives $D_\\nabla\\psi = 0$; item (1) is not derived." },
  ],
});
