import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-on-cube-roots-of-unity",
  title: "The p-th power map on cube roots of unity is the identity for p congruent to 1 mod 3 and swaps the primitive roots for p congruent to 2 mod 3",
  lean: { ref: "qou:QOU.StandardModel.CubeRootFrobeniusSwap.frob_swaps_of_mod_two" },
  uses: ["def:brings-surface"],
  tags: ["cube-roots", "frobenius", "sign-bit"],
  proofs: ["prf:frobenius-on-cube-roots-of-unity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers CubeRootFrobeniusSwap (audit addendum 13). Commutative monoid. No claim about the Prym class is made. Sorry-free, no measured value." },
  ],
});
