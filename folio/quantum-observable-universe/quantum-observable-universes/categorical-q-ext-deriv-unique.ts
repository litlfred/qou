import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration QOU.QExtDeriv.existsUnique_dq proves, in any $R$-linear preadditive category over a commutative ring, for $d : X \\to Y$ and an idempotent $\\pi_V : Y \\to Y$, that $d_q$ is the unique morphism $D$ with $\\pi_H \\circ D = q^{-1}\\pi_H \\circ d$ and $\\pi_V \\circ D = \\pi_V \\circ d$ (the scalar `qinv` is arbitrary in the Lean). That $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$, that it is idempotent, and that the objects are the graded pieces $\\Omega^k(A)$ are not formalised: they are parameters and a hypothesis." },
  ],
  label: "prop:categorical-q-ext-deriv-unique",
  title: "Uniqueness of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.QExtDeriv.existsUnique_dq",
    validation: "not_checked",
  },
  uses: ["prop:categorical-q-ext-deriv-exists", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-unique"],
  tags: ["uniqueness", "q-ext-deriv"],
});
