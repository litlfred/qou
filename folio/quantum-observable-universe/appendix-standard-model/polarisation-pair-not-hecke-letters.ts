import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polarisation-pair-not-hecke-letters",
  title: "Unit quaternions act transitively on orthogonal polarisation pairs, but no automorphism of the Hecke block carries the two braid letters to generators of such a pair",
  lean: { ref: "qou:QOU.StandardModel.PolarizationHecke.no_automorphism_to_orthogonal_pair" },
  uses: ["prop:exponent-sum-not-hecke-grading"],
  tags: ["polarisation", "hecke-algebra", "quaternion"],
  proofs: ["prf:polarisation-pair-not-hecke-letters"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers PolarizationActionHecke (namespaces QOU.Tetraplectic and QOU.StandardModel.PolarizationHecke). Commutative ring; q and q^2 + 1 units, nontrivial ring. Sorry-free, no measured value." },
  ],
});
