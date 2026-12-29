import { remark } from "../../schema/builders";

export default remark({
  label: "rem:garside-amphichirality-and-strong-cp-vanishing-scope",
  title:
    "Tree-level strong-CP vanishing $\\theta_{\\mathrm{QCD}}^{\\mathrm{tree}} = 0$ on the amphichiral Borromean-step subalgebra and isolation of the electroweak quark-mass determinant phase",
  interprets: "thm:garside-amphichirality-and-strong-cp-vanishing",
  uses: [
    "thm:garside-amphichirality-and-strong-cp-vanishing",
    "prop:color-su3-from-g2",
    "prop:sl-n-color-framing",
  ],
  cites: [
    "ellis-gaillard1979",
    "pdg2024",
  ],
  tags: [
    "eightfold-way",
    "strong-cp",
    "amphichirality",
    "color-singlet",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned scope and comparison boundary (`computations/eightfold_way/sm-wall5-garside-amphichirality-strong-cp.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:garside-amphichirality-and-strong-cp-vanishing`, keeping `AmphichiralGluonSingletVacuumPremise` and `ElectroweakLoopThetaBarResidualPremise` uninstantiated.",
    },
  ],
});
