import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cup-cap-is-fermi-channel-projector",
  title: "The Temperley–Lieb cup-cap is, up to the scalar [2], the projector onto the minus q inverse channel of the crossing",
  lean: { ref: "qou:QOU.StandardModel.BondWordFermiChannel.fermi_idempotent" },
  uses: ["prop:hecke-sign-channel-is-fermi"],
  tags: ["temperley-lieb", "fermi-channel", "bond-word"],
  proofs: ["prf:cup-cap-is-fermi-channel-projector"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers BondWordFermiChannel. Algebra over a commutative ring with q a unit. Cites Kassel–Turaev §4.1 in the module. Sorry-free, no measured value." },
  ],
});
