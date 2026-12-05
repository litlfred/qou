import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-quartic-complex-volume",
  title:
    "The quartic coefficient of the deformed $4_1$ complex volume: $a_{2k} = -v_{2k-1}/(4k)$, giving $a_4 = i\\sqrt3/24$ from $v_3 = -i\\sqrt3/3$",
  tags: [
    "complex-volume",
    "neumann-zagier",
    "figure-eight",
    "deformed-volume",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightQuarticCoefficient.a₄_eq_neg_v₃_div_eight",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-leading-complex-volume"],
  cites: ["neumann-zagier1985"],
});
