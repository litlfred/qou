import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:color-elliptic-monodromy",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.ColorEllipticMonodromyClass",
    validation: "leanok",
  },
  title: "Monodromy of the fibrewise colour elliptic curves",
  uses: ["prop:color-elliptic", "meqou-foundations:rem:holonomy-trefoil"],
  tags: ["bring-surface", "elliptic-curve", "monodromy", "conjectural-framing"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.ColorEllipticMonodromyClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `color_elliptic_braid_word_one`." },
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-we5y (prove or refute)." },
  ],
});
