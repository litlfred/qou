import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-ext-deriv-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "(Partly resolved 2026-12-15: QOU.ContactProjection.piV_idem proves, in any preadditive category, that $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$ is idempotent from $\\iota_\\xi^2 = 0$ and the Cartan relation $\\iota_\\xi(\\Theta_A \\wedge \\cdot) + \\Theta_A \\wedge \\iota_\\xi = 1$ (the graded Leibniz rule with $\\Theta_A(\\xi) = 1$); QOU.ContactProjection.contact_dq_conditions is the theorem for that $\\pi_V$ with no idempotency hypothesis. On the exterior algebra $\\Lambda_R(M)$ in ModuleCat R, with Mathlib's contraction by $\\xi \\in M^\\vee$ and $\\xi(\\Theta) = 1$, both relations are proved and QOU.ContactProjection.Exterior.exterior_dq_conditions is the instance. Still parameters: the differential $d$, which is any morphism into the forms, and the grading by degree.) The Lean declaration QOU.QExtDeriv.dq_conditions proves, in any $R$-linear preadditive category over a commutative ring, for $d : X \\to Y$ and an idempotent $\\pi_V : Y \\to Y$, that $d_q$ satisfies $\\pi_H \\circ d_q = q^{-1}\\pi_H \\circ d$ and $\\pi_V \\circ d_q = \\pi_V \\circ d$ (the scalar `qinv` is arbitrary in the Lean; invertibility is not used). That $\\pi_V = \\Theta_A \\wedge \\iota_\\xi$, that it is idempotent, and that the objects are the graded pieces $\\Omega^k(A)$ are not formalised: they are parameters and a hypothesis." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"That (1) and (2) determine $d_q$ is the [uniqueness of the categorical $q$-exterior derivative](#prop:categorical-q-ext-deriv-unique).\" (forward link to a proposition two blocks later, which states the uniqueness itself.)" },
  ],
  title: "Existence of the categorical $q$-exterior derivative",
  lean: { ref: "qou:QOU.QExtDeriv.dq_conditions",
    validation: "not_checked",
  },
  uses: ["def:categorical-q-ext-deriv", "def:categorical-reeb"],
  proofs: ["prf:categorical-q-ext-deriv-exists"],
  tags: ["existence", "q-ext-deriv", "q-deformed"],
});
