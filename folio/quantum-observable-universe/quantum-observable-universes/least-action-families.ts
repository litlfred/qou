import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:least-action-principle",
  label: "rem:least-action-families",
  title: "Which minimisations in the paper the least-action principle covers",
  uses: [
    "prop:positive-word-degree",
    "conj:least-action-principle",
    "def:dequantised-action",
    "prop:max-plus-composition",
    "prop:even-twist-action-convexity",
    "prop:confinement-sdp",
    "rem:gluon-stabiliser-ledger",
    "rem:ilp-covalent-bond",
    "rem:knot-operator-selection-postulate",
    "rem:collision-lagrangian-height",
    "prop:confinement-lp",
    "rem:operator-selection-lp-degeneracy",
    "def:categorical-hamiltonian",
  ],
});
