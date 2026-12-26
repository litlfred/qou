import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-qqbar-channel-not-three-four",
  title: "No spin channel of a quark–antiquark state has quantum dimension [3]_q[4]_q",
  lean: { ref: "qou:QOU.EightfoldWay.MesonQQbarChannelNotThreeFour.octet_channel_ne_three_four" },
  uses: ["thm:weinberg-rg-and-strange-meson-channel", "prop:meson-octet-decomposition", "rem:meson-fusion-reading-not-selected"],
  tags: ["eightfold-way", "meson", "kaon", "quantum-dimension", "exclusion", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 3). Covers MesonQQbarChannelNotThreeFour (`octet_channel_ne_three_four`, `singlet_channel_ne_three_four`, `qn_two`). Inputs flagged: the octet and singlet quantum dimensions [2]_q[4]_q and 1 are written into the equations, not proved in this module; the result is about identities in t, not single values of q. Sorry-free; over ℤ, q-integers as Chebyshev polynomials in t = q + q⁻¹." },
  ],
});
