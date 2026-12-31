import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-algebra-at-two-counts-flags",
  of: "prop:hecke-algebra-at-two-counts-flags",
  title: "Proof: At parameter 2 the three-strand Hecke algebra counts the flags of the Fano plane",
  uses: [
    "prop:hecke-algebra-at-two-counts-flags",
    "meqou-foundations:prop:three-strand-hecke-at-two-fano-flags",
  ],
  lean: { ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.hecke_algebra_at_two_every_item" },
});
