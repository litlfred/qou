import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-hecke-at-two-fano-flags",
  title: "At parameter 2 the three-strand Hecke polynomial counts the flags of the Fano plane",
  lean: {
    ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.hecke_algebra_at_two_every_item",
  },
  proofs: ["prf:three-strand-hecke-at-two-fano-flags"],
  uses: ["def:hecke-normal-form", "prop:hecke-algebra-of-complete-flags"],
  cites: ["iwahori1964"],
  tags: ["hecke-algebra", "bruhat-decomposition", "finite-group", "fano-plane"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:hecke-algebra-at-two-counts-flags. Proved sorry-free over arbitrary [CommRing R] in LightQuarkSplitWeakIsospinAndBruhatPsl27.lean:504.",
    },
  ],
});
