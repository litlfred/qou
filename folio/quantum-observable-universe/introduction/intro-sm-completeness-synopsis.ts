import { prose } from "../../schema/builders";

export default prose({
  label: "prose:intro-sm-completeness-synopsis",
  title: "The model's operators compared with the Standard Model",
  defines: [
    "gqou-operator-multi-index",
  ],
  uses: [
    "prop:gauge-hecke-braid-three-faithful",
    "tbl:intro-sm-26-parameters",
    "app:standard-model",
    "prop:qou-flat-d4-operator-exhaustion",
    "prop:balanced-writhe-neutral-state-low-strands",
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "rem:gqou-row-channel-dictionary",
    "conj:physics-sm-completeness-against-qou",
    "conj:physics-sm-infrared-completeness-branch",
    "conj:physics-sm-infrared-incompleteness-branch",
    "conj:gauge-hecke-realization",
    "conj:sm-gauge-truncation",
    "conj:sm-hypercharge-invariant",
    "conj:sm-colour-stabilizer-action",
    "ident:strong-cp-nearest-neighbor-su3-coupling",
    "prop:hypercharge-fermat-cubic",
    "prose:sm-operator-comparison-tables",
  ],
  cites: [
  ],
  tags: [
    "introduction",
    "standard-model",
    "operator-completeness",
    "transfer-matrix",
    "quantum-pressure",
    "synopsis",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Reader-facing synopsis uniting the `G_QOU^{local} = (S_3 x S_2) x W(A_3) x Z_2^{bar}` multi-index bijection, rank-4 `2x2` transfer-matrix & Kron-Schur completeness, and Madelung quantum-pressure synthesis (`thm:gqou-multiindex-transfer-and-quantum-pressure-unification`) with the dual mathematical/physical ledger of Rows 28-36 (continuing `tbl:intro-sm-26-parameters` Rows 1-27) and the 12-family braid/tetrahedral/transfer-matrix correspondence table (beans qou-w8a4, qou-w8a7).",
    },
  ],
});
