import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:annular-label-universal-trace",
  title: "Every trace on an algebra factors uniquely through its cocentre, so the annular label sees exactly what traces see",
  lean: { ref: "qou:QOU.StandardModel.AnnularLabelUniversalTrace.trace_factors" },
  uses: ["def:annular-particle-label", "prop:hecke-three-higher-actions"],
  tags: ["trace", "cocentre", "annular-skein"],
  proofs: ["prf:annular-label-universal-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers AnnularLabelUniversalTrace. Any algebra over a commutative ring. The identification of the HOMFLY skein of the annulus with the Hecke cocentre is cited, not formalised. Sorry-free, no measured value." },
  ],
});
