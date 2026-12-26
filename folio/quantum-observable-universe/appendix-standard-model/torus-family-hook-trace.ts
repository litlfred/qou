import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-family-hook-trace",
  title: "Along the three-strand torus family T(3, 3m+2) the hook trace does not depend on m, so only the writhe distinguishes the family",
  lean: { ref: "qou:QOU.AlphaEM.TorusFamily.torusWord_hook_trace" },
  uses: ["prop:iota-odd-block-functionals"],
  tags: ["torus-knot", "hecke-algebra", "electron-word"],
  proofs: ["prf:torus-family-hook-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers TorusFamilyTrace (namespace QOU.AlphaEM.TorusFamily). Commutative ring, q a unit for the hook statement. Nothing selects m = 1. Sorry-free, no measured value." },
  ],
});
