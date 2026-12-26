import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-block-characters",
  title: "The photon characters on the three blocks of H3 give the weights (1, 0, -1) only for a charged photon",
  lean: { ref: "qou:QOU.AlphaEM.PhotonBlocks.photon_chars_supertrace_iff" },
  uses: ["def:photon", "prop:photon-polarization"],
  proofs: ["prf:photon-block-characters"],
  tags: ["photon", "hecke-algebra", "characters", "alpha-em"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonBlockCharacters (bean qou-15sj). Commutative ring with q a unit; the iff needs a domain. Sorry-free." },
  ],
});
