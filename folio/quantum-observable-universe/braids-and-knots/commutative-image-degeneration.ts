import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:commutative-image-degeneration",
  title: "In a commutative ring the braid relation identifies two Hecke generators",
  lean: { ref: "qou:QOU.Eightfold.braid_forces_eq" },
  uses: ["prop:hecke-groebner-shirshov-basis"],
  tags: ["hecke-algebra", "operator-basis", "commutative-image", "no-go"],
  proofs: ["prf:commutative-image-degeneration"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 7). Covers CommutativeImageDegeneration. Hypotheses: R a commutative ring; s0, s1 satisfy s*s = (q - qi)*s + 1 for arbitrary q, qi in R (no q*qi = 1 needed for the collapse); braid relation s0 s1 s0 = s1 s0 s1. The two-eigenvalue statement also needs IsDomain R and q*qi = 1. The span clauses of `operator_basis_degenerates` use `Ideal.span {1, s0}`, which contains 1 and so is all of R; they give no dimension bound. No manifold, skein module or divisor appears; the rank-1 premise linking this to the exceptional divisor is not proved. Sorry-free; any commutative ring." },
  ],
});
