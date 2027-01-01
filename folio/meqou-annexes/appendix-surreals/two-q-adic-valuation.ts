import { definition } from "../../schema/builders";

export default definition({
  label: "def:two-q-adic-valuation",
  defines: ["two-q-adic-valuation"],
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.TwoQAdicValuation",
    validation: "trivial",
  },
  title:
    "The $\\{2\\}_q$-adic valuation on the Skein module",
  uses: ["meqou-foundations:def:skein-two-q-adic-valuation", 
    // conj:q-collatz removed (qou-tm3c): the definition is the (q+1)-adic valuation of a polynomial; it does not use the Collatz map.
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean sibling `TwoQAdicValuation` is `def TwoQAdicValuation := trivial`: it names the construction and formalises none of it. The valuation $v_{\\{2\\}}(P) = \\max\\{k : \\{2\\}_q^k \\mid P\\}$ is stated in the narrative only. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 4, owner card 2026-12-29); bean qou-da6d." },
  ],
  tags: [
    "contact-order",
    "adic-valuation",
    "skein-module",
    "divisor",
  ],
});
