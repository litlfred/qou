import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-strand-hecke-exclusion-and-symmetric-channels",
  renamedFrom: ["prop:hecke-sign-channel-is-fermi"],
  title: "Two-strand Hecke braiding splits pair states into the exclusion channel and the symmetric channel",
  proofs: ["prf:two-strand-hecke-exclusion-and-symmetric-channels"],
  uses: ["prop:exclusion-channel-exterior-square"],
  lean: {
    ref: "qou:QOU.EightfoldWay.HeckeSignChannelIsFermi.hecke_sign_channel_is_fermi",
  },
  tags: ["hecke-algebra", "exclusion-channel", "symmetric-channel", "braiding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.EightfoldWay.HeckeSignChannelIsFermi.hecke_sign_channel_is_fermi. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body: "Sorry-free (`HeckeSignChannelIsFermi.lean`). That a given strand pair occupies the `-q⁻¹` exclusion channel rather than the `q` symmetric channel remains an external input; spin-statistics is not derived.",
    },
  ],
});
