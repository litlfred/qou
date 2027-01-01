import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-hecke-at-two-fano-flags",
  renamedFrom: ["prop:hecke-algebra-at-two-counts-flags"],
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
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.hecke_algebra_at_two_every_item. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Part III of `LightQuarkSplitWeakIsospinAndBruhatPsl27.lean`. `GenericQToPrimePowerKleinBridgePremise` has a consistency witness only. Sorry-free over arbitrary `[CommRing R]`.",
    },
  ],
});
