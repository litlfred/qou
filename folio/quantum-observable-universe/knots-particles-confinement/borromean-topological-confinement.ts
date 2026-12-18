import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:borromean-baryon",
  label: "rem:borromean-topological-confinement",
  title: "Topological three-body inseparability",
  tags: [
    "borromean",
    "color-confinement",
    "brunnian",
    "unknot",
    "quark-isolation",
    "topology",
  ],
  uses: [
    "def:borromean-baryon",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/wilson_arealaw_multilevel_tau_probe.py",
    witness:
      "computations/eightfold_way/wilson-arealaw-multilevel-tau.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
