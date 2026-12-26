import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koide-finite-q-sector-drift",
  title: "At finite q the trace-weighted sector balance misses Koide's two thirds by a gap proportional to (q squared minus 1) squared",
  lean: { ref: "qou:QOU.StandardModel.KoideFiniteQSectorDriftExclusion.finite_q_sector_drift_strictly_breaks_koide" },
  uses: ["prop:koide-from-fibre-dimension", "prop:koide-fibre-generation-weight"],
  tags: ["koide", "finite-q", "schur-weyl", "temperley-lieb"],
  proofs: ["prf:koide-finite-q-sector-drift"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers KoideFiniteQSectorDriftExclusion. Commutative ring; an ordered ring for the inequalities. Sorry-free, no measured value." },
  ],
});
