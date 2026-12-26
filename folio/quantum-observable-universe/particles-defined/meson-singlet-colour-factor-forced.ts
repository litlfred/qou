import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-singlet-colour-factor-forced",
  title: "The ribbon axioms applied to the colour object force the Hopf meson's singlet colour factor: m cubed times q to the sixteenth is one",
  lean: { ref: "qou:QOU.StandardModel.MesonSingletTwistForced.meson_factor_forced" },
  uses: ["def:labelled-mass-trace"],
  tags: ["meson", "colour-singlet", "ribbon-twist", "hecke-type"],
  proofs: ["prf:meson-singlet-colour-factor-forced"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers MesonSingletTwistForced (held reduction (a) of the 2026-12-07 N-table card, meson half; audit docs/audits/2026-12-07-n30-meson-twist.md). Commutative domain. Each hypothesis is a ribbon-category axiom applied to the N34 colour object, stated as a field of MesonDatum (Turaev 1994, Kassel 1995, Bakalov-Kirillov 2001); no ribbon category is constructed. Sorry-free, no measured value." },
  ],
});
