import { remark } from "../../schema/builders";

export default remark({
  label: "rem:general-tower-clifford-bott-and-anomaly-parity-comparison",
  title:
    "130-dps tower census and Tier-2 continuum index comparison for Bott mod-$8$ spinor chirality and anomaly parity",
  interprets:
    "meqou-foundations:thm:general-tower-clifford-bott-and-anomaly-parity",
  uses: [
    "meqou-foundations:thm:general-tower-clifford-bott-and-anomaly-parity",
    "rem:witness-computation-method",
  ],
  cites: [
    "atiyah1971",
    "witten1984",
    "alvarez-gaume-moore-vafa1986",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/general_tower_clifford_bott_spinor_and_anomaly_parity_probe.py",
    witness: [
      "computations/standard_model/general-tower-clifford-bott-spinor-and-anomaly-parity.witness.json",
    ],
  },
  tags: [
    "clifford-algebra",
    "bott-periodicity",
    "anomaly-parity",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/general-tower-clifford-bott-spinor-and-anomaly-parity.witness.json` (`q0Anchor = 'independent'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 130-dps python-flint arb + mpmath exact parity across d = 1..9).",
    },
  ],
});
