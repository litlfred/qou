import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-params-higgs-mass",
  title:
    "Proton-pinned spin-one Plancherel Higgs mass ratio and two-loop Coleman--Weinberg criticality summary",
  interprets: "meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic",
  uses: [
    "meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic",
    "prose:sm-params-higgs",
    "prop:even-strand-generation",
  ],
  cites: [
    "coleman-weinberg1973",
    "chamseddine-connes-marcolli2007",
    "degrassi2012",
  ],
  tags: [
    "appendix",
    "standard-model",
    "parameters",
    "higgs",
    "plancherel",
    "renormalization-group",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/higgs_quartic_plancherel_rg_probe.py",
    witness: [
      "computations/standard_model/higgs-quartic-plancherel-rg.witness.json",
    ],
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Bean qou-w6s3 (Wave-6A Sector IV, Operators #22-#23): side-by-side 85-dps proton-pinned evaluation (`WORK_DPS = 105`, `OUT_DPS = 85`, `0` float64, `selected = none`) of Arm A (`([3]_{q_0}/6) v_weak(q_0) = 124.90338 GeV`, `-0.237%` vs PDG `125.20(11) GeV`, plus Degrassi-Sirlin-Zucchini 1-loop/2-loop pole shifts) and Arm B (2-loop SM downward Coleman-Weinberg RGE flow from `lambda(M_R(q_0)) = h_A(q_0)^2 / 24 = 0.00182109` across pre-existing QOU chiral/Sweedler scales).",
    },
  ],
});
