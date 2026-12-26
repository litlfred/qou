import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:h2-writhe-index-character",
  title: "Normal form of powers of the Hecke generator in $H_2(q)$, and the writhe character",
  lean: { ref: "qou:QOU.Excitation.nf_pow",
    validation: "not_checked",
  },
  uses: ["prop:hecke-groebner-shirshov-basis", "def:hecke-normal-form"],
  cites: ["bokut2001"],
  proofs: ["prf:h2-writhe-index-character"],
  tags: ["hecke-algebra", "groebner-shirshov", "normal-form", "writhe", "character", "torus-knot"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/WritheIndexCharacterH2.lean (namespace QOU.Excitation), no sorry and no axiom. Over [CommRing R] with q : Rˣ. The Lean represents b + aσ as the structure H2 with fields b, a; mulS and mulSinv are right multiplication by σ and σ⁻¹ = σ − h; nf folds them from (1, 0); writhe counts letters with sign. Part 1 is nf_pow (lean.ref; a theorem, with projections nf_pow_a, nf_pow_b) and nf_trefoil. Part 2 is chi_nf, via chi_mulS, chi_mulSinv and chi_foldl. The corollary is chi_nf_append_two. Re-centred on the closed form 2026-12-26 (Confinement review, bean qou-luez); prop:hecke-1d-irrep-closed-form-character is referenced in text only, not in uses, because it is conditional. The Lean does not build H₂(q) as an algebra; that the left-to-right reduction computes the coordinates of the image of w in the basis {1, σ} is the n = 2 case of prop:hecke-groebner-shirshov-basis, cited, not re-proved here." },
  ],
});
