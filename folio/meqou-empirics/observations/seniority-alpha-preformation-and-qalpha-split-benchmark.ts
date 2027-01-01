import { remark } from "../../schema/builders";

export default remark({
  label: "rem:seniority-alpha-preformation-and-qalpha-split-benchmark",
  title:
    "Empirical comparison of self-consistent $Q_\\alpha$ binding-slope splits across $1{,}051$ emitters and Gamow preformation residuals",
  interprets: "meqou-standard-model:prop:seniority-alpha-preformation-and-qalpha-split",
  uses: [
    "meqou-standard-model:prop:seniority-alpha-preformation-and-qalpha-split",
  ],
  cites: ["ame2020", "gamow1928", "mayer1949", "mayer1955"],
  tags: [
    "alpha-decay",
    "ame2020",
    "benchmark",
    "preformation",
    "seniority",
    "coulomb-shape-factor",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "85-dps comparison-boundary evaluation (`0` fitted parameters) backed by `computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.witness.json`, `computations/probes/alpha_seniority_preformation/alpha_seniority_preformation_probe.witness.json`, and unified Coulomb shape factor `computations/coulomb_energy.py::shape_factor` (`0s` $q$-Hankel $f = 0.520011$ for $A \\le 4$, uniform ball $(3/5)^{3/2} = 0.464758$ for $A \\ge 5$).",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.py",
    witness: "computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.witness.json",
    status: "experimental",
  },
});
