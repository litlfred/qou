import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chiral-matter-anomaly-exhaustion-and-sm-uniqueness-comparison",
  title:
    "128-dps chiral anomaly exhaustion certification and collider comparison for $N_g = 3$ versus $N_g = 4$",
  interprets: "thm:chiral-matter-anomaly-exhaustion-and-sm-uniqueness",
  uses: [
    "thm:chiral-matter-anomaly-exhaustion-and-sm-uniqueness",
    "prop:sm-constituents-complete",
  ],
  cites: [
    "geng-marshak1989",
    "minahan-ramond-warner1990",
    "witten1982",
    "lep-ewg2006",
    "janot-jadach2020",
    "pdg2024",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/chiral_matter_anomaly_exhaustion_probe.py",
    witness: [
      "computations/standard_model/chiral-matter-anomaly-exhaustion.witness.json",
    ],
  },
  tags: [
    "anomaly-exhaustion",
    "three-generations",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/chiral-matter-anomaly-exhaustion.witness.json` (`q0Anchor = 'independent'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, 128-dps `flint.arb` vs 120-dps `mpmath` + exact SymPy across 36 certified quantities, max dual-engine gap `3.22199647315e-118`, LEP EWWG 2006, Janot-Jadach 2020, and PDG 2024 LHC ggF benchmarks).",
    },
  ],
});
