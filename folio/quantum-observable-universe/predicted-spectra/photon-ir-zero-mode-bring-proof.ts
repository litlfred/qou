import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-ir-zero-mode-bring-sketch",
  sketch: true,
  of: "conj:photon-ir-zero-mode-bring",
  renamedFrom: ["prf:photon-ir-zero-mode-bring", "rem:photon-ir-zero-mode-bring-argument"],
  title:
    "Proof of the photon IR zero-mode on Bring's surface: $\\delta(1/\\alpha_{EM})_{\\mathrm{IR}} = b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  uses: [
    "conj:photon-ir-zero-mode-bring",
    "def:brings-surface",
    "conj:archimedean-functor-uniqueness",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Not provable as mathematics (bean qou-skf0 triage, 2026-12-18): the quantity b_1/Area is classical, but identifying it with the photon IR zero mode is a physical identification, not a mathematical step." },
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:photon-ir-zero-mode-bring. The block is now conj:photon-ir-zero-mode-bring (bean qou-u977), so this text is the argument towards it, not a proof." },
  ],
});
