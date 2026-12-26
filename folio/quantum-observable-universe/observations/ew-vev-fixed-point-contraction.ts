import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-vev-fixed-point-contraction",
  title: "The electroweak vev fixed point is a contraction, and iteration is the loop expansion",
  lean: { ref: "qou:QOU.StandardModel.VevResolventContraction.iterate_error" },
  uses: ["ident:electroweak-vev-fixed-point"],
  tags: ["electroweak", "higgs-vev", "fixed-point", "resolvent", "free-probability"],
  proofs: ["prf:ew-vev-fixed-point-contraction"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers VevResolventContraction. Strictly ordered commutative ring; the map F enters only through F(x) D(x) = 1. Generic in T, H, c; no measured value. Sorry-free." },
  ],
});
