import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `CategoricalQExtDeriv.unique` proves that two bundled $q$-exterior-derivative structures with the same $d$, $\\pi_V$ and $q$ are equal; that $d_q$ is the unique morphism with properties 1–3 (acting as $q^{-1}d$ on horizontal and $d$ on vertical forms) is not formalised." },
  ],
  label: "prop:categorical-q-ext-deriv-unique",
  title: "Uniqueness of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.CategoricalQExtDeriv.unique",
    validation: "not_checked",
  },
  uses: ["prop:categorical-q-ext-deriv-exists"],
  proofs: ["prf:categorical-q-ext-deriv-unique"],
  tags: ["uniqueness", "q-ext-deriv"],
});
