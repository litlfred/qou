import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-hecke-at-two-fano-flags",
  of: "prop:three-strand-hecke-at-two-fano-flags",
  title: "Proof that at parameter 2 the three-strand Hecke polynomial counts the flags of the Fano plane",
  uses: ["prop:three-strand-hecke-at-two-fano-flags"],
  lean: {
    ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.hecke_algebra_at_two_every_item",
  },
});
