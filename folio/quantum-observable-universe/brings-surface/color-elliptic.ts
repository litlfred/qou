import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-elliptic",
  lean: { ref: "qou:QOU.BringsSurface.ColourEllipticBlock.color_elliptic_six_zeros",
    validation: "not_checked",
  },
  title: "Color cubic and its elliptic curves",
  uses: ["rem:braid-group-action", "rem:holonomy-trefoil"],
  proofs: ["prf:color-elliptic"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/color-elliptic-0.svg", blockIndex: 0, hash: "3b18553affcb" },
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Stronger statement restored (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md): \"six distinct zeros of D\" is back in items 1 and 2, and the prose is ring-first: the algebra is stated over an integral domain $R$ in which $60$ is a unit, $\\mathcal{E}_z$ is elliptic exactly when $D(z,1)$ is a unit (over a field: $D(z,1) \\ne 0$), and $j(\\mathcal{E}_z) \\cdot D(z,1) = 256(2z^2+z+2)^3$ without division. lean.ref moves to the new bundle `QOU.BringsSurface.ColourEllipticBlock.color_elliptic_six_zeros` in the sibling `.lean`: `color_elliptic_full` conjoined with `sextic_six_roots` (over a $\\mathbb{Q}$-algebra domain in which $D(z,1)$ has six roots with multiplicity they are distinct) and `sextic_six_roots_algClosure` (exactly six distinct zeros over the algebraic closure of $\\mathbb{Q}$, hence over $\\mathbb{C}$). The proof gives the Bézout certificate. Cited, not formalised: genus $1$ of a smooth plane cubic (degree–genus formula) and invariance of $j$ under projective equivalence." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain: the algebraic content is now in Lean, `QOU/BringsSurface/ColorEllipticStatement.lean` (`color_elliptic_statement`): the cubic lies in the power-sum ideal, the projective equivalence with 50a1 both ways, $c_4 = 25$, $\\Delta = -1250$, $j = -25/2$, the discriminant $-D(z,1)$, $D(1,0) = 16$, and $j(\\mathcal{E}_z)$ at $z = 0, 2$. lean.ref moves there from `color_elliptic_of_powerSum` (the elimination step only). \"six zeros\" became \"the zeros\": that $D$ is squarefree is not proved here (superseded 2026-12-11: `sextic_separable` in `BringColourEllipticBlock.lean` proves it; see the note of that date). Smoothness of the colour curve is now argued from the equivalence with 50a1." },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Formalised under the owner ruling of 2026-12-11 (\"Formalise now\"); lean.ref repointed by the 2026-12-11 merge review to the bundle `QOU.BringsSurface.ColourEllipticBlock.color_elliptic_full` in `QOU/BringsSurface/BringColourEllipticBlock.lean`, sorry-free: main's `color_elliptic_statement` together with `color_elliptic_block` over any field of characteristic zero. `color_elliptic_block` proves: $h_3(x_2,x_0,x_1)=0$ on Bring's surface (explicit ideal identity); smoothness of the plane cubic (Nullstellensatz certificates $60X^4, 60z^4, 60w^4$ in the Jacobian ideal); the projective equivalence with 50a1 (from `ColourCubicIso50a1.lean`); discriminant $=-D(z,w)$ and the criterion that two colour roots coincide exactly over a zero of $D$; $D(1,0)=16$; $D(z,1)$ separable of degree $6$, so six distinct zeros over an algebraically closed field of characteristic zero (Bézout certificate); $\\mathcal{E}_z$ is the Weierstrass curve $[0,z+1,0,z^2+z+1,z^3+z^2+z+1]$ with $\\Delta = -16D(z,1)$, elliptic exactly off the zeros of $D$, and $j(\\mathcal{E}_z) = 256(2z^2+z+2)^3/D(z,1)$. So the bundle proves the \"is an elliptic curve\" and \"degenerates at the zeros of $D$\" clauses of item 2, which `color_elliptic_statement` alone does not; the proof now gives the direct smoothness certificate and the Weierstrass form. Could be strengthened (owner decision): $D$ has six distinct zeros, which the statement dropped as unproved. Cited, not formalised: genus $1$ of a smooth plane cubic (degree–genus formula) and invariance of $j$ under projective equivalence. `color_elliptic_of_powerSum` is kept.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration color_elliptic only defines the cubic as a proposition, and color_elliptic_of_powerSum proves that any $X \\neq z$ with equal power-sum quartics satisfies it; smoothness, genus $1$, the birational map to 50a1, the branch sextic and the monodromy are not formalised.",
    },
  ],
});
