import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wilson-loop-central-idempotent-area-law",
  title: "Orthogonal central idempotents give the Wilson-loop area law with no perimeter term",
  lean: { ref: "qou:QOU.StandardModel.ColourWilsonLoopAreaLaw.wilson_area_law" },
  uses: ["prop:plaquette-loop-area-law"],
  cites: ["migdal1975", "witten1991"],
  tags: ["confinement", "wilson-loop", "area-law", "central-idempotent"],
  proofs: ["prf:wilson-loop-central-idempotent-area-law"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourWilsonLoopAreaLaw (epic qou-f2xg). Commutative R-algebra Z with a complete family of orthogonal idempotents; the strict-decay part over an ordered ring. Sorry-free, no measured value." },
  ],
});
