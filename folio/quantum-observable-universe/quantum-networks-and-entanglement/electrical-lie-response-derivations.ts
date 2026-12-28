import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-lie-response-derivations",
  title: "The electrical Lie algebra acts by derivations on symmetric matrices",
  lean: { ref: "qou:MathlibExt.Electrical.proposition_4_9",
    validation: "not_checked",
  },
  uses: ["thm:electrical-lie-algebra-symplectic"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-lie-response-derivations"],
  tags: ["electrical-lie-algebra", "derivation", "response-matrix", "quadratic-hamiltonian", "lam-pylyavskyy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/Electrical/ElectricalLieAction.lean, no sorry and no axiom. The statement is MathlibExt.Electrical.proposition_4_9; the bracket rule of the proof is lie_quadDer and lie_quadDer_polDer, the general action for m ≤ 2N is action with action_gen_even and action_gen_odd. Not stated: action_lie (formula (6) of the paper, corrected: the paper prints x_{i+1,p} for the first x_{ip})." },
  ],
});
