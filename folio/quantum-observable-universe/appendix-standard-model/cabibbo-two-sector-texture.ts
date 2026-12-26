import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cabibbo-two-sector-texture",
  title: "In the two-sector CKM texture the Cabibbo angle depends on the steps only through a squared sum, splitting lowers it, and equal steps force equal moduli",
  lean: { ref: "qou:QOU.StandardModel.CabibboTwoSectorTexture.splitting_lowers_mixing" },
  uses: ["conj:common-scale-skew-cayley-ckm-texture", "conj:weak-axial-cabibbo-cayley"],
  tags: ["ckm", "cabibbo", "skew-cayley", "texture"],
  proofs: ["prf:cabibbo-two-sector-texture"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers CabibboTwoSectorTexture. Commutative ring; an ordered ring for part 2. Sorry-free, no measured value." },
  ],
});
