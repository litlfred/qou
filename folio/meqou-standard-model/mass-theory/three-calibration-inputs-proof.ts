import { remark } from "../../schema/builders";

// Was prf:three-calibration-inputs-sketch. The block it argued for is a remark
// since 2027-01-02, so the argument is a remark too, under its earlier label.
export default remark({
  label: "rem:three-calibration-inputs-sketch",
  renamedFrom: ["prf:three-calibration-inputs-sketch"],
  interprets: "rem:three-calibration-inputs",
  title: "Why three calibration inputs (an argument, not a proof)",
  uses: ["rem:three-calibration-inputs"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): the block this sketch argued for became a remark, so the sketch is a remark as well." },
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass): the count of measured inputs is a statement about the method, and measured values do not enter a proof." },
    { kind: "status", date: "2026-12-18", body: "Not a mathematical statement (bean qou-skf0 triage, 2026-12-18): it counts empirical inputs, so it cannot become a proof. It should stay a sketch or move to a remark." },
  ],
  cites: ["codata2022", "pdg2024", "cao-meyerhoff2001", "kegel2024"],
});
