import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:iota-odd-block-functionals",
  title: "The block weights one, zero and minus one are exactly the three-strand Hecke functionals that are odd under the involution sending a letter to minus its inverse",
  lean: { ref: "qou:QOU.AlphaEM.IotaOdd.iota_odd_iff" },
  uses: ["prop:full-matrix-trace-unique"],
  tags: ["hecke-algebra", "involution", "block-functional"],
  proofs: ["prf:iota-odd-block-functionals"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers IotaOddTrace (namespace QOU.AlphaEM.IotaOdd). Commutative ring with q, 2 and q^2 + 1 + q^{-2} units. The overall scale is not fixed. Sorry-free, no measured value." },
  ],
});
