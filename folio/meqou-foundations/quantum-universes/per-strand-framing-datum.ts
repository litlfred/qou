import { definition } from "../../schema/builders";

export default definition({
  label: "def:per-strand-framing-datum",
  renamedFrom: ["def:strand-twist-datum"],
  defines: ["per-strand-framing-datum"],
  title: "Per-strand framing (twist) datum on a groupoid state",
  lean: {
    ref: "qou:QOU.StandardModel.TwistDatum",
    validation: "not_checked",
  },
  uses: ["def:gauge-action-groupoid", "def:writhe-character"],
  cites: ["habiro2000", "bilson-thompson2005", "bilsonthompson2007", "baez-huerta2010"],
  tags: ["framing", "ribbon", "writhe-character", "levi-grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C def:strand-twist-datum, citing Volume 0 def:writhe-character. Pure ℤ/ℚ combinatorics in QOU.StandardModel.TwistDatum (0 sorry).",
    },
  ],
});
