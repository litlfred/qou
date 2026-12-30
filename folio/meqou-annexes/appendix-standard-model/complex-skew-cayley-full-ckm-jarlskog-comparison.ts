import { remark } from "../../schema/builders";

export default remark({
  label: "rem:complex-skew-cayley-full-ckm-jarlskog-comparison",
  title:
    "Certified 85-dps three-generation CKM matrix, $|V_{ub}|$, $\\delta_{\\mathrm{CKM}}$, and Jarlskog $J_{\\mathrm{CP}}$ evaluations at common scale $\\mu_c = 2\\;\\mathrm{GeV}$",
  uses: [
    "thm:complex-skew-cayley-full-ckm-jarlskog",
    "conj:common-scale-skew-cayley-ckm-texture",
    "prose:sm-params-ckm",
  ],
  cites: [
    "cabibbo1963",
    "kobayashi-maskawa1973",
    "wolfenstein1983",
    "fritzsch-xing1995",
    "fritzsch-xing2000",
    "pdg2024",
  ],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "cp-violation",
    "jarlskog-invariant",
    "empirical-comparison",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/ckm_full_3gen_jarlskog_probe.py",
    witness: "computations/standard_model/ckm-full-3gen-jarlskog.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Certified at 85 dps (`WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `free_parameters = 0`, `selected = \"none\"`, 8 passed assertions) in `computations/standard_model/ckm_full_3gen_jarlskog_probe.py` -> `computations/standard_model/ckm-full-3gen-jarlskog.witness.json`.",
    },
  ],
});
