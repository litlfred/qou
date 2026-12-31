import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exclusion-channel-exterior-square",
  title: "Exclusion-channel exchange places a strand pair in the exterior square $\\Lambda^2 R^5$",
  lean: {
    ref: "qou:QOU.EightfoldWay.FermiPairWedge.fermi_pair_wedge",
    validation: "leanok",
  },
  uses: ["prop:split-bundle-five-unique"],
  tags: ["exterior-algebra", "exclusion-channel", "levi-grading", "split-bundle"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:fermi-pair-wedge`) under bean `qou-axp1` Tranche A4 using the approved Volume 0-1 dictionary (`exclusion channel` / `symmetric channel`, `split strand bundle (3, 2)`, `Levi grading`). Backed directly by `QOU.EightfoldWay.FermiPairWedge.fermi_pair_wedge`.",
    },
  ],
});
