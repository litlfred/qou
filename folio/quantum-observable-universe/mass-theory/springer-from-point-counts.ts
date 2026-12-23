import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:springer-from-point-counts",
  title: "Springer's theorem for $GL_n$ from point counts",
  proofs: ["prf:springer-from-point-counts"],
  lean: { ref: "qou:QOU.Springer.springer_of_topCounts", validation: "leanok" },
  uses: ["prop:nilpotent-fixed-flag-count"],
  cites: ["shoji2019"],
  tags: ["springer-correspondence", "springer-fibre", "specht-module"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added on the owner's card choice \"Add it, merge when checks pass\" (2026-12-23 01:50:01Z; bean qou-spg1). Lean: `HeckeTemperleyLieb/SpringerCorrespondenceProof.lean` (`springer_of_topCounts`; `springerThm21_of_pointCounts` is the same for the cohomology data); representations with properties (1) and (2) exist for every k and n (`exists_pointCounts`, `SpringerDataExists.lean`). `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
