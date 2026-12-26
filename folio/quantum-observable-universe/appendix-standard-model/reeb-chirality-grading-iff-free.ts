import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-chirality-grading-iff-free",
  title: "A chirality grading odd under an involution exists exactly when the involution is free (given a transversal)",
  lean: { ref: "qou:QOU.StandardModel.Chirality.reeb_odd_grading_iff_free" },
  uses: ["rem:archimedean-chirality", "conj:type-b-folding-cpt"],
  tags: ["appendix", "standard-model", "chirality", "involution"],
  proofs: ["prf:reeb-chirality-grading-iff-free"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers ChiralityGradingConstruction and TypeBFoldingChiralityObstruction. The involution on states is assumed, not derived; the orbit section (transversal) is a hypothesis, exhibited by hand on the eight-state first-generation quark sector. Sorry-free." },
  ],
});
