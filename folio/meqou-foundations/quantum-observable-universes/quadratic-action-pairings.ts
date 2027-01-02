import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:quadratic-action-pairings",
  title: "Quadratic actions on the module of pairings, and what a scalar contraction forgets",
  lean: { ref: "qou:QOU.Variational.quadratic_action_pairings",
    validation: "not_checked",
  },
  proofs: ["prf:quadratic-action-pairings"],
  uses: ["prop:variational-equations", "def:frobenius-pairing"],
  cites: [],
  tags: ["variational-derivative", "quadratic-action", "pairing", "contraction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/PairingStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/PairingVariationalDerivative.lean." },
    { kind: "status", date: "2026-12-25", body: "Parts 2 to 6 are value_smul, euler, polarization, ofFunctional_value, ofFunctional_variation, value_does_not_determine_variation, contract_eq_iff and subsingleton_of_contract_reflects in the same module; lean.ref names part 1." },
  ],
});
