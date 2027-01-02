import { remark } from "../../schema/builders";

export default remark({
  label: "rem:colour-free-condensate-potential",
  title: "A potential with a local minimum at the colour-free projector",
  interprets: "meqou-foundations:prop:split-bundle-block-neutral-projector",
  uses: ["meqou-foundations:prop:split-bundle-block-neutral-projector"],
  computation: {
    engine: "python",
    script: "computations/standard_model/colour_free_condensate_probe.py",
    witness: "computations/standard_model/colour-free-condensate.witness.json",
    status: "verified",
  },
  tags: ["left-right", "higgs", "colour", "computation"],
});
