import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-15", body: "The Lean declaration QOU.ContactProjection.q_ext_deriv_unique proves both parts, ring-first, in any $R$-linear preadditive category over a commutative ring: (i) the main statement for $d : X \\to Y$ and an idempotent $\\pi_V$ (QOU.QExtDeriv.existsUnique_dq; the scalar `qinv` is arbitrary, its invertibility is not used); (ii) the contact case, for endomorphisms $\\iota$ (the contraction $\\iota_\\xi$) and $\\theta$ (the wedge $\\Theta_A \\wedge \\cdot$) of the forms with $\\iota^2 = 0$ and the Cartan relation $\\iota\\theta + \\theta\\iota = 1$: $\\pi_V = \\theta\\iota$ is idempotent (piV_idem) and (i) holds for it. The Cartan relation is derived from the graded Leibniz rule and $\\Theta_A(\\xi) = 1$ only on an algebra (MathlibExt.ContactProjection), and the one concrete model is the exterior algebra $\\Lambda_R(M)$ of an $R$-module with Mathlib's contraction (QOU.ContactProjection.Exterior.exterior_existsUnique_dq in the block file). Not formalised: the forms $\\Omega(A)$, contact form $\\Theta_A$ and Reeb derivation $\\xi$ of a quantum observable universe $(\\mathbf{C}, A, \\tau)$, the grading by degree, and the de Rham differential, which is any morphism into the forms. Replaces the 2026-12-08 caveat, which said $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$ and its idempotency were parameters." },
  ],
  label: "prop:categorical-q-ext-deriv-unique",
  title: "Uniqueness of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.ContactProjection.q_ext_deriv_unique",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "prop:categorical-q-ext-deriv-exists", "def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-unique"],
  tags: ["uniqueness", "q-ext-deriv"],
});
