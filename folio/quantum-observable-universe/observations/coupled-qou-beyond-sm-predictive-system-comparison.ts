import { remark } from "../../schema/builders";

export default remark({
  label: "rem:coupled-qou-beyond-sm-predictive-system-comparison",
  title:
    "Empirical comparison: coupled three-stage beyond-Standard-Model electroweak, quark, and neutrino running and opposite-sign neutral-atomic $Q_{\\beta^-}$ and $Q_\\alpha$ electron rearrangement shifts",
  interprets: "thm:coupled-qou-beyond-sm-predictive-system",
  uses: [
    "thm:coupled-qou-beyond-sm-predictive-system",
    "def:aether-parameter",
  ],
  cites: [
    "georgi-quinn-weinberg1974",
    "pendleton-ross1981",
    "chetyrkin-kniehl-steinhauser1997",
    "antusch-drees-kersten-lindner-ratz2001",
    "thomas1927",
    "froman1957",
    "pdg2024",
    "esteban-nufit2024",
    "ame2020",
    "nubase2020",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py",
    witness: "computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "benchmarks",
    "weinberg-angle",
    "bottom-quark-mass",
    "neutrino-masses",
    "beta-decay",
    "alpha-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit coupled comparisons (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) certified in `computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json` against PDG 2024, NuFIT-6.0, AME2020, and NUBASE2020.",
    },
  ],
});
