import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-flavour-generator",
  lean: {
    ref: "qou:QOU.Braiding.JimboGl3Singlet.colour_singlet_flavour_generator",
    validation: "not_checked",
  },
  title: "On colour singlets the rescaled strand braid is the flavour Hecke generator",
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group", "markov-trace"],
  uses: [
    "prop:braid-action-tensor",
    "thm:markov-trace-ring-level",
  ],
  proofs: ["prf:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated over any commutative ring in which q and q² + 1 are units. The Lean bundle colour_singlet_flavour_generator no longer needs a field. Issue #18680." },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Result-completeness drain (owner standing rule 2026-12-11, rules 2-4). The old lean.ref `singlet_rescale` proved only the scalar identity. New lean.ref `QOU.Braiding.JimboGl3Singlet.colour_singlet_flavour_generator` bundles item 1 (hecke, braid, comm_E/F/L), item 2 (E_eps, F_eps, L_eps, R12_eps, R23_eps, singlet_unique), item 3 (new `HopfColourTensorBraid.singlet_sector`, in any K-algebra) and item 4 (new `HopfColourTensorBraid.wordEval_scale`, `trace_word_scale`). Axioms: propext, Classical.choice, Quot.sound. Statement restated to what is proved: item 1 on V⊗V and V^{⊗3} (not (K^3)^{⊗n}), item 2 as the joint −q⁻¹-eigenspace (hidden hypothesis made explicit: the generators act on two and three strands), item 3 in a K-algebra, item 4 for any K-linear τ and invertible generators. The n-strand extension and 'singlets = U_q-invariants' moved to rem:colour-singlet-flavour-generator-scope (bean qou-o6n0). The 2026-11-29 caveat below describes the old ref.",
    },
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
