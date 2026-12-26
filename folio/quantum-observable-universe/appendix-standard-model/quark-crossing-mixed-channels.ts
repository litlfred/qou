import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-crossing-mixed-channels",
  title: "The two mixed eigenvalues of a quark crossing coincide exactly when the colour and weak parameters agree",
  lean: { ref: "qou:QOU.StandardModel.QuarkCrossingMixedChannels.mixed_eq_iff_eq" },
  uses: ["def:labelled-mass-trace"],
  tags: ["quarks", "colour", "weak", "hecke-algebra"],
  proofs: ["prf:quark-crossing-mixed-channels"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers QuarkCrossingMixedChannels. Commutative ring for part 1; strictly ordered commutative ring for parts 2 and 3. Why the quark crossing should satisfy a cubic relation is not derived. Sorry-free, no measured value." },
  ],
});
