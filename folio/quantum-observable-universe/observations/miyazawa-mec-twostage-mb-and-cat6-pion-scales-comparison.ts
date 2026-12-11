import { remark } from "../../schema/builders";

export default remark({
  label: "rem:miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison",
  title:
    "Empirical comparison: Miyazawa isovector magnetic exchange on $\\mu_p/\\mu_n$, two-stage Sweedler $M_{H_2}$ running of $\\overline{m}_b(\\overline{m}_b)$, and pion-Compton hadronic observables",
  interprets: "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
  uses: [
    "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
    "conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture",
    "def:aether-parameter",
  ],
  cites: [
    "miyazawa1951",
    "ericson-weise1988",
    "pendleton-ross1981",
    "chetyrkin-kniehl-steinhauser1997",
    "borsanyi-et-al-2015",
    "pdg2024",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py",
    witness: "computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "benchmarks",
    "nucleon-magnetic-moments",
    "bottom-quark-mass",
    "nucleon-scattering",
    "proton-polarizability",
    "deconfinement",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit comparisons (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) certified in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json` against CODATA 2022, PDG 2024, Nijmegen PWA, and lattice QCD.",
    },
  ],
});
