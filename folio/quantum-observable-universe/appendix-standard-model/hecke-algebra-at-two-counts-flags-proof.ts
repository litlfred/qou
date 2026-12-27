import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-algebra-at-two-counts-flags",
  of: "prop:hecke-algebra-at-two-counts-flags",
  title: "Proof: At parameter 2 the three-strand Hecke algebra counts the flags of the Fano plane",
  uses: ["prop:hecke-algebra-at-two-counts-flags"],
  lean: { ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.iwahori_gl3_f2_psl27_hurwitz_and_local_patch_gap" },
});
