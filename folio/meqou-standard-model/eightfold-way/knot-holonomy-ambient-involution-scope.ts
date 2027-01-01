import { remark } from "../../schema/builders";

export default remark({
  label: "rem:knot-holonomy-ambient-involution-scope",
  title: "An outer automorphism of the ambient group does not make a representation complex",
  lean: { ref: "qou:QOU.Eightfold.AmbientInvolutionDoesNotDecideType.fsType_not_determined_by_dual" },
  uses: ["prop:knot-holonomy-self-dual-routes"],
  tags: ["eightfold-way", "holonomy", "scope"],
});
