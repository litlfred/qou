import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generic-qou-discrete-symmetry-cpt-exhaustion-comparison",
  title:
    "135-dps audit and physical operator-fate ledger for generic-QOU discrete symmetries and CPT",
  interprets: "meqou-foundations:thm:generic-qou-discrete-symmetry-cpt-exhaustion",
  uses: [
    "meqou-foundations:thm:generic-qou-discrete-symmetry-cpt-exhaustion",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "wick-wightman-wigner1952",
    "kobayashi-maskawa1973",
    "pdg2024",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/foundations/generic_qou_discrete_symmetry_cpt_exhaustion_probe.py",
    witness: [
      "computations/foundations/generic-qou-discrete-symmetry-cpt-exhaustion.witness.json",
    ],
  },
  tags: [
    "discrete-symmetry",
    "cpt",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/foundations/generic-qou-discrete-symmetry-cpt-exhaustion.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 135-dps python-flint arb + 125-dps mpmath, max rel diff `8.20e-124`, max arb ball radius `2.61e-135`).",
    },
  ],
});
