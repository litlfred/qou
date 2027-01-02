import { remark } from "../../schema/builders";

export default remark({
  label: "rem:higgs-pair-plain-45",
  title: "Comparison: strands alone select the 45 for the top's partner, and its plain form fails the bottom and tau masses",
  interprets: "def:higgs-pair-scale",
  uses: ["def:higgs-pair-scale", "prop:symmetric-square-on-strand-sets", "meqou-foundations:prop:split-bundle-block-neutral-projector", "rem:higgs-pair-fermion-masses", "rem:higgs-pair-bottom-tau"],
  cites: ["hall-harigaya2019"],
  computation: {
    engine: "python",
    script: "computations/standard_model/higgs_pair_plain_45_probe.py",
    witness: "computations/standard_model/higgs-pair-plain-45.witness.json",
    status: "verified",
  },
  tags: ["electroweak", "left-right", "higgs", "fermion-masses", "comparison"],
});
