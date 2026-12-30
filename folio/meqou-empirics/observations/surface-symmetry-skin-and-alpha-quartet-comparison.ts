import { remark } from "../../schema/builders";

export default remark({
  label: "rem:surface-symmetry-skin-and-alpha-quartet-comparison",
  title:
    "Empirical comparison: seven-arm zero-fit ablation across $2{,}548$ bindings, $1{,}013$ $Q_{\\beta^-}$ transitions, $1{,}051$ $Q_\\alpha$ emitters, and $37$ $T = 1/2$ mirror doublets",
  interprets: "meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet",
  uses: [
    "meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet",
    "conj:surface-symmetry-skin-and-alpha-quartet-hypothesis",
    "rem:alpha-decay-gamow-tunneling",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "ame2020",
    "myers-swiatecki1969",
    "danielewicz2003",
    "nolen-schiffer1969",
    "strutinsky1967",
    "froman1957",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py",
    witness:
      "computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "nuclear-physics",
    "symmetry-energy",
    "nolen-schiffer",
    "strutinsky",
    "alpha-decay",
    "beta-decay",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-fit seven-arm ablation comparison (`fitted_parameters = 0`, `selected = 'none'`) for `thm:surface-symmetry-skin-and-alpha-quartet` and `conj:surface-symmetry-skin-and-alpha-quartet-hypothesis`, certified in `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`.",
    },
  ],
});
