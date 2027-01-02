import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:knot-habiro-cyclotomic-expansion",
  renamedFrom: ["thm:knot-cyclotomic-expansion"],
  title: "Habiro's cyclotomic expansion of the $N$-dimensional Jones polynomials of a knot",
  lean: {
    ref: "qou:QOU.BraidKnot.HabiroEveryKnot.habiro_theorem",
    validation: "leanok",
  },
  uses: ["thm:coloured-jones-twist-knots"],
  cites: ["habiro2008"],
  proofs: ["prf:knot-habiro-cyclotomic-expansion"],
  tags: ["cyclotomic-expansion", "coloured-jones", "habiro", "habiro-ring", "kashaev", "knot-invariant", "classical", "commutative-ring"],
});
