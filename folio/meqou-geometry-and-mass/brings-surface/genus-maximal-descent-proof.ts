import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-maximal-descent",
  title: "Proof of Genus of the one-complex-dimensional descent",
  uses: [
    "prop:genus-maximal-descent",
    "meqou-foundations:thm:riemann-surface-euler-characteristic",
    "prop:genus-four-large-actions",
    "prop:bring-holomorphic-differentials",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: `genus_of_euler_char` uses `MathlibExt.RiemannSphere.euler_genus` for item 1, `RiemannSurfaceField.card_biholo_genus_four` for item 2 and `RiemannSurfaceField.bring_forms_representation` for item 3. This supersedes the note below." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration takes the relation $\\chi=2(1-g)$, the value $\\chi=-6$ and Hurwitz's inequality as hypotheses, and derives $g=4$ and the bound $252$ from them." },
  ],
  citedSteps: [{ cite: "hurwitz1892" }],
});
