import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sharp-quartic-anisotropy-a4-hyperplane",
  title: "On the zero-sum hyperplane in five variables the quartic power sum lies between seven-thirtieths and thirteen-twentieths of the squared norm squared, both sharp",
  lean: { ref: "qou:QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge.w4_universal_sharp_quartic_anisotropy_bounds" },
  uses: ["thm:bring-s5-isotropy-and-lattice-greens-pole"],
  tags: ["bring", "isotropy", "quartic-invariant", "a4-lattice"],
  proofs: ["prf:sharp-quartic-anisotropy-a4-hyperplane"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers N64A4StarIsotropyAndN34BringBridge (only its moment and anisotropy statements; the N64 and N34 readings in the module are not part of this block). Commutative ring for the moment identity; strictly ordered commutative ring for the bounds. Sorry-free, no measured value." },
  ],
});
