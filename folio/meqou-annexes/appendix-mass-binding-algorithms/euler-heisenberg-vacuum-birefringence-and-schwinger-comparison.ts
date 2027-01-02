import { remark } from "../../schema/builders";

export default remark({
  label: "rem:euler-heisenberg-vacuum-birefringence-and-schwinger-comparison",
  title:
    "85-dps strong-field QED comparison for Euler--Heisenberg vacuum birefringence, light-by-light scattering, and Schwinger critical fields",
  interprets:
    "meqou-standard-model:thm:euler-heisenberg-vacuum-birefringence-and-schwinger",
  uses: [
    "meqou-standard-model:thm:euler-heisenberg-vacuum-birefringence-and-schwinger",
    "meqou-geometry-and-mass:alg:rationalized-dual-slack-certificate",
  ],
  cites: [
    "schwinger1951",
    "codata2022",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/euler_heisenberg_birefringence_and_schwinger_probe.py",
    witness: [
      "computations/standard_model/euler-heisenberg-birefringence-and-schwinger.witness.json",
    ],
  },
  tags: [
    "euler-heisenberg",
    "vacuum-birefringence",
    "schwinger-field",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/euler-heisenberg-birefringence-and-schwinger.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `f26_status = 'OPEN'`, dual 128-dps python-flint arb + 120-dps mpmath -> 85-dps output, max rel diff `2.49e-120`).",
    },
  ],
});
