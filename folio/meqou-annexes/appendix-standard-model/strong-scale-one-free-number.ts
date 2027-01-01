import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strong-scale-one-free-number",
  title: "The anchor of the strong coupling and its scheme are one number, which the running law leaves free",
  lean: { ref: "qou:QOU.StandardModel.StrongScaleOneNumber.anchor_and_reading_one_free_number" },
  proofs: ["prf:strong-scale-one-free-number"],
  uses: ["prop:exact-two-loop-qcd-upward-compression", "prose:sm-params-strong-coupling"],
  cites: ["celmaster-gonsalves1979"],
  tags: ["standard-model", "strong-coupling", "renormalisation-group", "lambda-qcd", "independence"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-679y, selections S1 (dressed anchor) and S2 (read as the MS-bar scale): one choice, independent of the running law, q and m_p. Note: docs/audits/2027-01-01-strong-scale-one-free-number.md. Real two-loop instance: QOU.Transcendental.StandardModel.StrongScale.OneNumberReal. Sorry-free." },
  ],
});
