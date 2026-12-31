import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-strand-hecke-exclusion-and-symmetric-channels",
  title: "Two-strand Hecke braiding splits pair states into the exclusion channel and the symmetric channel",
  proofs: ["prf:two-strand-hecke-exclusion-and-symmetric-channels"],
  uses: [],
  lean: {
    ref: "qou:QOU.EightfoldWay.HeckeSignChannelIsFermi.hecke_sign_channel_is_fermi",
  },
  tags: ["hecke-algebra", "exclusion-channel", "symmetric-channel", "braiding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:hecke-sign-channel-is-fermi using the canonical Volume 0-1 pair terminology (exclusion channel / symmetric channel). Proved sorry-free in HeckeSignChannelIsFermi.lean:228.",
    },
  ],
});
