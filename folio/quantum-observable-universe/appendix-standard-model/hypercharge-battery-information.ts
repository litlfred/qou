import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hypercharge-battery-information",
  title: "What the hypercharge batteries constrain",
  lean: { ref: "qou:QOU.StandardModel.lh_hypercharge_eq_baryon_sub_lepton" },
  uses: ["rem:flavor-charge-assignments"],
  tags: ["appendix", "standard-model", "hypercharge"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers HyperchargeBatteryReduction. Integer units (six times each charge). The charges (Q, I3, B, L) are Standard-Model data typed in, not derived. Sorry-free." },
  ],
});
