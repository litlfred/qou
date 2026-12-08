import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-ext-deriv-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration QOU.QExtDeriv.dq defines $d_q = q^{-1}d + (1-q^{-1})\\pi_V \\circ d$ for arbitrary morphisms $d : X \\to Y$ and $\\pi_V : Y \\to Y$ in an $R$-linear preadditive category (written with a scalar `qinv`); its being well typed is the existence statement. That $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$ and that the objects are the graded pieces $\\Omega^k(A)$ are not formalised: both are parameters." },
  ],
  title: "Existence of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.QExtDeriv.dq",
    validation: "not_checked",
  },
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-exists"],
  tags: ["existence", "q-ext-deriv", "q-deformed"],
});
