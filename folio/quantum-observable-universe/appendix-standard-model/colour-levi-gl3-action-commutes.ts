import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-levi-gl3-action-commutes",
  title: "Under the Levi braiding hypothesis, the colour braidings on W to the n commute with the quantum gl3 generators",
  lean: { ref: "qou:QOU.StandardModel.ColourLeviA2.adjoin_colourStrand_le_centralizer" },
  uses: ["prop:colour-levi-scaled-flip-not-hecke", "prop:quantum-schur-weyl-duality"],
  tags: ["colour", "levi-object", "schur-weyl", "conditional"],
  proofs: ["prf:colour-levi-gl3-action-commutes"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourLeviGl3Action (namespace QOU.StandardModel.ColourLeviA2). Commutative ring k, q a unit; conditional on the class LeviColourGl3Braiding, which has no instance. Only the Jimbo half of Schur–Weyl (braidings lie in the centraliser) is proved, not equality. Sorry-free, no measured value." },
  ],
});
