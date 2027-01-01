import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-pair-scale-comparison",
  title: "Comparison: the mixing angle if the self-coupling fixes the left--right stage",
  interprets: "conj:higgs-pair-scale",
  uses: ["conj:higgs-pair-scale", "rem:left-right-one-coupling-comparison", "meqou-foundations:prop:split-bundle-reflection-single-norm", "rem:higgs-pair-fermion-masses"],
  cites: ["pdg2024", "hall-harigaya2018", "hall-harigaya2019", "buttazzo-etal2013"],
  computation: {
    engine: "python",
    script: "computations/standard_model/higgs_pair_matching_probe.py",
    witness: "computations/standard_model/higgs-pair-matching.witness.json",
    status: "verified",
  },
  tags: ["electroweak", "weinberg-angle", "left-right", "higgs", "comparison"],
});
