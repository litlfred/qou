import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:least-action-principle",
  label: "rem:least-action-families",
  title: "Which minimisations in the paper the least-action principle covers",
  uses: [
    "prop:positive-word-degree",
    "prop:least-action-principle",
    "def:dequantised-action",
    "prop:max-plus-composition",
    "meqou-standard-model:prop:even-twist-action-convexity",
    "meqou-geometry-and-mass:prop:confinement-sdp",
    "meqou-standard-model:rem:gluon-stabiliser-ledger",
    "meqou-standard-model:rem:ilp-covalent-bond",
    "meqou-empirics:rem:knot-operator-selection-postulate",
    "meqou-standard-model:rem:collision-lagrangian-height",
    "meqou-geometry-and-mass:prop:confinement-lp",
    "meqou-geometry-and-mass:rem:operator-selection-lp-degeneracy",
    "def:categorical-hamiltonian",
  ],
});
