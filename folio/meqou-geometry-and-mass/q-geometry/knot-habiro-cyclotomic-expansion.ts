import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:knot-habiro-cyclotomic-expansion",
  title: "Habiro's universal cyclotomic expansion of $N$-dimensional Jones polynomials of a knot",
  lean: {
    ref: "qou:QOU.BraidKnot.HabiroEveryKnot.habiro_theorem",
    validation: "leanok",
  },
  uses: ["thm:coloured-jones-twist-knots"],
  proofs: ["prf:knot-habiro-cyclotomic-expansion"],
  cites: ["habiro2008"],
  tags: ["cyclotomic-expansion", "habiro", "habiro-ring", "kashaev", "knot-invariant", "commutative-ring"],
});
