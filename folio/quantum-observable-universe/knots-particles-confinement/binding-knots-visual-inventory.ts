import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-knots-visual-inventory",
  uses: ["rem:knot-particle-dictionary", "def:atomic-braid"],
  title: "Visual inventory of binding knots",
  interprets: "prop:knot-particle-correspondence",
  tags: [
    "knot",
    "diagram",
    "visual",
    "inventory",
    "unknot",
    "hopf-link",
    "trefoil",
    "figure-eight",
    "borromean",
    "braid-word",
  ],
});
