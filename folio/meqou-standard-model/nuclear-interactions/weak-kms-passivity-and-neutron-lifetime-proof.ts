import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-kms-passivity-and-neutron-lifetime",
  of: "prop:weak-kms-passivity-and-neutron-lifetime",
  title:
    "Proof of reflection-depleted axial coupling, unitary Cayley Cabibbo weight, KMS ground-state passivity, and conditional neutron lifetime",
  uses: [
    "prop:weak-kms-passivity-and-neutron-lifetime",
  ],
  lean: {
    ref: "qou:QOU.PredictedSpectra.weak_kms_passivity_and_neutron_lifetime_proof_steps",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"All four items are checked together in Lean as `QOU.PredictedSpectra.weak_kms_passivity_and_neutron_lifetime_full`.\"" },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Verified sorry-free in `QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean` and sibling proof witness `weak-kms-passivity-and-neutron-lifetime-proof.lean`.",
    },
  ],
});
