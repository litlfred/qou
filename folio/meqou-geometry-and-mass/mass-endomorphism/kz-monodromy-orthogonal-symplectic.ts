import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kz-monodromy-orthogonal-symplectic",
  title: "The Knizhnik–Zamolodchikov monodromy of the orthogonal and symplectic vector representations",
  lean: { ref: "qou:QOU.Mass.KohnoThm128.kohnoSo" },
  proofs: ["prf:kz-monodromy-orthogonal-symplectic"],
  uses: ["prop:drinfeld-kohno-theorem", "meqou-foundations:prop:orthogonal-symplectic-bmw-kernel", "meqou-foundations:prop:birman-murakami-wenzl-relations-on-a-self-dual-strand"],
  cites: ["kohno1987", "drinfeld1990", "turaev1988", "wenzl1990"],
  tags: ["knizhnik-zamolodchikov", "monodromy", "bmw-algebra", "braid-group", "orthogonal-group", "symplectic-group", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 16). Lean: item 1 is kohnoSo and kohnoSp (KohnoSoProof, KohnoSpProof in QOU/Transcendental/MassTheory/KohnoThm128), for every basis X and every solution of the transport equation; the conjugacy alone is so_kz_conj and sp_kz_conj. The Lean connection is kappa times the sum over ordered pairs, so lambda = 2 kappa and q = exp(pi i kappa). Item 2 is eventually_isBMWRep_kzVec, for at least three strands. Steps: Casimir kzFormOf_casimir, one generator mul_exp_eq_braidGen, equation (3) ThreeStrand.scalar_eq, kernel eventually_ker, conjugation eventually_conj_of_adjoint. The Lean theorem also has the commutation with the quantum group (on the page of the kernel theorem) and the braid relation with spectral parameter (not on the page)." },
  ],
});
