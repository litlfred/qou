import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-free-projector",
  title: "The projector onto colour-free strand sets keeps the left--right group and the exchange",
  lean: { ref: "qou:QOU.StandardModel.ColourFreeProjector.colour_free_projector", validation: "not_checked" },
  uses: ["meqou-foundations:prop:split-bundle-block-neutral-projector", "prop:even-strand-generation", "prop:higgs-pair-on-strand-sets"],
  cites: ["chang-mohapatra-parida1984", "hall-harigaya2018"],
  tags: ["electroweak", "left-right", "higgs", "colour", "strand-sets"],
});
