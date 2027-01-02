import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tritium-mirror-coulomb-closure",
  renamedFrom: ["conj:tritium-mirror-coulomb-closure"],
  title: "A strong bond that commutes with double isospin lowering closes the tritium mirror balance",
  lean: { ref: "qou:QOU.Nuclear.TritiumMirrorClosure.tritium_closure_of_lowering" },
  proofs: ["prf:tritium-mirror-coulomb-closure"],
  tags: ["beta-decay", "tritium", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a proved fact plus a reading becomes a proposition with the reading in a remark. Kind conjecture -> proposition; no number changed. The reading is `rem:tritium-charge-symmetry-reading`. Lean, sorry-free: `TritiumMirrorClosure.tritium_closure_of_lowering` (statement), from `ChargeSymmetryIndependence.pp_eq_nn_of_lowering` and `BetaDecayConjectureAudit.tritium_closure_iff_strong_equal`. The premise class `StrongChargeSymmetryK3` stays for the theorems that use it. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-coulomb-lattice/`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"restates the neutron row\"." },
    { kind: "status", date: "2026-12-13", body: "Owner card 2026-12-13 (13:03Z) \"Relabel (Recommended)\": chi_pp = chi_nn is proved for pair readouts (instance `strongChargeSymmetryK3_pairReadout`, `QOU/Nuclear/StrongChargeSymmetryK3FromWeightMirror.lean`); what remains is the readout identification." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Former class TritiumMirrorCoulombClosure named Delta E_C = E_C(3He) - E_C(3H) and held by construction." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`qValueTritium_eq_kinematic`) | (`tritium_closure_iff_strong_equal`) | (`fifteen_strand_tritium_qbeta_reduction`) | Lean: class `StrongChargeSymmetryK3` in [`NineStrandConditionalDischarge.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandConditionalDischarge.lean); identities in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-af5p: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
