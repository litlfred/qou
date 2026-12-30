import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:jet-prolongation",
  label: "rem:jet-planck-steps",
  title:
    "Planck steps as jet orders: Taylor approximation of $E$ at the Big Bang",
  tags: [
    "jet-bundle",
    "planck-time",
    "discrete-time",
    "big-bang",
    "taylor-polynomial",
    "chiral-cubic",
    "golden-ratio",
    "brane-tower",
    "information-theory",
    "finite-field",
  ],
  uses: [
    "meqou-geometry-and-mass:rem:discrete-planck-step",
    "meqou-geometry-and-mass:def:information-theoretic-time",
    "meqou-foundations:prop:jet-prolongation",
    "meqou-foundations:def:recursive-brane-tower",
    "meqou-geometry-and-mass:prop:color-elliptic",
    "rem:golden-ratio-degeneration",
    "prop:fermion-boson-knot-link",
  ],
});
