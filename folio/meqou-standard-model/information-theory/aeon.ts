import { definition } from "../../schema/builders";

export default definition({
  label: "def:aeon",
  defines: ["aeon"],
  title: "Aeon",
  tags: [
    "aeon", "jet-horizon", "affine-chart",
    "light-cone", "cyclic-cosmology",
  ],
  lean: { ref: "qou:QOU.AeonInheritance.Aeon",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:def:observable-subcategory",
    "meqou-geometry-and-mass:def:jet-horizon",
    "meqou-geometry-and-mass:def:big-bang-state",
  ],
});
