import { definition } from "../../schema/builders";

export default definition({
  label: "def:motivic-mass-measure",
  defines: ["motivic-mass-measure"],
  title: "Motivic mass measure $\\mu$ on the brane arc space",
  tags: ["motivic", "mass", "lefschetz", "grobner-shirshov", "arc-space"],
  uses: ["thm:wedderburn-mass-formula", "meqou-foundations:def:motivic-base-ring", "meqou-foundations:def:arc-space"],
  cites: ["kontsevich1995", "denef-loeser2001"],
  lean: {
    ref: "qou:QOU.BraidsKnots.MotivicMassMeasure",
    validation: "not_checked",
  },
});
