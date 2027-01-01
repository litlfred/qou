import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-block-neutral-projector",
  renamedFrom: ["prop:colour-free-projector"],
  title: "The block-neutral projector on a split $(3, 2)$ bundle and its stabilizer",
  lean: { ref: "qou:QOU.StandardModel.ColourFreeProjector.colour_free_projector", validation: "not_checked" },
  uses: ["prop:split-bundle-ladder-pair-operators"],
  tags: ["algebra", "split-strand-bundle", "projector", "combinatorics"],
});
