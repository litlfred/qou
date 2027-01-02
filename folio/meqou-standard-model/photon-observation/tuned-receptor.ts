import { definition } from "../../schema/builders";

export default definition({
  label: "def:tuned-receptor",
  title: "Tuned receptor",
  tags: ["photon", "observation", "receptor"],
  defines: ["tuned-receptor"],
  lean: { ref: "qou:MathlibExt.PhotonReception.IsTuned", validation: "not_checked" },
  uses: ["def:photon-reception"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner 2026-12-28 20:44Z, verbatim: \"The passive reception is when a receptor is tuned for a certain photon incoming along the Q spiral Hugeyn trajectory.\"" },
  ],
});
