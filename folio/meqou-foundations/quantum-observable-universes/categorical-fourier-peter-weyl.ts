import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-peter-weyl",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalFourierPeterWeylClass",
    validation: "leanok",
  },
  title: "Peter–Weyl description of the categorical Fourier transform",
  uses: ["def:categorical-fourier", "prop:categorical-fourier-exists", "def:quantum-observable-universe"],
  cites: ["woronowicz1987"],
  tags: ["fourier", "peter-weyl", "conditional"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalFourierPeterWeylClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `fourier_forces_conv_assoc`." },
  ],
});
