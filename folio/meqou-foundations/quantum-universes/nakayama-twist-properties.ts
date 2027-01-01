import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:nakayama-twist-properties",
  title: "The Nakayama twist preserves the form and is compatible with a bar map",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.nakayama_twist_properties",
    validation: "not_checked",
  },
  proofs: ["prf:nakayama-twist-properties"],
  uses: ["prop:sweedler-frobenius-nakayama"],
  cites: ["nakayama1939", "lorenz2011"],
  tags: ["frobenius-form", "nakayama-automorphism", "bar-involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/NakayamaStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/NakayamaTwist.lean." },
    { kind: "status", date: "2026-12-25", body: "Part 1 is tau_nu in the same module; lean.ref names part 2." },
  ],
});
