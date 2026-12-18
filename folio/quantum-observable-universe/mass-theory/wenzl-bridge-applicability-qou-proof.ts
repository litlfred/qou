import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wenzl-bridge-applicability-qou-argument",
  renamedFrom: ["prf:wenzl-bridge-applicability-qou"],
  interprets: "conj:wenzl-bridge-applicability-qou",
  title: "Proof of Applicability of the Wenzl-bridge $y_\\lambda$ formula in QOU: Schur--Weyl + 1-dim trace space",
  uses: ["conj:wenzl-bridge-applicability-qou"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:wenzl-bridge-applicability-qou. The block is now conj:wenzl-bridge-applicability-qou (bean qou-11n7), so this text is the argument towards it, not a proof." },
  ],
});
