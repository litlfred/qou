import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coloured-jones-twist-knots",
  title: "The coloured Jones polynomial of every twist knot",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.TwistKnot.eval_cj_twistKnot",
    validation: "leanok",
  },
  uses: ["prop:coloured-jones-q-holonomic"],
  cites: ["masbaum2003"],
  tags: ["coloured-jones", "twist-knot", "cyclotomic", "habiro", "classical", "knot-invariant"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Lean (bean qou-mas5): `eval_cj_twistKnot` is the statement, for every unit of every commutative ring; `cj_twistKnot` is the case $\\mathbb{Z}[q^{\\pm 1}]$. The diagram is `twistKnot p` (`BraidKnotOctonion/TwistKnotDiagram.lean`), closed by `wellFormed_twistCode`; its state sum as a trace is `value_twistCode`. The $q$-identity is `clasp_sum` (`QCalculus/ClaspSumTransform.lean`), from `rogers_transform` and `vandermonde` (`QCalculus/RogersPolynomialTransform.lean`). The form with Masbaum's coefficient (33) is `normValue_eq_masbaum` with `innerS_natCast`. The cases $0_1$, $3_1$, $4_1$, $5_2$, $6_1$ are in `QOU/MassTheory/TwistKnotColouredJonesExamples.lean`. Axioms propext, Classical.choice, Quot.sound only. That the diagrams with $p = 1, -1, 2, -2$ show the knots of those names is read off the pictures, not proved.",
    },
  ],
});
