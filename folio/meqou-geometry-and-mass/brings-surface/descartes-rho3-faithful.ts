import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descartes-rho3-faithful",
  lean: { ref: "qou:QOU.Archimedean.descartes_rho3_faithful_statement", validation: "not_checked" },
  title: "Faithfulness of the braiding representation $\\rho_3$ of $B_3$ on $V^{\\otimes 3}$",
  uses: [
    "meqou-foundations:prop:braid-action-tensor",
    "meqou-foundations:rem:r-matrix-braiding"
  ],
  cites: [
    "kassel2008"
  ],
  proofs: [
    "prf:descartes-rho3-faithful"
  ],
  tags: [
    "braid-group",
    "burau-representation",
    "faithful-representation"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 1 of `cor:descartes-braid-structure` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d), now stated for the explicit $R$-matrix on $(\\mathrm{Fin}\\,2)^3$. `lean.ref` is `descartes_rho3_faithful_statement`, which conjoins `descartes_braid_structure`'s braid relation, `rCheckOp_eq_rck`, `QOU.BurauB3.rho3_generic_injective`, `QOU.BurauB3.rho3_injective` and `QOU.BurauB3.rho3_iota`. Not checked by lean-direct in this container: `BurauB3Faithful` imports `MathlibContrib`, which has no oleans here."
    }
  ],
});
