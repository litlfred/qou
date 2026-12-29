import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:left-trace-equals-right-trace",
  title: "A loop has one value",
  lean: { ref: "qou:QOU.Core.FunctorialModels.StrandUniverse.traces_eq",
    validation: "leanok",
  },
  uses: ["def:quantum-universe", "def:snake-identity", "prop:strands-determine-aether"],
  cites: ["pareigis1971"],
  proofs: ["prf:left-trace-equals-right-trace"],
  tags: ["trace", "time-operator", "haar-integral", "frobenius"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Restated for any map λ: A → 𝟏, with \"a turn can be moved across the pairing\" as hypothesis 2, after that clause left the quantum universe (owner, 2026-12-29 13:31:15Z). Lean: StrandUniverse.traces_eq; for a quantum observable universe ObservableUniverse.traces_eq, where W0 gives hypothesis 2." },
    { kind: "note", date: "2026-12-29", body: "Replaces the former axiom 3 (symmetric Frobenius truncations) of def:quantum-universe, now a consequence of the axioms Time and Frame. ThreeAxiomUniverse is the version with a chosen frame; StrandUniverse.toThreeAxiom gives the case of def:quantum-universe. The categorical statement for any pairing with the two time conditions is MathlibExt.TimeSymmetric.traces_eq; the conditions pass to subobjects by exchange_restrict and selfAdjoint_restrict. Compatible with TwistedFrobeniusHopf.NakayamaTrace.leftLoop_eq_rightLoop_sq, tr_L(f) = tr_R(ν² f) for every linear f: on morphisms f of C the two traces agree." },
  ],
});
