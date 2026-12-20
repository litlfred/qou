import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-operator-comparison-tables",
  title: "Operator ledger tables: the four comparison regimes, Rows 28--36, and the structural correspondence",
  uses: [
    "prose:sm-operator-ledger-tables",
    "tbl:intro-sm-26-parameters",
    "prop:qou-flat-d4-operator-exhaustion",
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "prop:two-port-transfer-channel-calculus",
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
    "rem:gqou-row-channel-dictionary",
    "conj:physics-sm-completeness-against-qou",
    "conj:physics-sm-infrared-completeness-branch",
    "conj:physics-sm-infrared-incompleteness-branch",
    "prop:discrete-quantum-pressure",
    "prop:kron-reduction",
    "prop:kirchhoff-tellegen-ckm-light-binding",
    "prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "thm:type-b-muon-equipartition-discharge",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "thm:post-landing-sm-class-discharges",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "minkowski1977",
    "antusch-drees-kersten-lindner-ratz2001",
    "amaldi-deboer-furstenau1991",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Split from prose:sm-operator-ledger-tables for reading order (owner card 2026-12-14 23:42Z, \"Yes: moves, wording, ledger split\"; issue #14480): the four-regime comparison, the Rows 28--36 table and the structural correspondence, moved word for word after the results they tabulate. The named terms they use stay defined in prose:sm-operator-ledger-tables." },
  ],
  tags: ["appendix", "standard-model", "operator-completeness", "transfer-matrix", "quantum-pressure"],
});
