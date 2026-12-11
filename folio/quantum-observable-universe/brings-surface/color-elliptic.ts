import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-elliptic",
  lean: { ref: "qou:QOU.BringsSurface.ColourEllipticBlock.color_elliptic_block",
    validation: "not_checked",
  },
  title: "Color cubic and its elliptic curves",
  uses: ["rem:braid-group-action", "rem:holonomy-trefoil"],
  proofs: ["prf:color-elliptic"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/color-elliptic-0.svg", blockIndex: 0, hash: "3b18553affcb" },
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Formalised under the owner ruling of 2026-12-11 (\"Formalise now\"): `QOU/BringsSurface/BringColourEllipticBlock.lean`, `color_elliptic_block`, sorry-free, over any field of characteristic zero. It proves: $h_3(x_2,x_0,x_1)=0$ on Bring's surface (explicit ideal identity); smoothness of the plane cubic (Nullstellensatz certificates $60X^4, 60z^4, 60w^4$ in the Jacobian ideal); the projective equivalence with 50a1 (from `ColourCubicIso50a1.lean`); discriminant $=-D(z,w)$ and the criterion that two colour roots coincide exactly over a zero of $D$; $D(1,0)=16$; $D(z,1)$ separable with six distinct zeros over an algebraically closed field of characteristic zero (Bézout certificate); $\\mathcal{E}_z$ is the Weierstrass curve $[0,z+1,0,z^2+z+1,z^3+z^2+z+1]$ with $\\Delta = -16D(z,1)$, elliptic exactly off the zeros of $D$, and $j(\\mathcal{E}_z) = 256(2z^2+z+2)^3/D(z,1)$, non-constant. Cited, not formalised: genus $1$ of a smooth plane cubic (degree–genus formula) and invariance of $j$ under projective equivalence. The old caveat below is superseded; `color_elliptic_of_powerSum` is kept.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration color_elliptic only defines the cubic as a proposition, and color_elliptic_of_powerSum proves that any $X \\neq z$ with equal power-sum quartics satisfies it; smoothness, genus $1$, the birational map to 50a1, the branch sextic and the monodromy are not formalised.",
    },
  ],
});
