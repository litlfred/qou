import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:frobenius-comultiplication-nakayama",
  title: "A twisted Frobenius comultiplication: counits, bimodule law, and failure of multiplicativity",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.frobenius_comultiplication",
    validation: "not_checked",
  },
  proofs: ["prf:frobenius-comultiplication-nakayama"],
  uses: ["prop:frobenius-dual-twisted-bimodule", "rem:frobenius-hopf-two-coproducts"],
  cites: ["kock2004", "kadison1999"],
  tags: ["frobenius-form", "nakayama-automorphism", "comultiplication", "frobenius-relation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-pgbd: lean.ref is now `frobenius_comultiplication` (`lean/TwistedFrobeniusHopf/FrobeniusComultiplicationStatements.lean`), which states all parts; before, it named part 3 only. New part 5: the laws of the comultiplication of the Frobenius pairing, which were cited to Kock, are proved (`deltaPair_laws`)." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/TwistedAmbidextrousAdjunction.lean." },
    { kind: "status", date: "2026-12-25", body: "Part 1 is counit_right_deltaFrob, counit_left_deltaFrob and counit_left_deltaFrob_one; part 2 is twisted_casimir_eq; part 4 is dualNumber_deltaFrob_one_ne_one and dualNumber_deltaFrob_not_multiplicative; lean.ref names part 3. The Lean module's dual-basis families are named the other way round (its e is this block's f)." },
  ],
});
