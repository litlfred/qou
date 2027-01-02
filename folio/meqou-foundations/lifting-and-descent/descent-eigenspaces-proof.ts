import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descent-eigenspaces",
  title: "Proof of Eigenspaces of the descent projection",
  uses: ["prop:descent-eigenspaces"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean file checks these steps for any idempotent of the form $\\ell \\circ \\mathfrak{d}$ with $\\mathfrak{d} \\circ \\ell = \\mathrm{id}$ on modules over a commutative ring: `QOU.Torsion.descent_eigenspaces_isCompl` is the direct sum, `ascent_image_is_descended` is item (1), and `transient_iff_descent_zero` is item (2). The identification of longitudinal and ladder modes with these summands is the reading given by the algebraic filter and is not part of the formal check." },
  ],
});
