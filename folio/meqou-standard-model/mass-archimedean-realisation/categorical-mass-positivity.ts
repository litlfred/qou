import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-mass-positivity",
  title:
    "Structural positivity of categorical mass and action",
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-geometry-and-mass:def:cemetery-group",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
  ],
  cites: [
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "positivity",
    "categorical-mass",
    "klr",
    "computational-shortcut",
  ],
  interprets: "meqou-geometry-and-mass:def:mass-identity",
});
