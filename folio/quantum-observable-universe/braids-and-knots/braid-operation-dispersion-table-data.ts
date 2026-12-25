import { table } from "../../schema/builders";
export default table({
  label: "tbl:braid-operation-dispersion-table-data",
  title: "Spectrum and recurrence of each braid operation",
  uses: [
    "rem:colour-tower-ladder",
    "rem:braid-group-n-strand",
    "def:q-casimir",
    "rem:r-matrix-braiding",
    "prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "prop:discrete-quantum-pressure",
    "rem:tl-is-the-xxz-chain",
    "rem:channel-rotation-askey-lit",
    "lem:hahn-exton-second-order-qdifference",
    "prop:markov-branching-three-term",
    "def:vertex-operator",
    "prop:vertex-operator-tower-graph",
  ],
  cites: [
    "reshetikhin-turaev1990",
    "kirillov-reshetikhin1989",
    "zhedanov1991",
    "terwilliger2001",
    "koekoek-lesky-swarttouw2010",
    "koornwinder1990",
    "koelink1994",
    "koornwinderswarttouw1992",
    "ismail-masson1994",
  ],
  tags: ["askey-scheme", "dispersion", "three-term-recurrence", "braid-operation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner card 2026-12-11 (\"Yes: PR with text and Lean\"): two vertex-operator rows added. Lean in `QOU/BraidsAndKnots/BraidDispersion.lean`: `voTrace_two_atom`, `voTrace_even_chebyshev`, `voWeights_jonesOcneanu`, `twoRow_weights_sum`, `twoRow_content_gap`; the pivot row rests on `VertexOperatorTowerStar.star_formula` (conditional on `BlockCentreScalar`). Table with all rows and where each connects: project file vertex-dispersion-2026-12-11/table.md.",
    },
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Owner request 2026-12-03: every braid operation should carry its own dispersion model, derived from the braid / Hecke algebra, collected in one table. Lean (sorry-free, library file `QOU/BraidsAndKnots/BraidDispersion.lean`): `fusionPerron_eq_qint` (fusion-step row), `littleQJacobi_eigenvalue_eq_qCasimir` (large-colour row), `oneMagnon_dispersion` (TL chain row), `qCasimir_unbounded` (the q-Casimir eigenvalue is unbounded at q > 1). The rows for recoupling, plane-motion contraction and branching cite the literature and existing corpus blocks; they are not re-proved here. Whether the nucleon colour towers' recurrences are of q-Racah, little q-Jacobi or q-Bessel type remains open (see `rem:colour-tower-ladder`): the table states which family each operation forces in each regime, not which regime a given nucleon tower is in. Audit: project file dispersion-audit/findings.md.",
    },
  ],
});
