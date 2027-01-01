import { chapter, section } from "../../schema/builders";

/**
 * Annex J: Transfer Matrices, Interaction Matrices and Pauli Witnesses.
 *
 * Transfer-matrix notation and general form, knot-pair and interaction operators, inductive Gröbner–Shirshov normal forms, Pauli witnesses, and worked light- and heavy-nucleus examples (qou-mba8 split, owner card 2026-12-27).
 */
export default chapter({
  tabLabel: "J",
  title: "Transfer Matrices, Interaction Matrices and Pauli Witnesses",
  label: "app:transfer-matrices",
  sections: [
    section({
      title: "Transfer-matrix notation, general form, and knot-pair operators",
      label: "sec:tm-notation",
      blocks: [
        "tm-notation-intro",
        "tm-notation",
        "tm-notation-table1-data",
        "tm-notation-table2-data",
        "tm-notation-table3-data",
        "tm-notation-table4-data",
        "tm-general-form",
        "tm-knot-pairs-intro",
        "tm-knot-pairs",
        "tm-knot-pairs-table1-data",
        "tm-knot-pairs-table2-data",
        "tm-knot-pairs-table3-data",
        "tm-knot-pairs-table4-data",
      ],
    }),
    section({
      title: "Interaction matrices, inductive Gröbner--Shirshov normal forms, and Pauli witnesses",
      label: "sec:tm-interactions",
      blocks: [
        "tm-interactions-intro",
        "tm-interactions",
        "tm-interactions-table3-data",
        "tm-interactions-table2-data",
        "tm-interactions-table1-data",
        "tm-interaction-completeness",
        "tm-interaction-completeness-table-data",
        "qvalue-derivation-chain",
        "tm-inductive-construction",
        "tm-gs-normal-form",
        "tm-gs-normal-form-proof",
        "witness-4he",
        "witness-8be",
        "witness-12c",
        "witness-computation-method",
        "general-tower-clifford-bott-and-anomaly-parity-comparison",
        "koszul-uv-cutoff-and-all-six-unwanted-terms-comparison",
      ],
    }),
    section({
      title: "Worked light-nucleus transfer-matrix examples",
      label: "sec:tm-worked-examples",
      blocks: [
        "tm-worked-examples-intro",
        "tm-worked-examples",
        "tm-worked-examples-table10-data",
        "tm-worked-examples-table9-data",
        "tm-worked-examples-table8-data",
        "tm-worked-examples-table7-data",
        "tm-worked-examples-table6-data",
        "tm-worked-examples-table5-data",
        "tm-worked-examples-table4-data",
        "tm-worked-examples-table3-data",
        "tm-worked-examples-table2-data",
        "tm-worked-examples-table1-data",
      ],
    }),
    section({
      title: "Shell-structure and heavy-atom transfer-matrix examples",
      label: "sec:tm-heavy-atom-examples",
      blocks: [
        "tm-heavy-atom-examples-intro",
        "tm-heavy-atom-examples",
        "tm-heavy-atom-examples-table1-data",
        "tm-heavy-atom-examples-table2-data",
        "tm-heavy-atom-examples-table3-data",
        "tm-heavy-atom-examples-table4-data",
        "tm-heavy-atom-examples-table5-data",
        "tm-heavy-atom-examples-table6-data",
        "tm-heavy-atom-examples-table7-data",
        "tm-heavy-atom-examples-table8-data",
      ],
    }),
  ],
});
