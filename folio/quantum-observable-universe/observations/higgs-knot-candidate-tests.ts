import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-knot-candidate-tests",
  title: "Two structural tests of the Higgs knot readings point in opposite directions, and the literal S5 test excludes both",
  lean: { ref: "qou:QOU.StandardModel.HiggsSelfConjugacyTest.no_torus_or_fig8_passes_both" },
  uses: ["conj:higgs-t28", "def:antiparticle", "prop:fermion-boson-knot-link"],
  cites: ["rolfsen", "milnor1968", "birman1974"],
  tags: ["higgs", "knot", "self-conjugacy", "figure-eight", "torus-link", "bring-surface"],
  proofs: ["prf:higgs-knot-candidate-tests"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers HiggsSelfConjugacyTest and HiggsS5EquivarianceTest (beans qou-pgzo, qou-ukqh; audit docs/audits/2026-12-04-electroweak-gap-map.md section 7). Owner ruling 2026-12-04: both Higgs readings (4_1 and T(2,8)) stay open; these results drop neither. Sorry-free." },
  ],
});
