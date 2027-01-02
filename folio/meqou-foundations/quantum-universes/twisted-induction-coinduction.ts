import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-induction-coinduction",
  title: "Equivariant maps into a twisted induced module are maps of the underlying modules",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.twisted_induction_coinduction",
    validation: "not_checked",
  },
  proofs: ["prf:twisted-induction-coinduction"],
  uses: ["prop:frobenius-dual-twisted-bimodule"],
  cites: ["nakayama1939", "kadison1999"],
  tags: ["frobenius-form", "nakayama-automorphism", "adjunction", "induction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/NakayamaStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/NakayamaTwist.lean." },
    { kind: "status", date: "2026-12-25", body: "The right-module mirror mentioned in the last paragraph is formalised separately as QOU.AlgebraicSubstrate.TwistedFrobeniusDualBasis.twistedAmbidextrousEquiv in lean/TwistedFrobeniusHopf/TwistedAmbidextrousAdjunction.lean, whose dual-basis families are named the other way round (its e is this block's f)." },
    { kind: "status", date: "2026-12-25", body: "Part 2 is ambidextrousEquiv_of_refl in the same module." },
    { kind: "status", date: "2026-12-25", body: "lean.ref names twistedAmbidextrous_bijective; the explicit inverse is twistedAmbidextrousEquiv. Added so that lean.ref names a theorem (proved-result axiom audit); axioms: propext, Classical.choice, Quot.sound only." },
  ],
});
