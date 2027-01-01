import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:springer-from-point-counts",
  title: "Springer's theorem for $GL_n$ from point counts",
  proofs: ["prf:springer-from-point-counts"],
  lean: { ref: "qou:QOU.Springer.springer_of_topCounts_ring", validation: "leanok" },
  uses: ["meqou-foundations:thm:gln-springer-point-count-correspondence", "prop:nilpotent-fixed-flag-count", "thm:specht-module-recognition"],
  cites: ["shoji2019"],
  tags: ["springer-correspondence", "springer-fibre", "specht-module"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated under the owner's rule of 2026-12-23 07:17:13Z, \"If a proof is over a field, reprove COMMRING r\": $k$ is any field, and the coefficients are any non-zero commutative ring in which $n!$ is a unit, in place of two algebraically closed fields. Lean: `springer_of_topCounts_ring`; the field case is `springer_of_topCounts`. The base $k$ stays a field: the hypotheses count points over finite fields and compare conjugacy classes by ranks. `#print axioms` shows only propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-23", body: "Added on the owner's card choice \"Add it, merge when checks pass\" (2026-12-23 01:50:01Z; bean qou-spg1). Lean: `HeckeTemperleyLieb/SpringerCorrespondenceProof.lean` (`springer_of_topCounts`; `springerThm21_of_pointCounts` is the same for the cohomology data); representations with properties (1) and (2) exist for every k and n (`exists_pointCounts`, `SpringerDataExists.lean`). `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
