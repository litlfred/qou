import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-dual-twisted-bimodule",
  title: "A twisted Frobenius form identifies the algebra, with its right action twisted, with its dual",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.frobenius_dual_twisted_bimodule",
    validation: "not_checked",
  },
  proofs: ["prf:frobenius-dual-twisted-bimodule"],
  uses: ["lem:nakayama-twist-properties"],
  cites: ["nakayama1939", "kadison1999"],
  tags: ["frobenius-form", "nakayama-automorphism", "duality", "bimodule"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/NakayamaStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/NakayamaTwist.lean." },
    { kind: "status", date: "2026-12-25", body: "Part 2 is frobMap_mul_left and frobMap_mul_nu in the same module; the bimodule-map reading in the last paragraph is a restatement, not a separate Lean statement." },
    { kind: "status", date: "2026-12-25", body: "lean.ref names frobLinearMap_bijective; the explicit inverse is frobDualEquiv. Added so that lean.ref names a theorem (proved-result axiom audit); axioms: propext, Classical.choice, Quot.sound only." },
  ],
});
