import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration descartes_braid_structure proves the braid relation for the two R-matrix generators, $|\\mathrm{Dic}_3| = 12$, the braid relation and generation for the two $\\mathrm{Dic}_3$ generators, surjectivity of $\\mathrm{Dic}_3 \\to S_3$ and injectivity of the colour-sector maps; faithfulness of $\\rho_3$ (item 1) is proved by descartes_braid_structure_faithful, through the Burau subrepresentation at $t = q^{-2}$." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "cor:descartes-braid-structure",
  lean: { ref: "qou:QOU.Archimedean.descartes_braid_structure_faithful",
    validation: "not_checked",
  },
  title: "Braid-group structure of a Descartes universe",
  tags: ["archimedean-universe", "braid-group", "dic3"],
  uses: [
    "prop:braid-action-tensor",
    "def:color-sector-coords",
    "rem:r-matrix-braiding",
    "ex:trefoil-operator-algebra",
    "prop:brings-is-qou",
    "ex:p-adic-realisation",
  ],
  proofs: ["prf:descartes-braid-structure"],
  computation: {
    engine: "python",
    script: "computations/probes/archimedean_knot_eigenbasis_probe.py",
    witness: "computations/probes/archimedean-knot-eigenbasis-probe.witness.json",
    status: "verified",
  },
});
