import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hochschild-koszul-cohomology-deformation-exhaustion-comparison",
  title:
    "85-dps numerical audit of quantum-plane Koszul--Hochschild coboundary coefficients and multi-sector deformation gap",
  interprets:
    "meqou-geometry-and-mass:thm:hochschild-koszul-cohomology-deformation-exhaustion",
  uses: [
    "meqou-geometry-and-mass:thm:hochschild-koszul-cohomology-deformation-exhaustion",
    "rem:commring-constructivist-trust-boundary",
  ],
  cites: [
    "gerstenhaber1963",
    "gerstenhaber1964",
    "manin1988",
    "weibel1994",
    "kassel1995",
    "loday-1998",
    "polishchuk-positselski2005",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/qou_hochschild_koszul_cohomology_exhaustion_probe.py",
    witness: [
      "computations/standard_model/qou-hochschild-koszul-cohomology-exhaustion.witness.json",
    ],
  },
  tags: [
    "hochschild-cohomology",
    "koszul-duality",
    "kunneth",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/qou-hochschild-koszul-cohomology-exhaustion.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 120-dps python-flint arb + mpmath -> 85-dps output, max rel diff `4.09e-130`).",
    },
  ],
});
