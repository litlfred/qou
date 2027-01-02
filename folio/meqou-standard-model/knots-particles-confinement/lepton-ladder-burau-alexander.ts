import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-burau-alexander",
  title: "The lepton ladder's Alexander polynomials from the coloured Burau matrices",
  tags: ["generation", "leptons", "alexander-polynomial", "burau", "three-braid", "two-component-link"],
  lean: { ref: "qou:QOU.BringsSurface.LeptonAlexander.ladder_alexander", validation: "leanok" },
  uses: ["rem:knot-particle-dictionary", "meqou-foundations:thm:closed-labelled-braid-alexander"],
});
