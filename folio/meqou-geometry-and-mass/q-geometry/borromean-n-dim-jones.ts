import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borromean-n-dim-jones",
  renamedFrom: ["thm:coloured-jones-borromean-rings"],
  title: "The $N$-dimensional Jones polynomial of the Borromean rings",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.FigureEightClosure.colouredJones_borromean",
    validation: "leanok",
  },
  uses: ["thm:coloured-jones-twist-knots"],
  proofs: ["prf:borromean-n-dim-jones"],
  cites: ["habiro2000", "rolfsen"],
  tags: ["coloured-jones", "borromean-rings", "cyclotomic", "habiro", "classical", "knot-invariant"],
});
