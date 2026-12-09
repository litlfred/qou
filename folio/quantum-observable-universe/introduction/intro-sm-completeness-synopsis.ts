import { prose } from "../../schema/builders";

export default prose({
  label: "prose:intro-sm-completeness-synopsis",
  title: "Standard Model operator exhaustion and beyond-Standard-Model QOU operator ledger (Rows 28--36)",
  uses: [
    "tbl:intro-sm-26-parameters",
    "app:standard-model",
    "prop:qou-flat-d4-operator-exhaustion",
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "conj:physics-sm-completeness-against-qou",
    "conj:physics-sm-infrared-completeness-branch",
    "conj:physics-sm-infrared-incompleteness-branch",
    "conj:gauge-hecke-realization",
    "conj:sm-gauge-truncation",
    "conj:sm-hypercharge-invariant",
    "conj:sm-colour-stabilizer-action",
    "conj:strong-cp-nearest-neighbor-su3-coupling",
    "prop:even-strand-generation",
    "prop:hypercharge-fermat-cubic",
    "thm:type-b-muon-equipartition-discharge",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "prop:jucys-murphy-four-row-wigner-cusp",
    "thm:post-landing-sm-class-discharges",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "lohitsiri-tong2020-hypercharge-flt",
    "minkowski1977",
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
    "amaldi-deboer-furstenau1991",
  ],
  tags: [
    "introduction",
    "standard-model",
    "operator-completeness",
    "synopsis",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Reader-facing synopsis and term-by-term ledger of all 9 beyond-Standard-Model QOU operator sectors (`Rows 28-35` active operators + `Row 36` open `ker rho_{G_SM}` IR sector, continuing `tbl:intro-sm-26-parameters` `Rows 1-27`), backed by Stage-`T2` `[CommRing R]` theorems in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` and 85-dps evaluations in `computations/standard_model/sm-completeness-and-obstructions.witness.json` (bean qou-w8a4).",
    },
  ],
});
