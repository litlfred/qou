import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descent-condition",
  title: "Proof of Descent condition --- twisted $2$-cocycle",
  uses: ["prop:descent-condition", "rem:descent-cocycle-deviation-computation", "def:quantum-characteristic-classes", "prop:yekutieli-lifting"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/descent-condition-proof-0.svg", blockIndex: 0, hash: "bb93a7875439" },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The lifting criterion is proved in Lean for presheaves of groups as `CentralExtension.PresheafCentralExtension.exists_lift_iff`. `QOU.Torsion.descent_condition_of_lifts` formalises all three items at the level of Cech cochains on a group-valued cover." },
  ],
});
