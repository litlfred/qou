import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-lie-stabilizer-of-zero",
  title: "The stabilizer of the zero matrix in the electrical Lie algebra",
  lean: { ref: "qou:MathlibExt.Electrical.lieSpan_eq_stabilizer",
    validation: "not_checked",
  },
  uses: ["prop:electrical-lie-response-derivations", "thm:electrical-lie-algebra-symplectic"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-lie-stabilizer-of-zero"],
  tags: ["electrical-lie-algebra", "stabilizer", "derivation", "response-matrix", "lam-pylyavskyy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/Electrical/ElectricalLieStabilizer.lean, no sorry and no axiom. Item 1 is MathlibExt.Electrical.lieSpan_eq_stabilizer; item 2 is printed_ne_stabilizer, with the witness lie_one_two_notMem. The map rho for m ≤ 2N is action (ElectricalLieAction.lean) with action_gen_even and action_gen_odd. Item 2 shows that Theorem 4.10 of the source, as printed, is false for m ≥ 3; the proof in the source uses all consecutive brackets, which is item 1." },
  ],
});
