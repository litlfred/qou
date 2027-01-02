import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:frobenius-form-scale-free",
  title: "The snake identities do not fix the scale of the Frobenius form",
  lean: { ref: "qou:QOU.MassTheory.FrobeniusFormScaleFree.frobenius_form_scale_free",
    validation: "trivial",
  },
  uses: ["def:frobenius-pairing", "def:snake-identity"],
  proofs: ["prf:frobenius-form-scale-free"],
  tags: ["frobenius-form", "snake-identity", "normalisation", "trace"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Each part of the Lean is one `simp` using only s·s⁻¹ = 1 and linearity of composition. Marked trivial after a hand check of the RT-3 blind-audit flag, under the owner ruling of 2026-12-22 and the owner card of 2026-12-29 17:39Z; bean qou-da6d." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/TwistedFrobeniusHopf/PairingStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/FrobeniusFormScaleFree.lean." },
  ],
});
