import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-haar-degree-three",
  title: "The degree-three Haar projector of O_q(SL₃) from the three-strand q-antisymmetriser",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarDegreeThree.haarProj_idem" },
  uses: ["prop:haar-link-integral-premise"],
  tags: ["confinement", "wilson-loop", "area-law", "haar-state", "hecke-algebra", "q-antisymmetriser"],
  proofs: ["prf:colour-haar-degree-three"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourHaarDegreeThree (epic qou-f2xg). Hecke algebra over a commutative ring with q q⁻¹ = 1; Q a unit. Sorry-free, no measured value." },
  ],
});
