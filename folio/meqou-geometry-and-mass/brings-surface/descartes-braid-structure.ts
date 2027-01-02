import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Split under the owner card of 2026-12-29 (\"All 8, one PR, record reviews\"; RT-3 rank 3, bean qou-da6d). The faithfulness of $\\rho_3$ (item 1 before) is now `prop:descartes-rho3-faithful`, stated for the explicit $R$-matrix on $(\\mathrm{Fin}\\,2)^3$ rather than for any Descartes universe. This label keeps the $\\mathrm{Dic}_3$, $S_3$ and $S_5$ items; `lean.ref` moved to `descartes_braid_dic3_statement`. The sibling `.lean` imports `QOU.BraidsAndKnots.BurauB3Faithful`, which imports `MathlibContrib`; with no `MathlibContrib` oleans in the container the two new statement theorems were not checked by lean-direct. They are anonymous-constructor combinations of the theorems the earlier, checked `descartes_braid_structure_statement` already used." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration descartes_braid_structure proves the braid relation for the two R-matrix generators, $|\\mathrm{Dic}_3| = 12$, the braid relation and generation for the two $\\mathrm{Dic}_3$ generators, surjectivity of $\\mathrm{Dic}_3 \\to S_3$ and injectivity of the colour-sector maps; faithfulness of $\\rho_3$ (item 1) is proved by descartes_braid_structure_faithful, through the Burau subrepresentation at $t = q^{-2}$." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11): lean.ref moved to the new bundle descartes_braid_structure_statement, which uses the narrative's $\\psi(\\sigma_2) = \\alpha^2\\beta$ (xa 4; the older dic3Sigma2 = xa 2 is $\\beta\\alpha^2$), its images $(0\\,1)$, $(1\\,2)$ in $S_3$, and the $S_5$-conjugacy of the colour-sector copies. The unproved identification $S_5 = \\mathrm{Aut}(\\Sigma_4)$ is replaced by the coordinate-permutation action, which is all item 3 uses; the ground-ring paragraph of the proof no longer leans on prop:brings-is-qou." },
  ],
  label: "cor:descartes-braid-structure",
  lean: { ref: "qou:QOU.Archimedean.descartes_braid_dic3_statement",
    validation: "not_checked",
  },
  title: "Binary dihedral image of $B_3$ and its colour-sector copies of $S_3$ in $S_5$",
  tags: ["archimedean-universe", "braid-group", "dic3"],
  uses: [
    "meqou-foundations:def:su2-generators",
    "prop:descartes-rho3-faithful",
    "meqou-foundations:prop:braid-action-tensor",
    "def:color-sector-coords",
    "meqou-foundations:rem:r-matrix-braiding",
    "meqou-foundations:ex:trefoil-operator-algebra",
    "meqou-foundations:ex:p-adic-realisation",
  ],
  proofs: ["prf:descartes-braid-structure"],
  computation: {
    engine: "python",
    script: "computations/probes/archimedean_knot_eigenbasis_probe.py",
    witness: "computations/probes/archimedean-knot-eigenbasis-probe.witness.json",
    status: "verified",
  },
});
