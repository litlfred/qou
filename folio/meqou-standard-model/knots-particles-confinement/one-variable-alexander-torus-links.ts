import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-variable-alexander-torus-links",
  title: "The Alexander polynomial in one variable, and the torus links on two and three strands",
  lean: { ref: "qou:MathlibExt.AlexanderOneVariable.one_variable_alexander", validation: "leanok" },
  uses: ["meqou-foundations:prop:one-variable-alexander-torus", "thm:closed-braid-alexander"],
  cites: ["lickorish1997"],
  proofs: ["prf:one-variable-alexander-torus-links"],
  tags: ["alexander-polynomial", "burau", "torus-knot", "torus-link", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/MathlibExt/AlexanderTorusStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-t2ax. Module lean/MathlibExt/AlexanderOneVariable.lean, no sorry; axioms propext, Classical.choice, Quot.sound. Item 1: minorIdeal_const and isAlexander_const. Item 2: minorIdeal_torus and isAlexander_torus (both signs), burauMinor_pow, burauMinor_neg_pow; the factorisation for even m is delta_even. Item 3: cyc_mul, cyc_mul_of_dvd, with the explicit minors burauMinor_cyc_zero, burauMinor_cyc_one, burauMinor_cyc_two. Item 4: isAlexander_three_four and isAlexander_three_five." },
  ],
});
