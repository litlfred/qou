import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:figure-eight-kashaev-hermitian-lower-bound",
  title: "The figure-eight Kashaev invariant is a sum of Hermitian squares and is at least $N^2 + (N-1)^2$ at every primitive root",
  lean: {
    ref: "qou:QOU.Core.KashaevHermitianCertificate.kashaev_complex_ge_sq_add_sq",
    validation: "not_checked",
  },
  uses: [
    "prop:figure-eight-kashaev-habiro-reading",
    "thm:volume-conjecture-figure-eight-borromean",
    "thm:figure-eight-kashaev-asymptotic-constant",
  ],
  cites: ["kashaev1997"],
  proofs: ["prf:figure-eight-kashaev-hermitian-lower-bound"],
  tags: [
    "kashaev",
    "figure-eight",
    "root-of-unity",
    "hermitian-square",
    "total-positivity",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d; bean qou-pc7n for the result). Modules: lean/QOU/Core/KashaevHermitianCertificate.lean and lean/QOU/Core/KashaevReflection.lean (both in namespace QOU.Core.KashaevHermitianCertificate), import tree without sorry or axiom. Part 1 is kashaev_eq_sum_hermitian; part 2 is kashaev_ge_sq_add_sq (with qPoch_mul_star_reflect for the reflection identity and pair_eq for the pairing); part 3 is kashaev_complex_ge_sq_add_sq. The Dickson identity used to identify the value at ζ_N with ⟨4₁⟩_N is QOU.Core.TarskiSignKashaev.dicksonC_add_inv.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Written as a separate corollary block (triage owner call 3, the alternative being a second clause of prop:figure-eight-kashaev-habiro-reading). The triage's value 50 at N = 5 is not an integer value: the docstring of TarskiSignKashaev brackets ⟨4₁⟩₅ between 50 and 51, so the block quotes only the equality cases N = 2, 3.",
    },
  ],
});
