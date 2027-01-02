import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-in-degree-three",
  title: "An exact solution for the figure-eight knot in degree three",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.figureEight_degreeThree", validation: "leanok" },
  proofs: ["prf:figure-eight-in-degree-three"],
  uses: ["thm:solutions-from-representations", "thm:links-from-braid-words", "fig:figure-eight-regions", "thm:link-diagram-of-degree-k"],
  tags: ["nahm-equation", "link-diagram", "figure-eight"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `figureEight_degreeThree` in `MathlibExt/TileIntegral/DegreeFigureEight.lean`. The matrices, the relations at the crossings and all determinants are computed by the kernel in the quadratic algebra ℤ[ω] (`figureEightColouring`, `figureEight_dets`), and mapped to R. The factorisation of the matrices in the text and the table of the first crossing were computed by a script and are not separate Lean statements. The flags were chosen by a search for small primes only. Numerically the tiles of points of this family have the volume of 4_1 up to sign; this is not used." },
  ],
});
