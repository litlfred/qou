import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-pair-bottom-tau",
  title: "Comparison: the mixing angle if the bottom and tau masses fix the partner's coupling",
  interprets: "conj:higgs-pair-scale",
  uses: ["conj:higgs-pair-scale", "rem:higgs-pair-fermion-masses", "rem:higgs-pair-scale-comparison"],
  cites: ["hall-harigaya2019", "huang2021", "pdg2024"],
  computation: {
    engine: "python",
    script: "computations/standard_model/higgs_pair_bottom_tau_probe.py",
    witness: "computations/standard_model/higgs-pair-bottom-tau.witness.json",
    status: "verified",
  },
  tags: ["electroweak", "weinberg-angle", "left-right", "higgs", "fermion-masses", "comparison"],
});
