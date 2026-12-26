import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-gamma-gamma-ratio-equivalence",
  title: "On the γγ meson word the kaon-to-pion ratio is a condition on the strange scale",
  lean: { ref: "qou:QOU.EightfoldWay.MesonGammaGammaRatioEquivalence.pair_ratio_iff" },
  uses: ["def:categorical-meson", "prop:strange-ratio-from-kaon-pion-core", "prop:strange-down-ratio-no-word"],
  tags: ["eightfold-way", "meson", "kaon-pion", "quark-scales", "equivalence"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 2). Covers MesonGammaGammaRatioEquivalence. Inputs flagged: the convention-D pair mass S_ab = mu_a z_D + mu_b (z_D - h) is a definition; z_D - h a unit (item 2) and 2 a unit (items 3-4); quark scales are open inputs. Sorry-free; commutative ring." },
  ],
});
