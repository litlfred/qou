import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ihara-euler-product",
  title: "The Euler product of the Ihara zeta function",
  lean: { ref: "qou:IharaBass.euler_product" },
  uses: ["prop:ihara-bass-formula", "prop:hashimoto-trace-walk-count", "prop:ihara-newton-identities"],
  cites: ["ihara1966", "bass1992"],
  tags: ["brings-surface", "ihara-zeta", "non-backtracking", "euler-product", "determinant"],
  proofs: ["prf:ihara-euler-product"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/MathlibExt/IharaBass/EulerStatements.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-ihep`. Lean, sorry-free, no axiom beyond Lean's standard three. (i) is `IharaBass.det_kernel_eq_prod` and (ii) is `IharaBass.Graph.ihara_euler_product`, both in `MathlibExt/IharaBass/EulerProduct.lean`; the finite sets S exist by `finite_orbits`. (iii) is `IharaBass.detPoly_eq_exp` and `IharaBass.Graph.ihara_exp` in `MathlibExt/IharaBass/ExpForm.lean`. The sum over periodic orbits is in `MathlibExt/IharaBass/PeriodicOrbits.lean`, the recursion for arbitrary weights is `kernel_newton` in `MathlibExt/IharaBass/KernelNewton.lean`, and the chain rule for power series is in `MathlibExt/PowerSeriesChainRule.lean`.",
    },
  ],
});
