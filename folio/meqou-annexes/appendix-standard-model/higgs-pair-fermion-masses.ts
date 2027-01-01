import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-pair-fermion-masses",
  title: "What the pair of doublets allows for the quark and lepton masses",
  interprets: "conj:higgs-pair-scale",
  uses: ["conj:higgs-pair-scale", "meqou-foundations:prop:split-bundle-ladder-pair-operators", "meqou-foundations:prop:split-bundle-block-neutral-projector"],
  cites: ["hall-harigaya2018", "hall-harigaya2019"],
  computation: {
    engine: "python",
    script: "computations/standard_model/higgs_pair_matching_probe.py",
    witness: "computations/standard_model/higgs-pair-matching.witness.json",
    status: "verified",
  },
  tags: ["electroweak", "left-right", "higgs", "fermion-masses", "comparison"],
});
