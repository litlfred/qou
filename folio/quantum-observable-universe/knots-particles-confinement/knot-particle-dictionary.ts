import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:knot-particle-correspondence",
  label: "rem:knot-particle-dictionary",
  title: "Knot–particle dictionary",
  tags: [
    "knot",
    "particle",
    "dictionary",
    "mass",
    "borromean",
    "fermion",
    "boson",
    "torus-knot",
    "jones-polynomial",
  ],
  foreshadows: ["prop:fermion-boson-knot-link"],
  uses: [
    "def:localized-knot",
    "prop:knot-eigenbasis-complete",
    "def:antiparticle",
  ],
});
