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
      body: "Lean, sorry-free, no axiom beyond Lean's standard three: `MathlibExt/IharaBass/Newton.lean` (`ihara_newton`, from the congruence `ihara_newton_dvd`), a corollary of `kernel_newton` in `MathlibExt/IharaBass/KernelNewton.lean`, which holds for every operator and is proved in Module.End form by a Taylor shift and a truncated geometric inverse modulo u^(m+1), with `trace_hashimoto_pow` and two change-of-ring lemmas in the bridge `MathlibExt/IharaBass/SylvesterBridge.lean` (`det_intertwines`, `coeff_det_one_add_X_smul_one_of_intertwines`). The exponential form over a Q-algebra is prop:ihara-euler-product.",
    },
  ],
});
