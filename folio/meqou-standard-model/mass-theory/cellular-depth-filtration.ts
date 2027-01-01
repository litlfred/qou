import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cellular-depth-filtration",
  title:
    "Cell-depth filtration of $Z(H_n(q))$: GB-depth $a(\\lambda)=\\sum_i\\binom{\\lambda_i}{2}$, a filtration by ideals that the Goldman involution carries to the $n(\\lambda)$-filtration; conditional parity transfer",
  lean: {
    ref: "qou:QOU.MassCore.CellularDepth.cellular_depth_filtration",
  },
  uses: ["meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: ["kazhdan-lusztig1979", "lusztig2003", "mathas1999", "dipper-james1986", "macdonald1995"],
  tags: ["two-filtration", "gb-depth", "a-function", "kazhdan-lusztig", "centre", "goldman-involution"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved in Lean as one theorem, `cellular_depth_filtration`, over any nonzero commutative ring in which q and 1 + q^2 + ... + q^(2(k-1)), 1 <= k <= n, are units (n = m + 1). It contains the basis of the centre, #(e_lambda) = e_(lambda'), the two statistics, and items 1 to 4 with the ranks of the eigenspaces. #(e_lambda) = e_(lambda') is `HashBlock.hash_blockIdem` in `BraidKnotOctonion/HashBlockIdempotent.lean`. The hypotheses of item 4 are part of the statement. GB-depth is the a-function by owner ruling of 2026-11-16 (issue #8094); the identification of a(lambda) with Lusztig's a-function is background and is not used. Axioms propext, Classical.choice, Quot.sound only.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , and the values $2$ and $3$ of that conjecture need an additional non-vanishing that item 4 does not give" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): is the provable part of [Two-filtration bridge map in full generality](#conj:two-filtration-bridge-general). It" },
  ],
});
