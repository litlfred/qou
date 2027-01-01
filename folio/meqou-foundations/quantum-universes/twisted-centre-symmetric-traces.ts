import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-centre-symmetric-traces",
  title: "Twisted invariants of A ⊗ N are the same as trace maps A → N",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.twistedCenterTrace_bijective",
    validation: "not_checked",
  },
  proofs: ["prf:twisted-centre-symmetric-traces"],
  uses: ["prop:frobenius-dual-twisted-bimodule", "lem:higman-norm-map"],
  cites: ["nakayama1939", "lorenz2011"],
  tags: ["frobenius-form", "nakayama-automorphism", "trace", "centre"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The proof of `twistedCenterTrace_bijective` is a one-line wrapper (`twistedCenterTraceEquiv … .bijective` and `rfl`); the mathematical content is the construction of the equivalence `twistedCenterTraceEquiv` in lean/TwistedFrobeniusHopf/NakayamaTwist.lean. lean.ref stays on the theorem because the proved-result audit needs a theorem, not a definition. RT-3 blind-audit flag; bean qou-da6d." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/NakayamaTwist.lean." },
    { kind: "status", date: "2026-12-25", body: "lean.ref names twistedCenterTrace_bijective; the explicit inverse is twistedCenterTraceEquiv. Added so that lean.ref names a theorem (proved-result axiom audit); axioms: propext, Classical.choice, Quot.sound only." },
  ],
});
