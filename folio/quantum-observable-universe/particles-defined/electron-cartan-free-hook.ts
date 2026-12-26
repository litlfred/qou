import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-cartan-free-hook",
  title: "On the hook block the electron inverts the photon vertex, is trace-blind to it, and is the only particle word with that property",
  lean: { ref: "qou:QOU.StandardModel.PhotonElectronDuality.IsBlock.cartan_free_iff" },
  uses: ["prop:electron-higgs-conjugation", "prop:photon-cartan-split", "def:photon", "prop:photon-polarization"],
  cites: ["kassel2008"],
  tags: ["electron", "photon", "hecke-algebra", "hook-block", "trace"],
  proofs: ["prf:electron-cartan-free-hook"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonElectronDuality. Basis-free axioms for the hook block (IsBlock) over a commutative ring, with a quaternion-algebra model showing they are consistent. The word-to-particle assignment is the corpus ansatz. Sorry-free." },
  ],
});
