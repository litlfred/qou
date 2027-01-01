import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bernoulli-numbers-integer-recursion",
  title: "An integer recursion for the Bernoulli numbers",
  cites: ["arakawa-ibukiyama-kaneko2014", "lovelace1843"],
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.bernoulli_integer_recursion_every_item" },
  proofs: ["prf:bernoulli-numbers-integer-recursion"],
  uses: ["meqou-geometry-and-mass:prop:bernoulli-integer-recursion", "thm:divided-power-generating-functions"],
  tags: ["bernoulli-numbers", "todd-series", "integrality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.ToddDilogExpansion.bernoulli_integer_recursion_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, Todd cluster). Lean, sorry-free: `ToddDilogExpansion.dyadicToddInt_eq_dyadicCayleyKummer`, with `dyadicToddInt_succ` (recursion), `dyadicToddDiff_mul_one_add_exp_neg_two` (generating function), `dyadicCayleyKummer_bernoulli'_mem_int` and `bernoulli'_eq_dyadicToddInt_div`. In the same file `bernoulli'_isToddSeq` proves for all n that the numbers B'_n solve the Todd recursion of item 4 of thm:divided-power-generating-functions. The relation with the tangent numbers is a remark and is not in Lean." },
  ],
});
