import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-colour-excess-second-order",
  title: "The normalised meson colour factor exceeds 1 away from q = 1, but only to second order, and writhe-zero baryon words have singlet factor 1",
  lean: { ref: "qou:QOU.StandardModel.ColourContentMesonProbe.meson_colour_excess_double_zero" },
  uses: ["prop:colour-singlet-unique-character", "def:labelled-mass-trace"],
  tags: ["colour", "meson", "colour-factor", "borromean"],
  proofs: ["prf:meson-colour-excess-second-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourContentMesonProbe (card 2026-12-04 \"Keep open, research slots\"). Polynomial identities over a commutative ring; the inequalities over an ordered field. Reading F = X/Y as the meson colour factor uses the Deligne-product strand model, which is not formalised. Sorry-free, no measured value." },
  ],
});
