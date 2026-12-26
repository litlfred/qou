import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-twelve-dim-channels",
  title: "Every coloured channel of classical dimension 12 has quantum dimension [3]_q[4]_q",
  lean: { ref: "qou:QOU.EightfoldWay.MesonTwelveDimChannels.twelve_channel_qdim" },
  uses: ["thm:weinberg-rg-and-strange-meson-channel", "rem:meson-qqbar-channel-not-three-four"],
  tags: ["eightfold-way", "meson", "kaon", "quantum-dimension", "channel", "classification"],
  proofs: ["prf:meson-twelve-dim-channels"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 3). Covers MesonTwelveDimChannels (`classical_dim_twelve_channels`, `twelve_channel_qdim`, `twelve_channel_qdimR`, `colourless_channel_qdim`, `colourless_channel_qdimR`, `qInt12_ne_qInt34_at_two`). Inputs flagged: the classical dimension 12 and the nontrivial colour factor are hypotheses, not derived; the sl3 quantum dimension is defined by the Weyl formula with division by [2]_q as a ring inverse; the classification is one direction only (the module docstring says iff); 12 is the q = 1 value of [3]_q[4]_q, not the measured m_K²/m_π². Sorry-free; field with q ≠ 0, q − q⁻¹ ≠ 0, q + q⁻¹ ≠ 0 (ring form: q − q⁻¹ and q + q⁻¹ units)." },
  ],
});
