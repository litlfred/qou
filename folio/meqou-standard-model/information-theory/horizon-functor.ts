import { definition } from "../../schema/builders";

export default definition({
  label: "def:horizon-functor",
  defines: ["horizon-functor"],
  title: "Horizon functor",
  tags: [
    "horizon-functor", "aeon", "jet-horizon",
    "boundary", "connected-components",
  ],
  lean: { ref: "qou:QOU.HorizonFunctor",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:def:observable-subcategory",
    "def:aeon",
  ],
});
