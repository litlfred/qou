import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ihara-newton-identities",
  title: "Newton's identities for the Ihara determinant",
  lean: { ref: "qou:IharaBass.Graph.ihara_newton" },
  uses: ["prop:ihara-bass-formula", "prop:hashimoto-trace-walk-count"],
  cites: ["ihara1966", "bass1992"],
  tags: ["brings-surface", "ihara-zeta", "non-backtracking", "newton-identities", "determinant"],
  proofs: ["prf:ihara-newton-identities"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Lean, sorry-free, no axiom beyond Lean's standard three: `MathlibExt/IharaBass/Newton.lean` (`ihara_newton`), from `newton_coeff_relOp`, `newton_det_one_sub_X_smul` and Jacobi's formula `derivative_det` in the bridge `MathlibExt/IharaBass/SylvesterBridge.lean`, and `trace_hashimoto_pow`. The exponential form over a Q-algebra is stated in the commentary and not formalised.",
    },
  ],
});
