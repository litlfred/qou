import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-three-standard-identity",
  title: "The Amitsur–Levitzki standard polynomial in four variables vanishes on the three-strand Hecke algebra over every commutative ring",
  lean: { ref: "qou:QOU.HeckeH3StandardPolynomial.S4_elem_eq_zero" },
  uses: ["prop:hecke-two-strand-faithful"],
  tags: ["hecke-algebra", "polynomial-identity", "amitsur-levitzki"],
  proofs: ["prf:hecke-three-standard-identity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers HeckeH3StandardPolynomial (namespace QOU.HeckeH3StandardPolynomial). Commutative ring, any h; no hypothesis on q. Sorry-free, no measured value." },
  ],
});
