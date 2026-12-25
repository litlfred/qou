import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-genus-four-signature",
  title: "Genus four forces the signature (0; 2, 4, 5) and the Chevalley-Weil character",
  lean: { ref: "qou:QOU.BringsSurface.S5GenusFourSignature.free_hypermap_genus_four_character" },
  uses: ["prop:s5-free-hypermap-least-genus-four"],
  cites: ["broughton1991", "chevalley-weil1934"],
  tags: ["brings-surface", "hypermap", "riemann-hurwitz", "symmetric-group", "signature", "chevalley-weil"],
  proofs: ["prf:s5-genus-four-signature"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free: `QOU/BringsSurface/S5GenusFourSignature.lean` (`orders_genus_four`, `signature_of_genus_four`, `free_hypermap_signature_of_genus_four`, `lefschetz_list`, `lefschetz_eq_two_psi`, capstone `free_hypermap_genus_four_character`), with `psi` and `fixCount` from `ChevalleyWeilS5.lean`. Not part of the statement: that the cellular Lefschetz count is the trace on $H^1$ of a general hypermap (cellular homology is in Lean for Bring's regular map only), and the passage from a Riemann surface to a hypermap.",
    },
  ],
});
