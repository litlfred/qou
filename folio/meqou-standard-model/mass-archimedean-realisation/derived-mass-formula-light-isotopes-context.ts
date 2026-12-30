import { remark } from "../../schema/builders";

export default remark({
  label: "rem:derived-mass-formula-light-isotopes-context",
  title:
    "Scorecard, p-n splitting, and binding under-prediction for the derived mass formula",
  interprets: "def:derived-mass-formula-light-isotopes",
  tags: ["mass-formula", "light-isotopes", "binding", "codata"],
  uses: ["def:derived-mass-formula-light-isotopes"],
  computation: {
    engine: "python",
    script: "computations/categorical_q_decay_ba_low_isotopes.py",
    witness: "computations/categorical-q-decay-ba-low-isotopes.witness.json",
    status: "verified",
  },
});
