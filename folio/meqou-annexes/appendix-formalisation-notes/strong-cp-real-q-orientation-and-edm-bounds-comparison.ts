import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strong-cp-real-q-orientation-and-edm-bounds-comparison",
  title:
    "85-dps numerical audit and experimental EDM comparison for real-$q$ determinant and quantum-integer identities (strong CP open)",
  interprets: "meqou-standard-model:thm:strong-cp-real-q-orientation-and-edm-bounds",
  uses: [
    "meqou-standard-model:thm:strong-cp-real-q-orientation-and-edm-bounds",
    "rem:commring-constructivist-trust-boundary",
  ],
  cites: [
    "abel2020-nedm",
    "ellis-gaillard1979",
    "jarlskog1985",
    "khriplovich-vainshtein1994-theta-jarlskog",
    "pdg2024",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/strong_cp_real_q_orientation_and_edm_bounds_probe.py",
    witness: [
      "computations/standard_model/strong-cp-real-q-orientation-and-edm-bounds.witness.json",
    ],
  },
  tags: [
    "strong-cp",
    "electric-dipole-moment",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/strong-cp-real-q-orientation-and-edm-bounds.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 128-dps python-flint arb + 120-dps mpmath -> 85-dps output, max rel diff `4.01e-120`).",
    },
  ],
});
