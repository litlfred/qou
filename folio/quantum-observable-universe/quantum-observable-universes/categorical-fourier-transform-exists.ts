import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `CategoricalFourier.exists` constructs $\\mathcal{F}$ by evaluating an assumed categorical Laplace transform at points $s_j$, with the convolution property inherited from that transform's assumed multiplicativity; the Peter–Weyl decomposition over $\\mathbb{Z}[q, q^{-1}]$ and the monoidality of $\\mathcal{F}$ as a functor are not formalised." },
  ],
  label: "prop:categorical-fourier-exists",
  title: "Existence of the categorical Fourier transform",
  lean: { ref: "qou:QOU.CategoricalFourier.exists",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-fourier",
    "prop:categorical-laplace-exists",
    "prop:categorical-coordinate-ring",
    "conj:categorical-laplace-monoidal",
  ],
  proofs: ["prf:categorical-fourier-exists"],
  tags: ["existence", "fourier", "peter-weyl"],
});
