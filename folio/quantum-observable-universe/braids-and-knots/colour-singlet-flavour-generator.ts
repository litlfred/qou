import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-flavour-generator",
  lean: {
    ref: "qou:QOU.Braiding.HopfColourTensorBraid.singlet_rescale",
    validation: "not_checked",
  },
  title: "On colour singlets the rescaled strand braid is the flavour Hecke generator",
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group", "markov-trace"],
  uses: [
    "prop:braid-action-tensor",
    "thm:markov-trace-ring-level",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration singlet_rescale proves only the scalar identity −q(−q⁻¹b) = b (its file adds the Hecke relation for −q⁻¹b and the cubic for commuting Hecke elements); Jimbo's braiding on (K³)^⊗n and its commutation with the coproducts (item 1), the colour-singlet line spanned by ε_q (item 2) and the trace scaling by (−q⁻¹)^{e(w)} (item 4) are not formalised." },
    {
      kind: "note",
      date: "2026-11-22",
      body:
        "Working assumption (owner, 2026-11-22): the three states of a strand are the three " +
        "colours, carried by the tensor braiding with the gl₆ coideal as cross-check. Owner " +
        "card choice 2026-11-22: hadron formulas use the rescaled generator −q·X = b. Record: " +
        "`docs/coordination/owner-rulings.md`; impact map " +
        "`docs/audits/2026-11-22-strand-colour-downstream-impact.md`; issue #9106, PR #9107.",
    },
  ],
});
