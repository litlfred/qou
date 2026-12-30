import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-elliptic",
  lean: { ref: "qou:QOU.BraidKnotOctonion.ColourCurve.color_elliptic_every_item",
    validation: "not_checked",
  },
  title: "Color cubic and its elliptic curves",
  uses: ["rem:braid-group-action", "meqou-foundations:rem:holonomy-trefoil"],
  proofs: ["prf:color-elliptic"],  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.ColourCurve.color_elliptic_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain: the algebraic content is now in Lean, `QOU/BringsSurface/ColorEllipticStatement.lean` (`color_elliptic_statement`): the cubic lies in the power-sum ideal, the projective equivalence with 50a1 both ways, $c_4 = 25$, $\\Delta = -1250$, $j = -25/2$, the discriminant $-D(z,1)$, $D(1,0) = 16$, and $j(\\mathcal{E}_z)$ at $z = 0, 2$. lean.ref moves there from `color_elliptic_of_powerSum` (the elimination step only). \"six zeros\" became \"the zeros\": that $D$ is squarefree is not proved here. Smoothness of the colour curve is now argued from the equivalence with 50a1." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration color_elliptic only defines the cubic as a proposition, and color_elliptic_of_powerSum proves that any $X \\neq z$ with equal power-sum quartics satisfies it; smoothness, genus $1$, the birational map to 50a1, the branch sextic and the monodromy are not formalised.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/color-elliptic-0.svg", blockIndex: 0, hash: "3501db10f2cf" },
  ],

});
