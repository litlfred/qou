import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:k4-transported-colour-braid-no-go",
  title: "The transported colour–flavour crossing braids only at the undeformed point",
  lean: {
    ref: "qou:QOU.EightfoldWay.Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one",
  },
  uses: ["prop:colour-transport-sign-twist"],
  tags: ["eightfold-way", "colour", "hecke", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 5). Covers Su3ColourK0K4LevelThreeChannelAndStrongCpFraming (Section 1). The K4 generators are a definition taken from the probe; only the 4x4 block (2,1)_c ⊗ (2,1)_f is treated, not the 216-dimensional space. Named class FrameworkNativeSu3ColourActionPremise has no instance. Sorry-free; strict ordered commutative ring with p·p⁻¹ = 1, q·q⁻¹ = 1, 0 < p, 0 < q." },
  ],
});
