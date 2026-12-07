import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `CategoricalQExtDeriv.unique` proves that two bundled $q$-exterior-derivative structures with the same $d$, $\\pi_V$ and $q$ are equal; that $d_q$ is the unique morphism with properties 1–3 (acting as $q^{-1}d$ on horizontal and $d$ on vertical forms) is not formalised." },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body:
        "Restated for the owner ruling of 2026-12-07 that $\\pi_V$ is the contact projection " +
        "$\\varTheta_A \\wedge \\iota_\\xi$ everywhere. The earlier statement read: \"Given fixed $d$, " +
        "$\\pi_V$, and $q$, the categorical $q$-exterior derivative $d_q = q^{-1} d + (1 - q^{-1}) \\pi_V \\circ d$ " +
        "is the unique morphism satisfying: 1. $d_q = q^{-1} d$ on horizontal forms $\\pi_H(\\Omega^k(A))$; " +
        "2. $d_q = d$ on vertical forms $\\pi_V(\\Omega^k(A))$; 3. $d_q$ is $R$-linear in the components.\" " +
        "That version is true when $\\pi_V$ is the torus-weight projection (now $\\mathrm{wt}_{\\neq 0}$), " +
        "which commutes with $d$. For the contact projection it is false: on $\\mathbb{R}^3$ with " +
        "$\\varTheta = dz - y\\,dx$ and $\\xi = \\partial_z$ the function $z$ is horizontal but " +
        "$d_q z = q^{-1}dz + (1 - q^{-1})\\varTheta \\neq q^{-1}dz$. The restated conditions prescribe the " +
        "horizontal and vertical parts of the output of $d_q$, which characterise it for any idempotent " +
        "$\\pi_V$. The caveat above still describes the Lean declaration; its parenthetical paraphrase " +
        "of properties 1-3 refers to the earlier statement.",
    },
  ],
  label: "prop:categorical-q-ext-deriv-unique",
  title: "Uniqueness of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.CategoricalQExtDeriv.unique",
    validation: "not_checked",
  },
  uses: ["prop:categorical-q-ext-deriv-exists", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-unique"],
  tags: ["uniqueness", "q-ext-deriv"],
});
