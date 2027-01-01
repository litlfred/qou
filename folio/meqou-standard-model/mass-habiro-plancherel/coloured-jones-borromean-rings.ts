import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coloured-jones-borromean-rings",
  title: "The coloured Jones polynomial of the Borromean rings",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.FigureEightClosure.colouredJones_borromean",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:borromean-n-dim-jones", "meqou-geometry-and-mass:thm:coloured-jones-twist-knots"],
  cites: ["habiro2000", "rolfsen"],
  tags: ["coloured-jones", "borromean-rings", "cyclotomic", "habiro", "classical", "knot-invariant"],
});
