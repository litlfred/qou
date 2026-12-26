import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-bridge-applicability-qou-sketch",
  sketch: true,
  of: "conj:wenzl-bridge-applicability-qou",
  renamedFrom: ["prf:wenzl-bridge-applicability-qou", "rem:wenzl-bridge-applicability-qou-argument"],
  title: "Proof of Applicability of the Wenzl-bridge $y_\\lambda$ formula in QOU: Schur--Weyl + 1-dim trace space",
  uses: ["conj:wenzl-bridge-applicability-qou", "prop:wenzl-bridge-ribbon-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:wenzl-bridge-applicability-qou. The block is now conj:wenzl-bridge-applicability-qou (bean qou-11n7), so this text is the argument towards it, not a proof." },
  ],
});
