import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:torus-knot-generators",
  label: "rem:torus-knot-generators-interpretation",
  title: "Physical interpretation of the torus-knot generators",
  uses: [
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "meqou-geometry-and-mass:prop:s5-equivariant-torus-knots",
    "meqou-geometry-and-mass:prop:cohomological-embedding",
    "meqou-geometry-and-mass:rem:color-tube-interpretation",
    "meqou-foundations:def:recursive-brane-tower",
    "ident:electroweak-higgs-torus-link-triplet",
    "meqou-foundations:prop:one-variable-alexander-torus",
  ],
});
