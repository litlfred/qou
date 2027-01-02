import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-product-from-alt",
  renamedFrom: ["rem:baryon-product-from-alt-proof-sketch", "prf:baryon-product-from-alt-sketch"],
  of: "prop:baryon-product-from-alt",
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the first display decomposed the rank-3 module V as Sym^3 ⊕ Alt^3 ⊕ Std^{⊕2} with dimensions \"summing to 4\", and the next sentence took it back. Replaced by the correct decomposition of the permutation module. It also identified a triple tensor product with the span of three vectors." },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the commutative-ring identity is `QOU.Archimedean.baryonProductFromAlt`." },
  ],
  title: "The Vandermonde of the colour-sheet velocities",
  uses: ["prop:baryon-product-from-alt", "meqou-geometry-and-mass:rem:color-tube-cubic"],
});
